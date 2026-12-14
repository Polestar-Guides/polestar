-- Smart pivot banner (ui.smartPivot, on by default, #6087): when you are near
-- the waypoint of an active kill, collect or use step and make no progress for
-- ui.smartPivotMinutes (default 3) while active (not AFK, dead or on a taxi),
-- the guide window shows a dismissible banner offering nearby alternatives:
-- While you're here objectives, Group Finder, a nearby rare, or skipping the
-- step. Progress, moving away, starting a detour or dismissing clears it.

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL

local type, ipairs, tonumber, floor, format = type, ipairs, tonumber, math.floor, string.format

ns.RegisterDefaults("ui", {
	smartPivot = true,
	smartPivotMinutes = 3,
})

local Pivot = {}
QoL.Pivot = Pivot

local NEAR_YARDS = 150
local POLL_SECS = 5
local VERBS = { kill = true, collect = true, use = true }

local stepKey, prog, stuckSince, active, ticker
local dismissed = {}

local function now()
	return GetTime and GetTime() or 0
end

local function clear()
	stuckSince = nil
	if active ~= nil then
		active = nil
		ns.Fire("PIVOT_CHANGED")
	end
end

local function nearWaypoint(N)
	if not N then return false end
	if N.Sample then
		local st = N.Sample()
		if st == "arrived" or st == "arrived-underwater" or st == "search" then return true end
	end
	local dist = N.GetDistance and N.GetDistance()
	return dist ~= nil and dist <= NEAR_YARDS
end

-- Returns guideId, stepIndex, progressSum when the player is camping an active
-- kill/collect/use step near its waypoint; else nil.
local function eligible()
	if not ns.Get("ui.smartPivot") or ns.Hidden() then return nil end
	if ns.Paused and ns.Paused() then return nil end
	if UnitIsAFK and UnitIsAFK("player") then return nil end
	if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return nil end
	if UnitOnTaxi and UnitOnTaxi("player") then return nil end
	local N = ns.Nav
	if N and ((N.IsOverride and N.IsOverride()) or (N.Trip and N.Trip())) then return nil end
	local E = ns.Engine
	if not (E and E.GetGuide and E.GetStepIndex and E.GetLiveStep and E.GetStepView) then return nil end
	if E.Following and E.Following() then return nil end
	local g = E.GetGuide()
	local idx, live = E.GetStepIndex(), E.GetLiveStep()
	if not (g and idx and live and idx == live) then return nil end
	local view = E.GetStepView(idx, true)
	if not (view and view.goals) then return nil end
	local hasWork, sum = false, 0
	for _, goal in ipairs(view.goals) do
		if VERBS[goal.t] then
			if goal.status == "done" then
				sum = sum + 10000
			elseif goal.status ~= "skipped" then
				hasWork = true
				sum = sum + (tonumber(goal.have) or 0)
			end
		end
	end
	if not hasWork then return nil end
	if not nearWaypoint(N) then return nil end
	return g.id, idx, sum
end

function Pivot.Check()
	local gid, idx, sum = eligible()
	if not gid then
		clear()
		return
	end
	local key = gid .. ":" .. idx
	if dismissed[key] then
		clear()
		return
	end
	local t = now()
	if key ~= stepKey or sum ~= prog then
		stepKey, prog, stuckSince = key, sum, t
		if active ~= nil then
			active = nil
			ns.Fire("PIVOT_CHANGED")
		end
		return
	end
	if not stuckSince then stuckSince = t end
	local mins = tonumber(ns.Get("ui.smartPivotMinutes")) or 3
	if mins < 1 then mins = 1 end
	local elapsed = t - stuckSince
	if elapsed >= mins * 60 then
		local m = floor(elapsed / 60)
		if not active or active.key ~= key or active.minutes ~= m then
			active = { key = key, guideId = gid, index = idx, minutes = m }
			ns.Fire("PIVOT_CHANGED")
		end
	elseif active ~= nil then
		active = nil
		ns.Fire("PIVOT_CHANGED")
	end
end

function Pivot.Banner()
	if not ns.Get("ui.smartPivot") then return nil end
	return active
end

function Pivot.Dismiss()
	if active then dismissed[active.key] = true end
	clear()
end

function Pivot.Reset()
	stepKey, prog, stuckSince = nil, nil, nil
	for k in pairs(dismissed) do dismissed[k] = nil end
	clear()
end

-- Menu entries for "See alternatives": nearby While you're here objectives,
-- Group Finder, any rare in range, and skipping the current step.
function Pivot.Alternatives()
	local items = {}
	local E = ns.Engine
	if E and E.GetWhileHereList and E.AimWhileHere then
		local list = E.GetWhileHereList()
		for i = 1, (list and #list or 0) do
			if i > 3 then break end
			local v = list[i]
			local name = v.hereTitle or v.hereText or v.text or ""
			if name ~= "" then
				local label = v.yards and format(L["Point arrow to %s (%d yd)"], name, floor(v.yards + 0.5))
					or format(L["Point arrow to %s"], name)
				local idx = i
				items[#items + 1] = {
					text = label,
					onClick = function()
						E.AimWhileHere(idx)
						Pivot.Dismiss()
					end,
				}
			end
		end
	end
	local GF = ns.GroupFinder
	if GF and GF.Show and ns.Get("groupFinder.enabled") and not (ns.LiteMode and ns.LiteMode()) then
		items[#items + 1] = {
			text = L["Find a group (Group Finder)"],
			onClick = function()
				GF.Show()
				Pivot.Dismiss()
			end,
		}
	end
	local R = ns.Rares
	if R and R.Nearby then
		local rares = R.Nearby()
		if rares and rares[1] then
			local rname = rares[1]
			items[#items + 1] = {
				text = format(L["Rare nearby: %s"], rname),
				onClick = function()
					Pivot.Dismiss()
					if R.Show then R.Show() end
				end,
			}
		end
	end
	items[#items + 1] = {
		text = L["Skip this step"],
		onClick = function()
			Pivot.Dismiss()
			local UI = ns.UI and ns.UI.GuideFrame
			if UI and UI.Skip then
				UI.Skip()
			elseif E and E.Skip then
				E.Skip()
			end
		end,
	}
	return items
end

function Pivot.ShowAlternatives(anchor)
	local W = ns.Widgets
	local items = Pivot.Alternatives()
	if W and W.ShowMenu and #items > 0 then W.ShowMenu(anchor, items) end
end

local function ensureTicker()
	if not ticker and C_Timer and C_Timer.NewTicker then
		ticker = C_Timer.NewTicker(POLL_SECS, Pivot.Check)
	end
end

ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
	ensureTicker()
	Pivot.Check()
end)
ns.On("STEP_CHANGED", function() Pivot.Check() end)
ns.On("GUIDE_CHANGED", function() Pivot.Check() end)
ns.On("NAV_TRIP", function() Pivot.Check() end)
ns.On("SETTING_CHANGED", function(path)
	if path == "" or path == "ui" or path == "ui.smartPivot" or path == "ui.smartPivotMinutes" then
		Pivot.Check()
	end
end)
