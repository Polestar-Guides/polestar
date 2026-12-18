-- Walk for a minute along the live 3D mesh, away from the Elwynn goal.
local reuse = ...
local N, P, nav = Polestar.Nav, Polestar_NavEngine, stub.nav
local gx, gy, gz = -9978, 214, 30.456078186035
local frame = 1/60
nav.useGameGround()
local profiling = os.getenv("POLESTAR_GOAL_PROFILE")=="1"
if profiling and os.getenv("POLESTAR_GOAL_BUDGET") then
	local cap = tonumber(os.getenv("POLESTAR_GOAL_BUDGET"))
	assert(cap and cap>=P.sliceMin and cap<math.huge, "budget must be finite and at least Path.sliceMin")
	P.budget,P.rushBudget,P.calmBudget,P.burstBudget,P.sliceMax = cap,cap,cap,cap,cap
end

local function place(p)
	nav.place(p.x,p.y)
	nav.player.z = p.z
end

local function distance(p)
	return math.sqrt((p.x-gx)^2+(p.y-gy)^2)
end

local start = {x=-9434,y=22,z=58}
local trace,yards = {},0
local path = assert(P.FindSync(0,start,{x=-8990,y=-120},{profile="Alliance",walkLevel=60}))
for i=2,#path do
	local a,b=path[i-1],path[i]
	local d=math.sqrt((a.x-b.x)^2+(a.y-b.y)^2)
	while #trace < 3600 and (#trace+1)*7*frame <= yards+d do
		local t=((#trace+1)*7*frame-yards)/d
		trace[#trace+1]={x=a.x+t*(b.x-a.x),y=a.y+t*(b.y-a.y),z=a.z+t*(b.z-a.z)}
	end
	yards=yards+d
end
assert(#trace==3600)
yards=#trace*7*frame
P.ClearCaches()

-- Attribute actual CPU only while each full search coroutine runs. The scheduler
-- reads a separate deterministic clock, so host load cannot move the player.
local elapsed, resume = {}, coroutine.resume
local longest, resumes, late = 0, 0, 0
coroutine.resume = function(thread, job, ...)
	if type(job) ~= "table" or elapsed[job] == nil then return resume(thread, job, ...) end
	local began = os.clock()
	local ok, points, cost = resume(thread, job, ...)
	local spent = (os.clock() - began) * 1000
	if job.repeatGoal then
		longest = math.max(longest, spent)
		resumes = resumes + 1
		if spent > P.lastSlice then late = late + 1 end
	end
	elapsed[job] = elapsed[job] + spent
	return ok, points, cost
end

local asks,initial = {},nil
local moving = false
local find = P.Find
P.Find = function(map,from,to,callback,opts)
	local o = {}
	for k,v in pairs(opts) do o[k]=v end
	if not reuse then o.goalSearch=nil end
	local r = {}
	if moving then asks[#asks+1]=r end
	local handle = find(map,from,to,function(line,cost,job)
		assert(line,tostring(cost))
		if not initial then initial=line end
		r.expansions,r.skipped = job.expansions,job.goalSkips or 0
		r.cpuMs,r.slices = elapsed[job],job.frames
		callback(line,cost,job)
	end,o)
	-- Hold scheduling fixed in the deterministic replay so each pair starts
	-- at the same XYZ. The timed profile runs the unmodified control.
	if moving and not reuse and not profiling then handle.repeatGoal=true end
	elapsed[handle] = 0
	return handle
end
place(start)
local map,mx,my = nav.mapPoint(gx,gy)
N.SetTarget(map,mx,my,"Elwynn goal",nil,nil,gz)
local worstFrame = 0
local function sample()
	local began = os.clock()
	stub.advance(frame,frame)
	N.Sample()
	if moving then worstFrame=math.max(worstFrame,(os.clock()-began)*1000) end
end
for i=1,1200 do
	sample()
	if i>=240 and initial then break end
end
assert(initial,"initial measured walk missing")
moving=true
nav.speed=7
for _,p in ipairs(trace) do place(p);sample() end
moving=false
for i=1,300 do sample() end
for _,r in ipairs(asks) do assert(r.expansions and r.expansions>0,"unfinished re-ask") end
emit({longest=longest, resumes=resumes, late=late, frames=#trace,yards=yards,asks=asks,worstFrameMs=worstFrame,startDistance=distance(start),endDistance=distance(trace[#trace])})
