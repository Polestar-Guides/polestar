-- A preview and a reversible route view; never tick, skip, or abandon quests.
local _, ns = ...
local UI, W, L = ns.UI, ns.Widgets, ns.L
local R = {}
UI.ResumeFromHere = R
local key, title = "ResumeFromHere", L["Resume From Here"]
local limit = 80
local panel, content, apply, undo
local preview, prior, notice
local startMode, startPreview, startButton, modeButton

local function state(C, Q, g, level)
	local id = g.quest
	if type(id) ~= "number" or id <= 0 then return nil end
	if C.IsQuestFailed and C.IsQuestFailed(id) then return "blocked" end
	if C.IsQuestCompleted(id) then return "done" end
	if C.IsOnQuest(id) then return "held" end
	if g.waitsLevel or g.unavailable or g.lost then return "blocked" end
	local record = Q and Q.GetQuest and Q.GetQuest(id)
	local floor = tonumber(record and record.minLevel)
	if floor and floor > level then return "blocked" end
	if g.t == "accept" and Q and Q.IsAvailable and Q.IsAvailable(id) then return "available" end
	return "unknown"
end

function R.Propose()
	local E, C, Q = ns.Engine, ns.Compat, ns.QuestDB
	local guide, from = E.GetGuide(), E.GetStepIndex()
	local level = C.GetPlayerLevel()
	if not (guide and from and level and guide.steps) then return nil end
	local p = {guide=guide, from=from, level=level, review={}}
	local bestScore
	local through = math.min(#guide.steps, from + limit)
	for i = from, through do
		local v = E.GetStepView(i, true, true)
		local eligible = v and not v.skipped and not E.StepGate(i)
		local held, available, completed, review, blocked, nearLevel = 0, 0, 0, 0, 0, 0
		if eligible then
			for _, g in ipairs(v.goals or {}) do
				if g.status ~= "na" and g.t ~= "note" and not (g.dismissed or g.optional) then
					local flag = state(C, Q, g, level)
					if flag == "held" then
						if g.status ~= "done" then held = held + 1 end
					elseif flag == "available" then
						available = available + 1
						local qlevel = Q and Q.GetQuestLevel and Q.GetQuestLevel(g.quest)
						if type(qlevel) == "number" and math.abs(level-qlevel) <= 4 then nearLevel = nearLevel + 1 end
					elseif flag == "done" then completed = completed + 1
					elseif flag == "blocked" or flag == "unknown" then
						blocked = blocked + 1
					elseif g.status ~= "done" then review = review + 1 end
				end
			end
			local distance = i - from
			local score = 80 * math.min(held, 3) + 35 * math.min(available, 3) + 8 * math.min(nearLevel, 3) - distance * .62
			-- Do not anchor on a step which still needs an unknown, gated or failed quest.
			if blocked == 0 and held + available > 0 and (not bestScore or score > bestScore) then
				bestScore = score
				p.target, p.title, p.held, p.available = i, v.title, held, available
			end
			if blocked > 0 then p.review[i] = "Requirements or quest progress not confirmed"
			elseif held + available > 0 or review > 0 then p.review[i] = "Still open"
			elseif completed > 0 then p.review[i] = "Quest progress already complete"
			else p.review[i] = "Already done or informational" end
		else
			p.review[i] = "Already skipped or not applicable"
		end
	end
	if not p.target then return nil end
	p.open, p.unconfirmed, p.done = 0, 0, 0
	for i=from,p.target-1 do
		local why=p.review[i]
		if why=="Requirements or quest progress not confirmed" then p.unconfirmed=p.unconfirmed+1
		elseif why=="Still open" then p.open=p.open+1
		else p.done=p.done+1 end
	end
	return p
end

function R.Apply(p)
	local E = ns.Engine
	if not p or p.target <= p.from or (InCombatLockdown and InCombatLockdown()) then return false end
	local current = R.Propose()
	if not current or current.guide ~= p.guide or current.from ~= p.from or current.target ~= p.target
		or current.level ~= p.level or current.open ~= p.open or current.unconfirmed ~= p.unconfirmed then return false end
	if not E.LookAt then return false end
	E.LookAt(p.target)
	if E.GetStepIndex() ~= p.target then return false end
	prior = {guide=p.guide, from=p.from, target=p.target}
	return true
end

function R.Undo()
	local E = ns.Engine
	if not prior or E.GetGuide() ~= prior.guide or (InCombatLockdown and InCombatLockdown()) then return false end
	E.LookAt(prior.from)
	if E.GetStepIndex() ~= prior.from then return false end
	prior = nil
	return true
end

-- Search the installed guide headers before opening, then verify the chosen
-- step with the live Engine after opening. A preview never moves the guide.
local function starterHeader(G, g, player)
	if not g or (g.category and g.category ~= "Leveling") then return false end
	if g.faction and g.faction ~= "" and (not player.faction or g.faction:lower() ~= player.faction:lower()) then return false end
	if not G.GuideMatches(g, player) then return false end
	local lo, hi = G.Levels(g, player.faction)
	return type(lo) == "number" and type(hi) == "number" and player.level >= lo and player.level <= hi
end

local function starterAnchor(G, C, Q, guide, player, questState)
	local finished, seen, best, pending = 0, {}, nil, 0
	local uncompleted, conditional = false, false
	local routeSize = #guide.steps
	for idx, step in ipairs(guide.steps) do
		local node = {idx=idx, held=0, available=0, ready=0, blocked=0, title=step.title}
		if step.when or step.skipto then conditional=true end
		if not step.when and not step.skipto and G.Matches(step.only, player) then
			local unique = {}
			for _, g in ipairs(step.goals or {}) do
				local q = g.quest
				if q and (g.when or g.either) then conditional=true end
				if q and type(q) == "number" and q > 0 and not (g.optional or g.either or g.when)
					and G.Matches(g.only, player) and not unique[q] then
					unique[q] = true
					local flag = questState[q]
					if not flag then
						if C.IsQuestFailed(q) then flag = "blocked"
						elseif C.IsQuestCompleted(q) then flag = "done"
						elseif C.IsOnQuest(q) then flag = "held"
						elseif Q and Q.IsAvailable and Q.IsAvailable(q) then flag = "available"
						else flag = "unknown" end
						questState[q] = flag
					end
					if flag ~= "done" then uncompleted=true end
					if flag == "done" then
						if not seen[q] then finished=finished+1; seen[q]=true end
					elseif flag == "held" and g.t == "turnin" then
						if C.IsQuestReadyForTurnIn(q) then
							node.held, node.ready = node.held + 1, node.ready + 1
						else node.blocked = node.blocked + 1 end
					elseif flag == "held" and g.t ~= "accept" and not C.IsQuestReadyForTurnIn(q) then
						local o = g.oi and C.GetQuestObjectives(q)
						o = o and o[g.oi]
						if not (o and (o.finished or o.done)) then node.held = node.held + 1 end
					elseif flag == "available" and g.t == "accept" and (tonumber(g.minLevel) or 0) <= player.level then
						node.available = node.available + 1
					elseif flag ~= "held" then node.blocked = node.blocked + 1 end
				end
			end
			if node.blocked == 0 and node.held + node.available > 0 then
				-- Held quests outweigh a new pickup. Among like matches, keep
				-- the earliest safely actionable step rather than skip ahead.
				local score = 90*math.min(node.held, 3) + 18*math.min(node.ready, 3) + 35*math.min(node.available, 3) - idx/math.max(routeSize, 1)
				if not best or score > best.score then
					node.score, node.before = score, pending
					best = node
				end
			end
			if node.blocked > 0 or node.held + node.available > 0 then pending=pending+1 end
		end
	end
	return best, finished, finished > 0 and not uncompleted and not conditional
end

function R.ProposeStart()
	local G, E, C, Q = ns.Guides, ns.Engine, ns.Compat, ns.QuestDB
	if not (G and E and C) or (InCombatLockdown and InCombatLockdown()) then return nil end
	local player = C.GetPlayerInfo()
	if not player or not player.level or not player.class then return nil end
	local candidate, seen, best, questState = {}, {}, nil, {}
	local function add(id)
		if not seen[id] then seen[id]=true; candidate[#candidate+1] = id end
	end
	for _, id in ipairs(G.Suggestions()) do
		add(id)
		if #candidate >= 16 then break end
	end
	-- Include other installed same-zone leveling guides without changing
	-- the user's preferred suggestion pack. No all-pack decompression.
	local map = C.GetPlayerMapPosition and C.GetPlayerMapPosition()
	if map then
		for _, h in ipairs(G.List()) do
			if h.zone == map and starterHeader(G,h,player) then add(h.id) end
			if #candidate >= 24 then break end
		end
	end
	for rank, id in ipairs(candidate) do
		local g = G.Get(id)
		if starterHeader(G,g,player) and g.steps and not E.StartGate(id) and not (E.AwayStart and E.AwayStart(id)) then
			local status = E.GetGuideState(id)
			if status ~= "done" and status ~= "passed" then
				local anchor, done, allFinished = starterAnchor(G,C,Q,g,player,questState)
				local score = (anchor and (anchor.score + math.min(done, 8)*.12) or 0) - rank*.22
				if not allFinished and (not best or score > best.score) then
					best={id=id,title=g.title,level=player.level,step=anchor and anchor.idx,
						stepTitle=anchor and anchor.title,held=anchor and anchor.held or 0,
						available=anchor and anchor.available or 0, earlier=anchor and anchor.before or 0,
						completed=done,score=score}
				end
			end
		end
	end
	return best
end

function R.ApplyStart(p)
	if not p or (InCombatLockdown and InCombatLockdown()) then return nil end
	local current = R.ProposeStart()
	if not current or current.id ~= p.id or current.level ~= p.level or current.step ~= p.step
		or current.held ~= p.held or current.available ~= p.available or current.completed ~= p.completed
		or current.earlier ~= p.earlier then return nil end
	local E = ns.Engine
	local index = E.OpenTab(p.id, true)
	if not index or E.GetGuide() == nil or E.GetGuide().id ~= p.id then return nil end
	local n = E.GetStepIndex()
	if p.step and n and p.step > n then
		local step = E.GetStepView(p.step, true, true)
		local active, blocked = false, false
		if step and not step.skipped and not E.StepGate(p.step) then
			for _, g in ipairs(step.goals or {}) do
				if not (g.optional or g.dismissed) and g.status ~= "na" and g.status ~= "done" then
					local flag = state(ns.Compat, ns.QuestDB, g, p.level)
					if flag == "held" and g.t == "turnin" and not ns.Compat.IsQuestReadyForTurnIn(g.quest) then blocked = true
					elseif flag == "held" or flag == "available" then active = true
					elseif flag == "blocked" or flag == "unknown" then blocked = true end
				end
			end
		end
		if active and not blocked then E.LookAt(p.step) end
	end
	return index
end

local function render()
	if not panel then return end
	local finding = startMode or not ns.Engine.GetGuide()
	startButton:SetShown(finding)
	apply:SetShown(false)
	undo:SetShown(false)
	if finding then
		local p = R.ProposeStart()
		startPreview, R.StartPreview, R.Preview = p, p, nil
		W.SetButtonText(modeButton, L["Current guide"])
		modeButton:SetShown(ns.Engine.GetGuide() ~= nil)
		startButton:SetEnabled(p ~= nil)
		local lines = {L["Start Polestar on a character that has already been leveling. Review the suggestion before opening it."]}
		if p then
			lines[#lines+1] = (L["Suggested guide: %s (you’re level %d)"]):format(p.title or p.id,p.level)
			if p.step then
				lines[#lines+1] = (L["Suggested section: %s"]):format(p.stepTitle or L["Guide step"])
				lines[#lines+1] = (L["%d matching quests in your log · %d available pickups at this step"]):format(p.held,p.available)
				lines[#lines+1] = (L["%d quests already complete in this guide · %d earlier steps still open or unconfirmed"]):format(p.completed,p.earlier)
			else
				lines[#lines+1] = L["Matched by level, faction, and location. No exact quest step was confirmed; Polestar will use its normal guide placement."]
			end
			lines[#lines+1] = L["Opening the guide does not abandon quests or mark earlier steps skipped."]
		else
			lines[#lines+1] = L["No unfinished leveling guide matches your current level. Check your installed guide packs or wait until you’re out of combat."]
		end
		if notice then lines[#lines+1] = notice end
		content:SetText(table.concat(lines,"\n\n"))
		return
	end
	startPreview, R.StartPreview = nil, nil
	W.SetButtonText(modeButton, L["Find starting guide"])
	modeButton:Show()
	local p = R.Propose()
	preview = p
	apply:SetShown(p ~= nil and p.target > p.from)
	undo:SetShown(prior ~= nil and ns.Engine.GetGuide() == prior.guide)
	local lines = {L["Find a step that matches the quests you can work on now. This changes your view, not your quest progress."]}
	if p then
		local number = ns.Engine.StepNumber
		local shown = (number and number(p.target)) or p.target
		if p.target == p.from then
			lines[#lines+1] = L["Your current step is the best confirmed match."]
		else
			lines[#lines+1] = (L["Recommended step %d: %s"]):format(shown,p.title or L["Guide step"])
			lines[#lines+1] = (L["%d in your log · %d available to accept"]):format(p.held,p.available)
			lines[#lines+1] = (L["Steps before it: %d open, %d unconfirmed, %d done or not applicable."]):format(p.open,p.unconfirmed,p.done)
			local shownReview=0
			for i=p.from,p.target-1 do
				local why = p.review[i]
				if shownReview<5 and (why=="Still open" or why=="Requirements or quest progress not confirmed") then
					lines[#lines+1] = (L["Step %d: %s"]):format((number and number(i)) or i,L[why])
					shownReview=shownReview+1
				end
			end
			if p.open+p.unconfirmed>shownReview then
				lines[#lines+1]=(L["And %d more open or unconfirmed steps."]):format(p.open+p.unconfirmed-shownReview)
			end
		end
	else lines[#lines+1] = L["No confirmed rejoin point nearby. Open a guide or refresh after your quest log changes."] end
	if notice then lines[#lines+1] = notice end
	content:SetText(table.concat(lines, "\n\n"))
	R.Preview = p
end

local function build(parent, shell)
	panel = parent
	W.ShellTitle(shell, title, L["Preview a better place to rejoin your guide"])
	local pad = W.SHELL.pad
	content = W.Text(parent, "body", "text")
	content:SetPoint("TOPLEFT", parent, "TOPLEFT", pad, -60)
	content:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -pad, -60)
	content:SetJustifyH("LEFT")
	content:SetWordWrap(true)
	local refresh = W.Button(parent,L["Refresh preview"],function() notice=nil; render() end,{height=28})
	refresh:SetSize(140,28)
	refresh:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-12)
	apply = W.Button(parent,L["Go to previewed step"],function()
		notice=R.Apply(preview) and L["Step opened. Earlier steps were not marked skipped."] or L["The preview changed or could not be opened. Review it and try again."]
		render()
	end,{height=28})
	apply:SetSize(165,28);apply:SetPoint("LEFT",refresh,"RIGHT",8,0)
	undo = W.Button(parent,L["Return to old step"],function()
		notice=R.Undo() and L["Returned to your previous step."] or L["Could not return to your previous step."]
		render()
	end,{height=28})
	undo:SetSize(140,28);undo:SetPoint("LEFT",apply,"RIGHT",8,0)
	startButton = W.Button(parent,L["Open suggested guide"],function()
		if R.ApplyStart(startPreview) then
			startMode, notice = nil, L["Suggested guide opened. Your old guide tabs and quest log were left alone."]
			ns.Fire("SHOW_FRAME")
		else notice = L["The suggestion changed or the guide could not be opened. Review it again; a free guide tab may be needed."] end
		render()
	end,{height=28})
	startButton:SetSize(165,28);startButton:SetPoint("LEFT",refresh,"RIGHT",8,0)
	modeButton = W.Button(parent,"",function()
		startMode, notice = not startMode, nil
		render()
	end,{height=28})
	modeButton:SetSize(142,28);modeButton:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-46)
	content:ClearAllPoints()
	content:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-90)
	content:SetPoint("TOPRIGHT",parent,"TOPRIGHT",-pad,-90)
	R.Go, R.Return, R.Refresh, R.StartGuide, R.ModeButton = apply, undo, refresh, startButton, modeButton
end

local function showSection()
	if UI.ShowPicker then UI.ShowPicker() end
	if UI.Picker and UI.Picker.ShowSection then UI.Picker.ShowSection(key) end
end
function R.Show()
	startMode, notice = nil, nil
	showSection()
end
function R.ShowStart()
	startMode, notice = true, nil
	showSection()
end
ns.RegisterCommand("resumefromhere", R.Show, title)
ns.RegisterCommand("catchup", R.ShowStart, L["Find a leveling guide from your current progress"])
UI.RegisterSection({key=key, label=L["Resume"], order=46, icon="guides", build=build, render=render})
