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

-- Count the entire scheduler slice on a frame that runs a re-ask or its
-- callback. It includes setup and any other jobs in that pump. A coroutine
-- can resume more than once in a frame. Measure the wait through delivery.
local asks, tracked, initial = {}, {}, nil
local moving, active, delivered = false, false, nil
local function counters() return {longest=0,frames=0,late=0} end
local repeats, other = counters(), counters()
local onSlice = P.onSlice
P.onSlice = function(name, spent)
	if onSlice then onSlice(name, spent) end
	if name ~= "Polestar_Nav/PathJobs" then return end
	if moving or active then
		local c = active and repeats or other
		c.longest = math.max(c.longest,spent)
		c.frames = c.frames+1
		if spent > P.lastSlice then c.late = c.late+1 end
	end
	active = false
end

local resume = coroutine.resume
coroutine.resume = function(thread, job, ...)
	local r = type(job)=="table" and tracked[job.owner or job]
	if not r then return resume(thread, job, ...) end
	active = true
	local began = os.clock()
	local ok, points, cost = resume(thread, job, ...)
	local spent = (os.clock() - began) * 1000
	if job.notify then r.deliveryMs = r.deliveryMs+spent else r.cpuMs = r.cpuMs+spent end
	return ok, points, cost
end

local find = P.Find
P.Find = function(map,from,to,callback,opts)
	local o = {}
	for k,v in pairs(opts) do o[k]=v end
	if not reuse then o.goalSearch=nil end
	local started = stub.now
	local r = {cpuMs=0, deliveryMs=0}
	local handle = find(map,from,to,function(line,cost,job)
		assert(line,tostring(cost))
		if not initial then initial=line end
		r.expansions,r.skipped,r.resumes = job.expansions,job.goalSkips or 0,job.frames
		r.rejoined = job.rejoined == true
		if not profiling and tracked[job] then
			r.cost, r.line = cost, {}
			for i,p in ipairs(line) do r.line[i] = {x=p.x,y=p.y,z=p.z} end
		end
		callback(line,cost,job)
		r.wait = math.floor((stub.now-started)/frame+.5)
		-- The callback can yield while preparing the line. Sample its bearing
		-- only on the frame where it actually replaces the old walk.
		if r.line then delivered = r end
	end,o)
	-- Hold scheduling fixed in the deterministic replay so each pair starts
	-- at the same XYZ. The timed profile runs the unmodified control.
	if moving then
		if not reuse and not profiling then handle.repeatGoal=true end
		asks[#asks+1], tracked[handle] = r, r
	end
	return handle
end
place(start)
local map,mx,my = nav.mapPoint(gx,gy)
N.SetTarget(map,mx,my,"Elwynn goal",nil,nil,gz)
local worstFrame = 0
local function sample()
	local began = os.clock()
	stub.advance(frame,frame)
	local state, _, _, north, west, measured = N.Sample()
	if delivered then
		delivered.bearing = {state=state,north=north,west=west,measured=not not measured}
		delivered = nil
	end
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
-- A slow machine can still be delivering the last request when movement stops.
for i=1,1200 do
	if not asks[#asks] or asks[#asks].wait then break end
	sample()
end
for _,r in ipairs(asks) do assert(r.expansions and r.expansions>0 and r.wait,"unfinished re-ask") end
emit({repeats=repeats,other=other,frames=#trace,yards=yards,asks=asks,worstFrameMs=worstFrame,startDistance=distance(start),endDistance=distance(trace[#trace])})
