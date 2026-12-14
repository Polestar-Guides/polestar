-- Runtime adapter for the opt-in party catch-up prototype. It consumes the
-- receiver's quest log and database; an invite contains only a guide + key.
local _, ns = ...
local P, E, C, U = ns.Party, ns.Engine, ns.Compat, ns.PartyCatchUp
local invite = nil
local TTL = 90
local L = ns.L

local function recordSet(list, into)
	for _,q in ipairs(list or {}) do into[q]=true end
end

local function localEnv(Q)
	local info = C.GetPlayerInfo()
	local ctx = Q.PlayerContext(info)
	return {
		record=Q.GetQuest,
		state=function(id)
			if C.IsQuestCompleted(id) then return "done" end
			if not C.IsOnQuest(id) then return Q.GetQuest(id) and "unstarted" or nil end
			return C.IsQuestReadyForTurnIn(id) and "ready" or "active"
		end,
		allowed=function(id,r)
			if r.skill and (not C.GetSkillRank or not C.GetSkillRank(r.skill)) then return false, "unknown profession eligibility" end
			local prereqs={}
			recordSet(r.pre,prereqs); recordSet(r.preAll,prereqs)
			return Q.CheckAvailable(id,ctx,function(q)
				return q ~= id and (prereqs[q] or C.IsQuestCompleted(q)) or false
			end,C.IsOnQuest,{lowLevel=true,skillRank=C.GetSkillRank})
		end,
	}
end

local function qualify(step,g, info)
	return not (step.optional or g.optional or E.StepHiddenFor(step,info)) and ns.Guides.Matches(g.only,info)
end

local function splitGuide(g, at)
	local Q = ns.QuestDB
	if not (Q and (Q.IsLoaded() or Q.Load())) then return nil,"Enable the Polestar quest database before building a catch-up route." end
	local info=C.GetPlayerInfo()
	local env=localEnv(Q)
	local scope,err=U.Scope(g,at,function(step,goal)return qualify(step,goal,info) end,env.state)
	if not scope then return nil,err end
	local plan,why=U.Plan(scope,env)
	if not plan then return nil,why end
	local refs={}
	for i=1,at-1 do
		local step=g.steps[i]
		for _,goal in ipairs(step.goals or {}) do
			if goal.quest and qualify(step,goal,info) then
				local q=goal.quest
				refs[q]=refs[q] or {}
				refs[q][#refs[q]+1]=goal
			end
		end
	end
	return plan,refs
end

local function place(Q,r,ref,goal)
	for _,kind in ipairs({"npc","object"}) do
		local getter = kind=="npc" and Q.GetNpc or Q.GetObject
		for _,id in ipairs(ref and ref[kind] or {}) do
			local e = getter and getter(id)
			if e and e.spawns and #e.spawns > 0 then
				local p=e.spawns[1]
				for _,row in ipairs(e.spawns) do if row.map==r.zone then p=row; break end end
				goal.map,goal.x,goal.y,goal.f=p.map,p.x,p.y,p.f
				goal[kind]=id
				goal[kind=="npc" and "npcName" or "objName"] = e.name
				return
			end
		end
	end
end

local function plain(goal)
	-- Keep actionable metadata, but never carry a guide's skip/branch/optional
	-- directives or automation from an unrelated route into this temporary tab.
	local out={}
	for _,k in ipairs({"t","quest","title","text","npc","npcName","object","objName","map","x","y","f","z","area",
		"target","count","item","itemName","oi","fromNpcs","note","location","objType","logLine","group","npcFaction","upto","direct"}) do
		out[k]=goal[k]
	end
	return out
end

local work={kill=true,collect=true,complete=true,talk=true,use=true,interact=true}

function U.Materialize(plan, refs, Q)
	local steps={}
	for _,a in ipairs(plan.actions) do
		local r=Q.GetQuest(a.id)
		if not r then return nil,"Missing quest data for "..a.id end
		local title=r.title or ("Quest "..a.id)
		local goals={}
		for _,g in ipairs(refs[a.id] or {}) do
			if (a.stage==1 and g.t=="accept") or (a.stage==3 and g.t=="turnin") or (a.stage==2 and work[g.t]) then
				goals[#goals+1]=plain(g)
				if a.stage~=2 then break end
			end
		end
		if #goals==0 then
			local t=({"accept","complete","turnin"})[a.stage]
			local goal={t=t,quest=a.id,title=title,direct=a.direct}
			if a.stage~=2 then place(Q,r,a.stage==1 and r.start or r.finish,goal) end
			goals[1]=goal
		end
		steps[#steps+1]={title=title,goals=goals}
	end
	return steps
end

-- Use an ASCII separator: the active Polestar font may not have arrows.
local SEP = " / "

function U.PreviewRows(plan, steps, nameOf, mapName)
	local rows, byId = {}, {}
	for i,a in ipairs(plan.actions) do
		local row=byId[a.id]
		if not row then
			row={title=a.title or nameOf(a.id), phases={}, zones={}, seen={}, starts=a.stage}
			byId[a.id],rows[#rows+1]=row,row
		end
		row.phases[#row.phases+1]=({L["Pick up"],L["Do objectives"],L["Hand in"]})[a.stage]
		for _,g in ipairs(steps[i] and steps[i].goals or {}) do
			local zone=g.map and mapName(g.map)
			if zone and not row.seen[zone] then row.zones[#row.zones+1]=zone; row.seen[zone]=true end
		end
	end
	local out={}
	for _,row in ipairs(rows) do
		row.detail=row.starts==3 and L["Hand in only"] or table.concat(row.phases,SEP)
		row.location=#row.zones>0 and table.concat(row.zones,", ") or L["Location not pinned"]
		out[#out+1]=row.title.."\n"..row.detail..SEP..row.location
	end
	local label={
		["eligibility"]=L["not eligible on this character"],["level"]=L["level too low"],
		["exclusive quest"]=L["different quest choice already taken"],
		["unknown quest state"]=L["quest not verified in this copy"],
		["no eligible prerequisite alternative"]=L["no eligible prerequisite found"],
	}
	for _,b in ipairs(plan.blocked) do
		local row={title=L["Blocked: %s"]:format(nameOf(b.id)),detail=label[b.reason] or b.reason,
			location=b.at~=b.id and nameOf(b.at) or nil,blocked=true}
		rows[#rows+1]=row
		out[#out+1]=row.title.."\n"..row.detail..(row.location and (SEP..row.location) or "")
	end
	return out, rows
end

-- Summarize the whole plan; quest details remain available separately.
function U.PreviewSummary(plan, getQuest)
	local quests = {}
	for _,a in ipairs(plan.actions) do
		quests[a.id]=true
	end
	local count=0
	for _ in pairs(quests) do count=count+1 end
	local blocked=#plan.blocked
	local status=blocked==0 and L["Ready to catch up"] or
		(count>0 and L["Can't fully catch up yet"] or L["Can't catch up yet"])
	local function questCount(n) return n==1 and L["1 quest"] or L["%d quests"]:format(n) end
	local lines={status,count==0 and L["No quests available"] or count==1 and L["1 quest available"] or L["%d quests available"]:format(count)}
	local reasons,order={},{}
	local requiredLevel
	for _,b in ipairs(plan.blocked) do
		local r=b.reason=="level" and getQuest and getQuest(b.at)
		if r and r.minLevel then requiredLevel=math.max(requiredLevel or 0,r.minLevel) end
	end
	local labels={
		level=requiredLevel and L["level %d required"]:format(requiredLevel) or L["higher level required"], eligibility=L["character requirements not met"],
		["exclusive quest"]=L["different quest choice already taken"],
		["unknown quest state"]=L["quest data needs checking"],
		["unknown quest"]=L["quest data needs checking"],
		["no eligible prerequisite alternative"]=L["prerequisites not met"],
	}
	for _,b in ipairs(plan.blocked) do
		local label=labels[b.reason] or b.reason
		if not reasons[label] then reasons[label]=0; order[#order+1]=label end
		reasons[label]=reasons[label]+1
	end
	for _,label in ipairs(order) do
		lines[#lines+1]=L["%s: %s"]:format(questCount(reasons[label]),label)
	end
	return table.concat(lines,"\n"),blocked>0 and L["Start partial catch-up"] or L["Start catch-up"]
end

function U.CurrentPreview()
	if invite and GetTime()-invite.time<=TTL and P.CatchUpLeader(invite.key) then
		return invite.preview
	end
end

function U.ClosePreview()
	if invite then invite.preview=nil end
	ns.Fire("PARTY_CATCHUP_INVITE")
end

function U.PanelLabel()
	if invite and GetTime()-invite.time<=TTL and P.CatchUpLeader(invite.key) then return L["Preview catch-up"] end
	if UnitIsGroupLeader and UnitIsGroupLeader("player") and ns.Get("party.share") then return L["Invite to catch up"] end
end

function U.PanelClick()
	local label=U.PanelLabel()
	if label==L["Preview catch-up"] then return U.Command("preview") end
	if label then return U.Command("send") end
end

-- Engine plans may remove quest work. Catch Up must read registered work
-- and map the resolved anchor key into that source, not reuse its index.
function U.SourceGuide(g)
	local seen={}
	while g and g.base do
		if seen[g] then return nil end
		seen[g]=true; g=g.base
	end
	return g
end

local function preview(build)
	if not invite or GetTime()-invite.time > TTL or not P.CatchUpLeader(invite.key) then
		invite=nil
		return ns.Print(L["No current catch-up invitation from your party leader."])
	end
	if C.InCombat and C.InCombat() then return ns.Print(L["Check the catch-up route after combat."]) end
	local g,at,byHint=P.ResolveSyncStep(invite.at)
	if not g then return ns.Print(({g=L["The leader's guide is not installed."],c=L["The leader's guide isn't for this character."],s=L["Your copy does not contain the leader's step."]})[at] or L["The catch-up step could not be found."]) end
	local anchor=P.StepKey(g,at)
	g=U.SourceGuide(g)
	at=g and (P.StepAt(g,invite.at.key) or P.StepAt(g,anchor))
	if not at then return ns.Print(L["Your copy does not contain the leader's step."]) end
	local plan,refs=splitGuide(g,at)
	if not plan then return ns.Print(refs) end
	local label=g.steps[at].title or L["Step %d"]:format(at)
	if plan.ready then
		invite=nil
		return ns.Print(L["You're already caught up to %s."]:format(label))
	end
	local ids,n={},0
	for _,a in ipairs(plan.actions) do if not ids[a.id] then ids[a.id]=true; n=n+1 end end
	ns.Print(L["Catch up to %s: %d quests, %d actions, %d blocked."]:format(label,n,#plan.actions,#plan.blocked))
	for i,b in ipairs(plan.blocked) do
		if i>5 then break end
		ns.Print((C.GetQuestTitle(b.id) or ("Quest "..b.id))..": "..b.reason.." ("..b.at..")")
	end
	if not build then
		local steps=U.Materialize(plan,refs,ns.QuestDB) or {}
		local function nameOf(q) return C.GetQuestTitle(q) or ("Quest "..q) end
		local _,rows=U.PreviewRows(plan,steps,nameOf,function(map) return C.GetMapName and C.GetMapName(map) end)
		local summary,actionLabel=U.PreviewSummary(plan,ns.QuestDB.GetQuest)
		invite.preview={label=label,count=n,blocks=#plan.blocked,rows=rows,byHint=byHint,summary=summary,actionLabel=actionLabel}
		ns.Fire("PARTY_CATCHUP_INVITE")
		return plan
	end
	if #plan.actions==0 then return plan end
	-- A second explicit consent action starts the local route. Never skip to
	-- their guide or open it unexpectedly after reload.
	local steps,why=U.Materialize(plan,refs,ns.QuestDB)
	if not steps then return ns.Print(why) end
	return U.StartTogether(plan,steps,label,invite.key,invite.at)

end

function U.TogetherStarted()
	invite=nil
	ns.Fire("PARTY_CATCHUP_INVITE")
	ns.Fire("SHOW_FRAME")
end

function U.Receive(at,key,name)
	if not P.CatchUpLeader(key) then return end
	local now=GetTime()
	invite={at=at,key=key,time=now}
	ns.Print(L["%s invited you to catch up. Open Preview catch-up in the Party Panel."]:format(name))
	ns.Fire("PARTY_CATCHUP_INVITE")
end

function U.Command(arg)
	if arg=="preview" then return preview(false)
	elseif arg=="accept" then return preview(true)
	elseif arg=="decline" then
		invite=nil
		ns.Fire("PARTY_CATCHUP_INVITE")
		return ns.Print(L["Catch-up invitation declined."])
	elseif arg=="send" then
		return P.RequestSync("catchup")
	end
	return ns.Print(L["Use /polestar party catchup send, preview, accept, or decline."])
end

ns.On("PARTY_LIVE",function(on)
	if not on then
		invite=nil
	end
end)
