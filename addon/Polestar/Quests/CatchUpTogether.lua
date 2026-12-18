-- One accepted Catch Up run: the recipient does the quests; the inviting
-- leader gets a helper tab driven only by that recipient's progress.
local _,ns=...
local U,P,E,C,L=ns.PartyCatchUp,ns.Party,ns.Engine,ns.Compat,ns.L
local offered,pending,owner,helper,incoming
local serial=0
local LIMIT,TTL=180,90

local function leader() return UnitIsGroupLeader and UnitIsGroupLeader("player") end
local function send(text) return P.SendCatchUp({text}) end
local function packet(kind,token,body) return "2J|"..kind.."|"..token..(body and ("|"..body) or "") end
local function tabOf(id)
	for i,t in ipairs(E.GetTabs()) do if t.guideId==id then return i end end
end
local closing=false
local function close(id)
	local i=id and tabOf(id)
	if i then closing=true; E.CloseTab(i,true); closing=false end
end
-- Keep cancellation transport alive after local run state is cleared.
-- Back off to one retry per five seconds until sent or the peer leaves.
local cancellations={}
local function reject(token,key)
	local text=packet("X",token)
	if send(text) then cancellations[token]=nil; return true end
	if not key or not P.CatchUpMember(key) or cancellations[token] then return false end
	local queued={key=key,delay=0.5}
	cancellations[token]=queued
	local function retry()
		if cancellations[token]~=queued then return end
		if not P.CatchUpMember(queued.key) or send(text) then cancellations[token]=nil; return end
		queued.delay=math.min(queued.delay*2,5)
		C_Timer.After(queued.delay,retry)
	end
	C_Timer.After(queued.delay,retry)
	return false
end

function U.InviteSent(at)
	offered={guide=at.guide,key=at.key,time=GetTime(),used={}}
	incoming=nil
end

-- The invitation is the leader's consent to help one accepting teammate.
-- The recipient opens nothing until the leader has opened their helper tab.
function U.StartTogether(plan,steps,label,key,at)
	if pending or owner then return ns.Print(L["Finish or close your current catch-up tab first."]) end
	if not ns.Get("party.share") then return ns.Print(L["Enable Party sharing to catch up together."]) end
	serial=serial+1
	local hash=0
	for byte in (P.CatchUpSelf() or ""):gmatch(".") do hash=(hash*33+byte:byte())%1000000000 end
	local token=(math.floor(GetTime()*1000)%1000000000).."-"..(serial%1000).."-"..hash
	local id="lookup/catchup/"..token
	local ok,why=ns.RegisterGuide({id=id,pack="lookup",tier="free",title=L["Catch up: %s"]:format(label),
		category="Party",steps=steps,lookup={kind="catchup",id=serial}})
	if not ok then return ns.Print(L["Could not create catch-up route: %s"]:format(tostring(why))) end
	local messages={packet("A",token,at.key.."|"..at.guide)}
	local parts,chunk={},1
	local function flush()
		if #parts>0 then messages[#messages+1]=packet("R",token,chunk.."|"..table.concat(parts,",")); parts={}; chunk=chunk+1 end
	end
	local size=0
	for _,a in ipairs(plan.actions) do
		local row=a.id..":"..a.stage
		if size+#row+1>190 then flush(); size=0 end
		parts[#parts+1]=row; size=size+#row+1
	end
	flush()
	messages[#messages+1]=packet("E",token,tostring(#plan.actions))
	pending={token=token,key=key,id=id,actions=plan.actions,time=GetTime()}
	if not P.SendCatchUp(messages) then
		pending=nil; reject(token,key)
		return ns.Print(L["The catch-up request was not sent. Try again."])
	end
	C_Timer.After(10,function()
		if pending and pending.token==token then
			pending=nil; reject(token,key)
			ns.Print(L["The leader did not join the catch-up run. Ask for a fresh invitation."])
		end
	end)
	return id
end

local function refsAndAllowed(g,at,Q)
	local refs,allowed,visits={},{},0
	local function visit(q,depth)
		if allowed[q] then return true end
		visits=visits+1
		if depth>30 or visits>1500 then return false end
		allowed[q]=true
		local r=Q.GetQuest(q)
		if r then
			for _,list in ipairs({r.pre or {},r.preAll or {}}) do
				for _,p in ipairs(list) do if not visit(p,depth+1) then return false end end
			end
		end
		return true
	end
	for i=1,at-1 do
		for _,goal in ipairs(g.steps[i].goals or {}) do
			if goal.quest then
				local q=goal.quest
				refs[q]=refs[q] or {}; refs[q][#refs[q]+1]=goal
				if not visit(q,1) then return end
			end
		end
	end
	return refs,allowed
end

local function openHelper(run,name)
	if C.InCombat and C.InCombat() then return false end
	local Q=ns.QuestDB
	if not (Q and (Q.IsLoaded() or Q.Load())) then return false end
	-- Use registered steps: the leader's planned copy may have removed a
	-- quest for the recipient's class, which the leader can still help with.
	local g=U.SourceGuide(ns.Guides.Get(offered.guide))
	local at=g and P.StepAt(g,offered.key)
	if not at then return false end
	local refs,allowed=refsAndAllowed(g,at,Q)
	if not refs then return false end
	for _,a in ipairs(run.actions) do if not allowed[a.id] or not Q.GetQuest(a.id) then return false end end
	local steps=U.Materialize({actions=run.actions},refs,Q)
	if not steps then return false end
	for i,step in ipairs(steps) do
		local stage=run.actions[i].stage
		for _,goal in ipairs(step.goals) do
			local what=({L["Pick up"],L["Do objectives"],L["Hand in"]})[stage]
			local subject=step.title
			if stage==2 then
				what=({kill=L["Kill"],collect=L["Collect"],talk=L["Talk to"],use=L["Use"],complete=L["Complete"],interact=L["Interact with"]})[goal.t] or what
				subject=goal.target or goal.itemName or goal.npcName or goal.title or subject
			end
			-- Keep native verbs and target metadata for the action buttons.
			-- Engine completion is still supplied by the recipient run.
			goal.text=L["Help %s: %s %s"]:format(name,what,subject)
		end
	end
	local id="lookup/catchup/help-"..run.token
	local label=g.steps[at].title or L["Step %d"]:format(at)
	local ok=ns.RegisterGuide({id=id,pack="lookup",tier="free",title=L["Catch up with %s: %s"]:format(name,label),
		category="Party",steps=steps,lookup={kind="catchup",id=serial,catchUpRun=run.token}})
	if not ok then return false end
	helper={token=run.token,key=run.key,id=id,total=#steps,bits=string.rep("0",#steps),seq=0}
	if not E.OpenTab(id,true,false) then helper=nil; return false end
	if not send(packet("Y",run.token)) then close(id); helper=nil; return false end
	ns.Fire("SHOW_FRAME")
	return true
end

function U.HelperDone(token,step)
	return helper and helper.token==token and leader() and P.CatchUpMember(helper.key) and helper.bits:sub(step,step)=="1" or false
end

local sending=false
local function progress()
	if not owner or sending then return end
	if not P.CatchUpLeader(owner.key) then
		local run=owner; owner=nil; reject(run.token,run.key); close(run.id); return
	end
	local done=E.TabStepDone(owner.id)
	if not done then
		local run=owner; owner=nil; reject(run.token,run.key); return
	end
	local bits={}
	for i in ipairs(owner.actions) do bits[i]=done[i] and "1" or "0" end
	bits=table.concat(bits)
	if owner.bits==bits then return end
	owner.seq=owner.seq+1
	sending=true
	local ok=send(packet("P",owner.token,owner.seq.."|"..bits))
	sending=false
	if owner then
		if ok then owner.bits,owner.retries=bits,0
		elseif (owner.retries or 0)<3 then
			owner.retries=(owner.retries or 0)+1
			local token=owner.token
			C_Timer.After(0.5,function() if owner and owner.token==token then progress() end end)
		else ns.Print(L["Catch-up progress was not sent. Check Party sharing."]) end
	end
end

function U.ReceiveRun(text,key,name)
	local kind,token,body=text:match("^2J|([AREYPX])|([%d%-]+)(.*)$")
	if not kind or #token>24 or (body~="" and body:sub(1,1)~="|") or not P.CatchUpMember(key) then return end
	body=body:sub(2)
	if incoming and GetTime()-incoming.time>10 then incoming=nil end
	if kind=="A" then
		if not leader() or not offered or GetTime()-offered.time>TTL then return end
		if offered.used[key] or helper then return reject(token) end
		local anchor,gid=body:match("^([^|]+)|([^|]+)$")
		if anchor~=offered.key or gid~=offered.guide then return end
		if incoming and (incoming.key~=key or incoming.token~=token) then return reject(token) end
		incoming={token=token,key=key,actions={},seen={},next=1,time=GetTime()}
	elseif kind=="R" then
		local run=incoming
		if not leader() or not run or run.key~=key or run.token~=token or GetTime()-run.time>10 then return end
		local n,rows=body:match("^(%d+)|([%d:,]+)$")
		if tonumber(n)~=run.next then return end
		local parsed={}
		for row in (rows or ""):gmatch("[^,]+") do
			local q,stage=row:match("^(%d+):([123])$")
			q,stage=tonumber(q),tonumber(stage)
			if not q or q<1 or q>2147483647 or #run.actions+#parsed>=LIMIT or run.seen[row] then incoming=nil; return reject(token) end
			run.seen[row]=true; parsed[#parsed+1]={id=q,stage=stage}
		end
		if #parsed==0 then incoming=nil; return end
		for _,a in ipairs(parsed) do run.actions[#run.actions+1]=a end
		run.next=run.next+1
	elseif kind=="E" then
		local run=incoming
		if not leader() or not run or run.key~=key or run.token~=token or GetTime()-run.time>10 then return end
		incoming=nil
		if tonumber(body)~=#run.actions or #run.actions==0 then return reject(token) end
		offered.used[key]=true
		if not openHelper(run,name) then reject(token,key); ns.Print(L["Could not open the shared catch-up tab."]) end
	elseif kind=="Y" then
		if not pending or pending.token~=token or pending.key~=key or not P.CatchUpLeader(key) then return end
		local run=pending; pending=nil
		owner={token=token,key=key,id=run.id,actions=run.actions,seq=0}
		if not E.OpenTab(run.id,true,false) then owner=nil; reject(token,key); return ns.Print(L["Close a guide tab to join the catch-up run."]) end
		U.TogetherStarted(); progress()
	elseif kind=="P" then
		if not helper or helper.token~=token or helper.key~=key or not leader() then return end
		local seq,bits=body:match("^(%d+)|([01]+)$")
		seq=tonumber(seq)
		if not seq or seq>1000000000 or seq<=helper.seq or #bits~=helper.total then return end
		helper.seq,helper.bits=seq,bits
		ns.Fire("PARTY_PROGRESS")
	elseif kind=="X" then
		if incoming and incoming.token==token and incoming.key==key then incoming=nil end
		if pending and pending.token==token and pending.key==key then pending=nil; ns.Print(L["The leader could not join the catch-up run. Ask for a fresh invitation."]) end
		if helper and helper.token==token and helper.key==key then local id=helper.id; helper=nil; close(id) end
		if owner and owner.token==token and owner.key==key then local id=owner.id; owner=nil; close(id) end
	end
end

local scheduled=false
local function requestProgress()
	if scheduled then return end
	scheduled=true
	C_Timer.After(0.1,function() scheduled=false; progress() end)
end
local function tabsChanged()
	if closing then return end
	if helper and not tabOf(helper.id) then local run=helper; helper=nil; reject(run.token,run.key) end
	requestProgress()
end
ns.On("TABS_CHANGED",tabsChanged)
ns.On("PARTY_PROGRESS",function()
	if helper and (not leader() or not P.CatchUpMember(helper.key)) then
		local run=helper; helper=nil; reject(run.token,run.key); close(run.id)
	end
	requestProgress()
end)
ns.On("STEP_CHANGED",requestProgress)
ns.RegisterEvent("QUEST_LOG_UPDATE",requestProgress)
ns.On("PARTY_LIVE",function(on)
	if not on then
		local h,o=helper,owner
		cancellations={}
		helper,owner,pending,incoming,offered=nil,nil,nil,nil,nil
		close(h and h.id); close(o and o.id)
	end
end)
