-- Read-only diagnostics for the current guide step.
local _, ns = ...
local UI, W, L = ns.UI, ns.Widgets, ns.L
local B, KEY, TITLE = {}, "QuestBlocker", L["Quest Blocker"]
UI.QuestBlocker = B
local panel, shell, scroll, text, lookup, queued
local MAX_ROWS, MAX_NAMES = 14, 6

local function idOf(id)
	return type(id) == "number" and id > 0 and id or nil
end

local function questTitle(C, Q, id, fallback)
	local name = (Q.GetQuestTitle and Q.GetQuestTitle(id)) or (C.GetQuestTitle and C.GetQuestTitle(id))
	return name or fallback or (L["Quest #%d"]):format(id)
end

local function add(out, kind, label, why, nextStep, quest)
	if #out.rows >= MAX_ROWS then out.more = out.more + 1; return end
	out.rows[#out.rows+1] = {kind=kind, label=label, why=why, nextStep=nextStep, quest=quest}
end

local function names(C,Q,list)
	local out={}
	for i=1,math.min(#list,MAX_NAMES) do
		local id=list[i]
		local title=questTitle(C,Q,id)
		if C.IsOnQuest(id) then title=title .. (C.IsQuestReadyForTurnIn(id) and L[" (ready to hand in)"] or L[" (in your log)"]) end
		out[#out+1]=title
	end
	if #list>MAX_NAMES then out[#out+1]=(L["%d more"]):format(#list-MAX_NAMES) end
	return table.concat(out, ", ")
end

local function missing(C,list)
	local out={}
	for _, p in ipairs(list or {}) do if not C.IsQuestCompleted(p) then out[#out+1]=p end end
	return out
end

local function betterRef(C, all, any, fallback)
	local ref
	for _, list in ipairs({all,any}) do
		for _, p in ipairs(list) do
			if C.IsOnQuest(p) and C.IsQuestReadyForTurnIn(p) then return p end
			if not ref and C.IsOnQuest(p) then ref=p end
		end
	end
	return ref or all[1] or any[1] or fallback
end

local objective = {kill=true, collect=true, complete=true, interact=true, use=true}
local function previousObjective(E, guide, from, id)
	for i=from-1,math.max(1,from-60),-1 do
		local steps=guide.steps
		for _, goal in ipairs((steps and steps[i] and steps[i].goals) or {}) do
			if goal.quest==id and objective[goal.t] then
				local v=E.GetStepView(i,true)
				if v and not v.skipped and (not E.StepGate or E.StepGate(i)==nil) then
					for _, g in ipairs(v.goals or {}) do
						if g.quest==id and objective[g.t] and not g.optional and not g.side and (g.status=="active" or g.status=="pending") then
							return (E.StepNumber and E.StepNumber(i)) or i
						end
					end
				end
				break
			end
		end
	end
end

local function diagnose(out,E,C,Q,g,guide,i,info)
	local id=idOf(g.quest)
	local subject=g.text or g.subject or L["Guide objective"]
	if not id then
		if g.status=="done" or g.status=="skipped" or g.status=="na" then return end
		add(out,g.manual and "manual" or "objective",subject,
			g.manual and L["This objective needs your check-off."] or L["This guide objective is still open."],
			L["Follow the guide’s written objective; no quest requirement is confirmed."])
		return
	end
	local title=questTitle(C,Q,id,g.subject)
	local rec=Q.GetQuest and Q.GetQuest(id)
	local ref=rec and id or nil
	if C.IsQuestFailed and C.IsQuestFailed(id) then
		add(out,"failed",title,L["The game marks this quest as failed."],L["Check the quest log for restart instructions. Nothing was abandoned."],ref)
	elseif C.IsQuestCompleted(id) then
		add(out,"done",title,L["The game records this quest as already turned in."],nil,ref)
	elseif g.dismissed or g.status=="skipped" then
		add(out,"skipped",title,L["This objective is marked skipped in this guide."],L["Review it in All steps if you meant to keep it."],ref)
	elseif C.IsOnQuest(id) then
		if C.IsQuestReadyForTurnIn(id) then
			add(out,"ready",title,L["Ready to hand in."],ref and L["Use Quest details to check the turn-in NPC."] or L["Check your quest log for the turn-in location."],ref)
		elseif g.t=="turnin" then
			local prior=previousObjective(E,guide,i,id)
			add(out,"objectives",title,L["In your quest log, but not ready to hand in."],
				prior and (L["Review unfinished objectives at guide step %d."]):format(prior) or L["Open your quest log and finish its unchecked objectives."],ref)
		elseif g.t=="accept" then
			add(out,"active",title,L["Already accepted and in your quest log."],L["Work on its objectives instead of looking for the giver."],ref)
		elseif g.status~="done" and g.status~="na" then
			local p=g.progress
			local nextStep= L["Follow the current guide objective."]
			if type(p)=="table" and p.kind=="count" and type(p.cur)=="number" and type(p.max)=="number" then
				nextStep=(L["Objective progress: %d/%d."]):format(p.cur,p.max)
			end
			add(out,"active",title,L["In your quest log. This objective is still open."],nextStep,ref)
		end
	else
		local floor=(type(g.waitsLevel)=="number" and g.waitsLevel) or (rec and tonumber(rec.minLevel))
		if floor and info and type(info.level)=="number" and info.level<floor then
			add(out,"level",title,(L["Requires level %d. You’re level %d."]):format(floor,info.level),L["Return after reaching the required level."],ref)
			return
		end
		local ok, reason
		-- Do not call the availability checker with its default level of 1 before player info is ready.
		if rec and info and type(info.level)=="number" and Q.PlayerContext and Q.CheckAvailable then
			ok, reason=Q.CheckAvailable(id,Q.PlayerContext(info),C.IsQuestCompleted,C.IsOnQuest,
				{lowLevel=true,skillRank=C.GetSkillRank})
		end
		if reason=="prerequisite" then
			local all, any=missing(C,rec.preAll),missing(C,rec.pre)
			if #any~=#(rec.pre or {}) then any={} end
			local parts={}
			if #all>0 then parts[#parts+1]=(L["Finish all of: %s."]):format(names(C,Q,all)) end
			if #any>0 then parts[#parts+1]=(L["Finish any one of: %s."]):format(names(C,Q,any)) end
			add(out,"prerequisite",title,L["A prerequisite quest is not turned in."],
				#parts>0 and table.concat(parts," ") or L["Check the quest chain in Lookup."],betterRef(C,all,any,ref))
		elseif reason=="exclusive" then
			local lock={}
			for _, p in ipairs(rec.excl or {}) do
				if C.IsQuestCompleted(p) or C.IsOnQuest(p) then lock[#lock+1]=p end
			end
			add(out,"exclusive",title,L["A mutually exclusive quest is active or completed."],
				#lock>0 and (L["Conflicting quest: %s."]):format(names(C,Q,lock)) or L["Check the quest chain in Lookup."],ref)
		elseif reason=="eligibility" then
			if info and info.faction and rec.faction and info.faction~=rec.faction then
				add(out,"faction",title,(L["This quest is for %s."]):format(L[rec.faction]),L["Use your faction’s route."],ref)
			elseif rec.holiday then
				add(out,"event",title,L["This is an event quest. The database cannot confirm the event is active."],L["Check the in-game event or the quest giver."],ref)
			else
				add(out,"eligibility",title,L["The quest database does not list your character as eligible."],L["Check its race, class, or faction requirements in Lookup."],ref)
			end
		elseif reason=="skill" then
			local skill=C.GetSkillLineName and C.GetSkillLineName(rec.skill)
			add(out,"skill",title,L["A profession requirement is unmet."],
				skill and (L["Check training for %s."]):format(skill) or L["Check the required profession in Lookup."],ref)
		elseif g.unavailableText or g.noticeText then
			add(out,"guide",title,g.unavailableText or g.noticeText,L["Check the quest chain or giver in Lookup."],ref)
		elseif g.t~="accept" then
			add(out,"missing",title,L["This quest isn’t in your log and isn’t marked complete."],L["Check where to accept it before working on this objective."],ref)
		elseif ok then
			add(out,"giver",title,L["The database shows no unmet requirement. The giver may still not offer it."],
				g.npcName and (L["Check with %s."]):format(g.npcName) or L["Use Quest details to check the quest giver."],ref)
		else
			add(out,"unknown",title,L["No blocker could be confirmed from the available data."],
				L["Check the guide note and the quest giver; don’t skip on this diagnosis alone."],ref)
		end
	end
end

function B.Inspect()
	local E,C,Q=ns.Engine,ns.Compat,ns.QuestDB or {}
	local result={rows={},more=0}
	if C.InCombat and C.InCombat() then result.message=L["Quest Blocker can refresh after combat."]; return result end
	local guide,i=E.GetGuide(),E.GetStepIndex()
	if not guide or not i then result.message=L["Open a guide with an active step to check it."]; return result end
	result.number=(E.StepNumber and E.StepNumber(i)) or i
	local view=E.GetStepView(i,true)
	if not view then result.message=L["There’s no visible guide step to check."]; return result end
	local info=C.GetPlayerInfo and C.GetPlayerInfo()
	if Q.IsLoaded and not Q.IsLoaded() and Q.Load then
		local _,why=Q.Load()
		if why=="off" then result.note=L["The Quest Database is off. Only game and guide evidence is shown."]
		elseif why then result.note=L["The Quest Database is unavailable. Only game and guide evidence is shown."] end
	end
	result.title=view.title or guide.title
	if view.skipped then
		add(result,"skipped",L["Guide step"],L["This step is marked skipped."],L["Review it in All steps if you meant to keep it."])
		return result
	end
	local gate=E.StepGate and E.StepGate(i)
	if gate~=nil then
		add(result,"condition",L["Guide condition"],
			type(view.why)=="string" and view.why or L["This step doesn’t apply to your character right now."],
			L["Review the guide note for its conditions."])
		return result
	end
	local seen={}
	for _,g in ipairs(view.goals or {}) do
		if g.t~="note" and not g.optional and not g.side and not g.folded and (g.status~="na" or g.waitsLevel or g.unavailableText or g.lost) then
			local key=g.quest and (tostring(g.quest)..":"..tostring(g.t== "accept" and "accept" or g.t=="turnin" and "turnin" or "objective"))
			-- Multiple objectives for one quest can each have their own progress.
			if g.t~="accept" and g.t~="turnin" then key=nil end
			if not key or not seen[key] then
				diagnose(result,E,C,Q,g,guide,i,info)
				if key then seen[key]=true end
			end
		end
	end
	if #result.rows==0 then result.message=L["No confirmed blocker on this step. Check the guide note or refresh after your quest log changes."] end
	return result
end

local priority={failed=1,prerequisite=2,level=2,exclusive=2,faction=2,eligibility=2,event=2,skill=2,guide=3,objectives=3,missing=3,ready=4,giver=5,active=6,done=7}
local function render()
	if not panel then return end
	W.ShellTitle(shell,TITLE,L["Why the current guide step isn’t moving"])
	local p=B.Inspect()
	B.Result=p
	local lines={}
	if p.number then lines[#lines+1]=(L["Step %d: %s"]):format(p.number,p.title or L["Guide step"]) end
	if p.note then lines[#lines+1]=p.note end
	if p.message then lines[#lines+1]=p.message end
	local best
	for _,r in ipairs(p.rows) do
		lines[#lines+1]=r.label .. "\n" .. r.why .. (r.nextStep and "\n" .. r.nextStep or "")
		if r.quest and (not best or (priority[r.kind] or 8)<(priority[best.kind] or 8)) then best=r end
	end
	if p.more>0 then lines[#lines+1]=(L["%d more objectives. See the guide for the full list."]):format(p.more) end
	B.DetailQuest=best and best.quest
	lookup:SetEnabled(B.DetailQuest~=nil and UI.ShowLookup~=nil)
	text:SetText(table.concat(lines,"\n\n"))
	W.SetScrollContent(scroll, math.max(16, math.ceil(text:GetStringHeight())+16))
end

local function build(parent, hub)
	panel,shell=parent,hub
	local pad=W.SHELL.pad
	local refresh=W.Button(parent,L["Refresh"],render,{height=28})
	refresh:SetSize(100,28); refresh:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-12)
	lookup=W.Button(parent,L["Quest details"],function()
		render()
		if B.DetailQuest and UI.ShowLookup then UI.ShowLookup({kind="quest",id=B.DetailQuest}) end
	end,{height=28})
	lookup:SetSize(133,28); lookup:SetPoint("LEFT",refresh,"RIGHT",8,0)
	scroll=W.Scroll(parent)
	scroll:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-54)
	scroll:SetPoint("BOTTOMRIGHT",parent,"BOTTOMRIGHT",-pad,-16)
	text=W.Text(scroll.Child,"body","text")
	text:SetPoint("TOPLEFT",scroll.Child,"TOPLEFT",0,-2)
	text:SetPoint("TOPRIGHT",scroll.Child,"TOPRIGHT",-16,-2)
	text:SetJustifyH("LEFT")
	text:SetWordWrap(true)
	scroll:HookScript("OnSizeChanged",function()
		if panel:IsVisible() and UI.Picker.Section()==KEY then
			W.SetScrollContent(scroll,math.max(16,math.ceil(text:GetStringHeight())+16))
		end
	end)
	B.Refresh,B.Lookup=refresh,lookup
end

local function visible()
	return panel and panel:IsVisible() and UI.Picker.Section()==KEY
end
local function schedule()
	if queued or not visible() then return end
	queued=true
	ns.After(.15,function() queued=false; if visible() then render() end end)
end

function B.Show()
	UI.ShowPicker()
	UI.Picker.ShowSection(KEY)
	if scroll then W.ScrollTo(scroll,0) end
end
ns.RegisterCommand("blocker",B.Show,TITLE)
UI.RegisterSection({key=KEY,label=TITLE,order=49,icon="search",build=build,render=render})
ns.On("STEP_CHANGED",schedule)
ns.On("GUIDE_CHANGED",schedule)
ns.On("STEP_UPDATED",schedule)
ns.On("QUESTDB_LOADED",schedule)
ns.RegisterEvent("QUEST_LOG_UPDATE",schedule)
ns.RegisterEvent("PLAYER_LEVEL_UP",schedule)
ns.RegisterEvent("PLAYER_REGEN_ENABLED",schedule)
