-- Session-sized itineraries using only known local quest and class-trainer locations.
local _, ns = ...
local UI, W, L = ns.UI, ns.Widgets, ns.L
local S = {}
UI.SessionPlanner = S

local KEY, TITLE = "SessionPlanner", L["Plan My Session"]
local MODES, SIZE = {20, 45, 90}, {[20] = 4, [45] = 7, [90] = 12}
local ORDER = {turnin = 1, trainer = 2, objectives = 3, available = 4}
local LIMIT, WIDTH = 4600, 45
local root, hub, summary, scroll, draw
local controls, rows, plan, duration = {}, {}, nil, 20
local queued = false

local function coordinates(p)
	if type(p) ~= "table" or type(p.map) ~= "number" or p.map <= 0
		or type(p.x) ~= "number" or type(p.y) ~= "number"
		or p.x < 0 or p.x > 100 or p.y < 0 or p.y > 100 or (p.x == 0 and p.y == 0) then return end
	local C = ns.Compat
	local continent, x, y = p.c, p.wx, p.wy
	if not (continent and type(x) == "number" and type(y) == "number") then
		continent, x, y = C.MapToWorld(p.map, p.x, p.y, p.f)
	end
	if not (continent and type(x) == "number" and type(y) == "number") then return end
	return {map = p.map, x = p.x, y = p.y, f = p.f, z = p.z, c = continent, wx = x, wy = y}
end

local function distance(a, b)
	if a.c ~= b.c then return math.huge end
	return math.sqrt((a.wx - b.wx)^2 + (a.wy - b.wy)^2)
end

local function questEligible(id, kind)
	local C, Q = ns.Compat, ns.QuestDB
	if type(id) ~= "number" or id <= 0 or C.IsQuestCompleted(id) or C.IsQuestFailed(id) then return false end
	if kind == "available" then return not C.IsOnQuest(id) and Q and Q.IsAvailable and Q.IsAvailable(id) end
	if not C.IsOnQuest(id) then return false end
	local turnin = C.IsQuestReadyForTurnIn(id)
	return (kind == "turnin" and turnin) or (kind == "objectives" and not turnin)
end

local function taskMinutes(id, kind)
	if kind == "turnin" then return 2 end
	if kind == "trainer" then return 4 end
	if kind == "available" then return 3 end -- estimate covers accepting it, not completing it
	local C = ns.Compat
	local pending = 0
	for _, entry in ipairs(C.GetQuestObjectives(id) or {}) do if not entry.finished and not entry.done then pending = pending + 1 end end
	return math.min(22, 6 + 3 * math.max(0, pending - 1)) -- one nearby objective stop
end

local function candidates(here, maps)
	local C, Q, E = ns.Compat, ns.QuestDB, ns.Engine
	local seen, byKey, out = {}, {}, {}
	local function add(key, kind, id, name, description, point, minutes, trainer)
		local p = coordinates(point)
		if not p or distance(here, p) > LIMIT then return end
		local value = byKey[key]
		if not value then
			value = {key = key, kind = kind, quest = id, title = name, description = description,
				points = {}, cost = minutes or taskMinutes(id, kind), trainer = trainer}
			byKey[key] = value
			out[#out + 1] = value
		end
		local k = table.concat({key, p.map, p.x, p.y, p.f or ""}, ":")
		if not seen[k] then value.points[#value.points + 1] = p; seen[k] = true end
	end
	if Q and Q.GetMarkers then
		for _, map in ipairs(maps) do
			for _, kind in ipairs({"turnin", "objectives", "available"}) do
				for _, pin in ipairs(Q.GetMarkers(map, kind) or {}) do
					for _, ref in ipairs(pin.refs or {}) do
						local id = type(ref) == "table" and ref.q or ref
						if questEligible(id, kind) then
							local name = C.GetQuestTitle(id) or (Q.GetQuestTitle and Q.GetQuestTitle(id))
							if name and name ~= "" then
								local key = id .. ":" .. kind
								local description = kind == "turnin" and L["Turn in"]
									or kind == "objectives" and L["Work on a nearby objective"] or L["Pick up quest"]
								-- Choose one known waypoint per quest at selection time. For an
								-- objective the pin marks a spawn area, not a promised mob.
								add(key, kind, id, name, description, pin)
							end
						end
					end
				end
			end
		end
	end
	local Spells = ns.QoL and ns.QoL.Spells
	local spells = Spells and Spells.TrainerPlan and Spells.TrainerPlan()
	if spells and #spells.buy > 0 and (spells.shortNow or 0) == 0 and E and E.NearestClassTrainer then
		local t = E.NearestClassTrainer()
		local classOK = t and t.npc and E.IsClassTrainer and E.IsClassTrainer(t.npc)
		if classOK and t.npcName then
			add("trainer", "trainer", nil, t.npcName, L["Class trainer"], t, taskMinutes(nil, "trainer"), t)
		end
	end
	return out
end

-- Travel uses approximate yard distances with room for turns, not ETA or quest-completion forecasts.
local function timeBetween(a, b) return math.max(1, math.ceil(distance(a, b) * 1.45 / 7 / 60)) end

function S.Make(minutes)
	minutes = SIZE[minutes] and minutes or 20
	local C = ns.Compat
	local out = {minutes = minutes, used = 0, steps = {}}
	if C.InCombat() then out.reason = "combat"; return out end
	local map = C.GetPlayerMapPosition()
	local continent, x, y = C.GetPlayerWorldPosition()
	if not (map and continent and type(x) == "number" and type(y) == "number") then out.reason = "location"; return out end
	local zone = C.GetUnitZone and C.GetUnitZone("player")
	local maps = zone and zone ~= map and {map, zone} or {map}
	local here = {c = continent, wx = x, wy = y}
	local pool = candidates(here, maps)
	local at, used = here, {}
	for _ = 1, SIZE[minutes] do
		local best, point, travel, rank, cost
		for _, item in ipairs(pool) do
			if not used[item.key] then
				for _, p in ipairs(item.points) do
					local d, t = distance(at, p), timeBetween(at, p)
					-- Prioritize known hand-ins; for other stops a nearby pickup beats
					-- crossing the zone for an objective simply because it is in the log.
					local tier = item.kind == "turnin" and 0 or 1
					local rankCost = d + (ORDER[item.kind] - 1) * 330
					if t + item.cost <= minutes - out.used and (not best or tier < rank
						or (tier == rank and (rankCost < cost or (rankCost == cost and item.key < best.key)))) then
						best, point, travel, rank, cost = item, p, t, tier, rankCost
					end
				end
			end
		end
		if not best then break end
		used[best.key] = true
		best.point, best.travel = point, travel
		out.steps[#out.steps + 1] = best
		out.used = out.used + best.cost + travel
		at = point
	end
	if #out.steps == 0 then out.reason = "none" end
	return out
end

function S.Directions(step)
	if not step or ns.Compat.InCombat() then return false end
	local N, E = ns.Nav, ns.Engine
	local p = step.point
	if not (p and N and N.SetTarget) then return false end
	if step.quest and not questEligible(step.quest, step.kind) then return false end
	if step.kind == "trainer" and not (step.trainer and E and E.IsClassTrainer and E.IsClassTrainer(step.trainer.npc)) then return false end
	local t = N.SetTarget(p.map, p.x, p.y, step.title, p.f, step.kind == "trainer" and "trainer" or nil, p.z)
	if t and step.kind == "trainer" and N.StartTrip then
		N.StartTrip(t, nil, L["Class trainer"], nil, {name = step.title, id = step.trainer.npc})
	end
	return t ~= nil and t ~= false
end

local function makeRow(i)
	if rows[i] then return rows[i] end
	local r = CreateFrame("Frame", nil, scroll.Child)
	r:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", 0, -WIDTH * (i - 1))
	r:SetPoint("TOPRIGHT", scroll.Child, "TOPRIGHT", -8, -WIDTH * (i - 1))
	r:SetHeight(WIDTH)
	r.title = W.Text(r, "body", "text")
	r.title:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0)
	r.title:SetPoint("TOPRIGHT", r, "TOPRIGHT", -118, 0)
	r.title:SetJustifyH("LEFT")
	r.title:SetMaxLines(1)
	r.detail = W.Text(r, "note", "textDim")
	r.detail:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -3)
	r.detail:SetPoint("TOPRIGHT", r, "TOPRIGHT", -118, -20)
	r.detail:SetJustifyH("LEFT")
	r.detail:SetMaxLines(1)
	r.go = W.Button(r, L["Directions"], function()
		if not S.Directions(r.planStep) then ns.Print(L["Directions are unavailable for that stop right now. Refresh the plan."]) end
	end, {height = 26})
	r.go:SetPoint("RIGHT", r, "RIGHT", 0, 5)
	r.go:SetSize(106, 26)
	rows[i] = r
	return r
end

local function refresh()
	plan = S.Make(duration)
	draw()
end

local function build(parent, shell)
	root, hub = parent, shell
	local pad = W.SHELL.pad
	for i, n in ipairs(MODES) do
		local label = string.format(L["%d min"], n)
		local b = W.Button(parent, label, function()
			duration = n
			W.ScrollTo(scroll, 0)
			refresh()
		end, {height = 28})
		b:SetSize(74, 28)
		b:SetPoint("TOPLEFT", parent, "TOPLEFT", pad + (i - 1) * 80, -12)
		controls[n] = b
	end
	local b = W.Button(parent, L["Refresh plan"], refresh, {height = 28})
	b:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -pad, -12)
	b:SetSize(112, 28)

	summary = W.Text(parent, "note", "textDim")
	summary:SetPoint("TOPLEFT", parent, "TOPLEFT", pad, -50)
	summary:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -pad, -50)
	summary:SetMaxLines(4)
	summary:SetWordWrap(true)
	summary:SetJustifyH("LEFT")
	scroll = W.Scroll(parent)
	scroll:SetPoint("TOPLEFT", parent, "TOPLEFT", pad, -115)
	scroll:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -pad, -16)
end

draw = function()
	if not root then return end
	W.ShellTitle(hub, TITLE, L["A short route from where you are"])
	for _, n in ipairs(MODES) do
		if n == duration then controls[n]:Disable() else controls[n]:Enable() end
	end
	local messages = {
		combat = L["Your plan can refresh when combat ends."],
		location = L["Your outdoor map position isn’t available. Try again outside."],
		none = L["No nearby stops with known locations fit this session. Available quest stops use Polestar’s available quest markers."],
	}
	summary:SetText(messages[plan.reason] or (string.format(L["About %d of %d min · %d stops"], plan.used, plan.minutes, #plan.steps)
		.. " · " .. L["Travel and objective time are rough estimates. Pickups only include accepting the quest."]))
	for i, item in ipairs(plan.steps) do
		local r = makeRow(i)
		r.planStep = item
		r.title:SetText(i .. ". " .. item.title)
		r.detail:SetText(item.description .. " · " .. string.format(L["about %d min including travel"], item.travel + item.cost))
		r:Show()
	end
	for i = #plan.steps + 1, #rows do rows[i].planStep = nil; rows[i]:Hide() end
	W.SetScrollContent(scroll, #plan.steps * WIDTH)
	S.plan = plan
end

local function schedule()
	if not (root and root:IsVisible()) or queued then return end
	queued = true
	ns.After(.25, function()
		queued = false
		if root and root:IsVisible() then refresh() end
	end)
end

function S.Show(rest)
	local n = tonumber(rest)
	if SIZE[n] then duration = n end
	if UI.ShowPicker then UI.ShowPicker() end
	if UI.Picker and UI.Picker.ShowSection then UI.Picker.ShowSection(KEY) end
end

S.Controls, S.Rows = controls, rows
ns.RegisterCommand("session", S.Show, TITLE)
UI.RegisterSection({key = KEY, label = L["Session Plan"], icon = "icon-goto", order = 48, build = build, render = refresh})
ns.On("QUESTDB_UPDATED", schedule)
ns.RegisterEvent("QUEST_LOG_UPDATE", schedule)
ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", schedule)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", schedule)
ns.RegisterEvent("PLAYER_LEVEL_UP", schedule)
