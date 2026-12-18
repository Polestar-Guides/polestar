-- Pure first stage of a party catch-up planner. The recipient supplies quest
-- records and local state. This does not read account data from the leader,
-- accept quests, advance the guide, or change SavedVariables.
local _, ns = ...
local CatchUp = {}
ns.PartyCatchUp = CatchUp

local ACCEPT, OBJECTIVES, TURN_IN = 1, 2, 3
local MAX_SCOPE, MAX_VISITS, MAX_DEPTH, MAX_ACTIONS = 60, 1500, 30, 180
local goals = { accept=ACCEPT, kill=OBJECTIVES, collect=OBJECTIVES,
	complete=OBJECTIVES, talk=OBJECTIVES, use=OBJECTIVES, interact=OBJECTIVES, turnin=TURN_IN, direct=TURN_IN }

local stateRank = { done=TURN_IN, ready=OBJECTIVES, active=ACCEPT, unstarted=0 }

local function copy(a)
	local duplicate = {}
	for k,v in pairs(a) do duplicate[k]=v end
	return duplicate
end

-- Rows before the anchor actually shown by the leader. The caller applies
-- class/race/optional guide predicates for the recipient; quest metadata
-- independently gates prerequisites and eligibility in Plan.
function CatchUp.Scope(guide, anchor, qualifies, state)
	if type(guide) ~= "table" or not guide.steps or not guide.steps[anchor] then return nil, "unknown anchor" end
	local out, seen = {}, {}
	for i=1,anchor-1 do
		local step = guide.steps[i]
		for _,goal in ipairs(step.goals or {}) do
			local q,stage = goal.quest,goals[goal.t]
			if q and stage and (not qualifies or qualifies(step,goal)) then
				if seen[q] then
					seen[q].stage = math.max(seen[q].stage,stage)
					seen[q].direct = seen[q].direct or goal.direct or goal.t=="direct"
				else
					local entry={id=q,stage=stage,direct=goal.direct or goal.t=="direct"}
					seen[q],out[#out+1]=entry,entry
				end
			end
		end
	end
	-- Budget unfinished work, not the history of a long-running guide.
	local pending = {}
	for _, entry in ipairs(out) do
		local rank = state and stateRank[state(entry.id)]
		if not rank or rank < entry.stage then
			if #pending >= MAX_SCOPE then return nil, "scope too large" end
			pending[#pending + 1] = entry
		end
	end
	return pending
end

-- env.record(id) -> { pre, preAll, excl, title }; env.state(id) ->
-- "done", "ready", "active", "unstarted", or nil ("unknown").
-- env.allowed(id, record) must answer static blockers only: not whether its
-- prerequisite is complete now. Every root is transactional: a blocked root
-- cannot leave unrelated pickups from a partially explored dependency chain.
function CatchUp.Plan(scope, env)
	if type(scope) ~= "table" or #scope > MAX_SCOPE then return nil,"scope too large" end
	local actions,done,blocked,visits = {},{},{},0
	local direct={}
	for _,root in ipairs(scope) do if root.direct then direct[root.id]=true end end
	local function rank(id) return stateRank[env.state(id)] end
	local function resolve(q,stage,plan,sim,stack,depth)
		visits=visits+1
		if depth>MAX_DEPTH or visits>MAX_VISITS then return false,"scope too complex",q end
		if stack[q] then return false,"prerequisite cycle",q end
		local actual=rank(q)
		if actual==nil then return false,"unknown quest state",q end
		local cur=math.max(actual,sim[q] or 0)
		if cur>=stage then return true end
		local quest=env.record(q)
		if not quest then return false,"unknown quest",q end
		if cur==0 then
			local ok,why=env.allowed(q,quest)
			if not ok then return false,why or "ineligible",q end
			for _,x in ipairs(quest.excl or {}) do
				if (rank(x) or 0)>0 or (sim[x] or 0)>0 then return false,"exclusive quest",x end
			end
			stack[q]=true
			for _,p in ipairs(quest.preAll or {}) do
				local ok,why,where=resolve(p,TURN_IN,plan,sim,stack,depth+1)
				if not ok then stack[q]=nil; return false,why,where end
			end
			local pre=quest.pre or {}
			if #pre>0 then
				local satisfied,best,bestSim
				for _,p in ipairs(pre) do
					if rank(p)==TURN_IN or sim[p]==TURN_IN then satisfied=true; break end
				end
				if not satisfied then
					for _,p in ipairs(pre) do
						local temp, candidate=copy(plan),copy(sim)
						local ok=resolve(p,TURN_IN,temp,candidate,stack,depth+1)
						if ok and (not best or #temp<#best) then best,bestSim=temp,candidate end
					end
					if not best then stack[q]=nil; return false,"no eligible prerequisite alternative",q end
					for i=#plan+1,#best do plan[i]=best[i] end
					for k,v in pairs(bestSim) do sim[k]=v end
				end
			end
			stack[q]=nil
		end
		for i=direct[q] and TURN_IN or cur+1,stage do
			if #plan>=MAX_ACTIONS then return false,"plan too large",q end
			plan[#plan+1]={id=q,stage=i,title=quest.title,direct=direct[q]}
		end
		sim[q]=stage
		return true
	end
	for _,root in ipairs(scope) do
		local plan,sim=copy(actions),copy(done)
		local ok,why,where=resolve(root.id,root.stage,plan,sim,{},1)
		if ok then actions,done=plan,sim else blocked[#blocked+1]={id=root.id,reason=why,at=where} end
	end
	return {actions=actions,blocked=blocked,ready=#actions==0 and #blocked==0}
end
