-- Goldshire rejoin scenes, driven through the arrow on the shipped maps.
local M = {}
local inn, stray = {-9462.7,16.2,57}, {-9434,22,58}
local elwynn = {-9978,214,30.456078186035}
local dughan, mine = {-9465.5,74,56.8}, {-9791.249,164.438,27.373}
local frame = 1/60

local function place(p)
	stub.nav.place(p[1],p[2])
	stub.nav.player.z=p[3]
end

function M.setup()
	local nav=stub.nav
	local b=nav.maps[9000]
	nav.level,nav.faction=60,"Alliance"
	b.left,b.right,b.top,b.bottom=1535.417,-1935.417,-7939.583,-10254.166
	nav.Compat.GetPlayerUnitPosition=function()
		local p=nav.player
		return p.wx,p.wy,p.z,p.c
	end
	place(inn)
	-- The scheduler always gets the same game frames and work clock.
	local at,work
	debugprofilestop=function()
		if at~=stub.now then at,work=stub.now,0 end
		work=work+.02
		return at*1000 + work
	end
end

function M.run(case)
	local nav,N,E=stub.nav,Polestar.Nav,Polestar_NavEngine
	nav.useGameGround()
	local jobs={}
	local find=E.Find
	E.Find=function(c,a,b,cb,options)
		local record={to=b,options=options}
		jobs[#jobs+1]=record
		record.job=find(c,a,b,function(points,cost,job)
			if not jobs[2] and case=="ride" then points[#points].rideFrom=points[#points-1] end
			if not jobs[2] and case=="wet" then points.wet=12 end
			if not jobs[2] and case=="floor" then points[#points].z=points[#points].z+12 end
			record.answered,record.points,record.cost=true,points,cost
			cb(points,cost,job)
		end,options)
		return record.job
	end
	local function target(p)
		local m,x,y=nav.mapPoint(p[1],p[2])
		N.SetTarget(m,x,y,"walk",nil,nil,p[3])
	end
	local function step()
		stub.advance(frame,frame)
		return N.Sample()
	end
	local function untilFrame(done)
		for _=1,1800 do step(); if done() then return end end
		error("timed out waiting for " .. case)
	end
	local function lastAnswered() return jobs[#jobs] and jobs[#jobs].answered end
	local function at(p,t)
		return p and math.abs(p.x-t[1])<.001 and math.abs(p.y-t[2])<.001 and math.abs(p.z-t[3])<.001
	end
	-- Without a chokepoint the last walk is handled by Nav.Sample itself.
	if case=="direct" then N.travel.SplitWalk=nil end
	local goal=case=="open" and mine or elwynn
	if case=="open" then place(dughan) end
	target(goal)
	untilFrame(lastAnswered)
	local old=assert(jobs[1].points)
	for _=1,180 do step() end
	if case=="open" then
		local x,y,z=-9530,76,58
		place({x,y,z})
		local state,_,_,dx,dy,measured=N.Sample()
		assert(state=="travel" and measured and E.Sight(0,x,y,z,x+dx,y+dy,nil,nav.faction,true))
		local along,off=N.walk.Progress(0,goal[1],goal[2])
		assert(along and along>0 and off>4 and off<10, "distance off path: " .. tostring(off))
		for _=1,180 do step() end
		return {searches=#jobs}
	end
	if case=="retarget" then
		E.budget,E.rushBudget,E.calmBudget,E.burstBudget,E.sliceMax=.5,.5,.5,.5,.5
	end
	if case=="policy" then Polestar.Set("nav.routeStyle","roads") end
	place(stray)
	if case=="retarget" then
		untilFrame(function() return jobs[2] and jobs[2].job.frames>0 end)
		local pending=jobs[2]
		assert(pending.job.rejoinPolicy and not pending.job.done and not pending.answered, "expected a pending rejoin")
		target(dughan)
		untilFrame(function() return #jobs>2 and lastAnswered() end)
		assert(pending.job.cancelled and not pending.answered, "a late answer replaced the new walk")
		local newest=jobs[#jobs]
		assert(not newest.job.rejoined and at(newest.to,dughan) and newest.points)
		return {checked=newest.job.walkChecked}
	end
	if case=="clear" then
		assert(N.Sample()=="routing" and jobs[2] and not jobs[2].answered)
		place(inn)
		local state,_,_,dx,dy,measured=N.Sample()
		assert(state=="travel" and measured and E.Sight(0,inn[1],inn[2],inn[3],inn[1]+dx,inn[2]+dy,nil,nav.faction,true))
		return {searches=#jobs}
	end
	if case=="pending" or case=="direct" then
		local legs,index=N.GetRoute()
		assert(legs and (index==#legs)==(case=="direct"), "wrong walk leg for this replay")
		for i=0,120 do
			local state,_,angle,dx,dy,measured=N.Sample()
			if jobs[2] and jobs[2].answered then
				assert(jobs[2].job.rejoined and state=="travel" and measured)
				assert(E.Sight(0,stray[1],stray[2],stray[3],stray[1]+dx,stray[2]+dy,nil,nav.faction,true))
				return {frames=i}
			end
			assert(state=="routing" and not angle and not dx and not dy and not measured and not N.walk.LastAim(),
				"the old walk points through the inn while the rejoin is pending")
			stub.advance(frame,frame)
		end
		error("missing rejoin bearing")
	end
	untilFrame(function() return #jobs>1 and lastAnswered() end)
	local job,line=jobs[2].job,assert(jobs[2].points)
	assert(job.walkChecked and at(line[#line],goal))
	if case=="after" then
		assert(job.rejoined)
		Polestar.Set("nav.routeStyle","roads")
		untilFrame(function() return #jobs>2 and lastAnswered() end)
		local newest=jobs[#jobs]
		assert(not newest.job.rejoined and newest.points)
		return {checked=newest.job.walkChecked,style=newest.options.style}
	end
	if case~="arrive" then
		assert(not job.rejoined and line[#line-1]~=old[#old-1], "used an incompatible old walk")
		return {checked=job.walkChecked,style=jobs[2].options.style}
	end
	assert(job.rejoined, "expected a local turn onto the remaining walk")
	assert(line[#line-1]==old[#old-1], "the checked suffix was not reused")
	assert(job.expansions < jobs[1].job.expansions)

	local prefetch, redundant = E.Prefetch, 0
	E.Prefetch=function(...)
		local handle=prefetch(...)
		if not handle then redundant=redundant+1 end
		return handle
	end
	nav.speed=7
	local last, maxTurn, arrived = nil,0,false
	local frames=0
	for i=1,1200 do
		local state,_,_,dx,dy,measured=N.Sample()
		if state=="arrived" then arrived=true;break end
		local p=nav.player
		assert(state=="travel" and measured and dx and dy,"lost the walking instruction")
		local ax,ay=p.wx+dx,p.wy+dy
		assert(E.Sight(0,p.wx,p.wy,p.z,ax,ay,nil,nav.faction,true),"blocked bearing")
		local angle=math.atan2(dy,dx)
		if last then maxTurn=math.max(maxTurn,math.abs((angle-last+math.pi)%(2*math.pi)-math.pi)) end
		last=angle
		local d=math.sqrt(dx*dx+dy*dy)
		assert(d>.001)
		-- The avatar never snaps or brakes at a waypoint.
		local x,y=p.wx+.7*dx/d,p.wy+.7*dy/d
		local heights,z={},nil
		local n=E.SurfacesAt(0,x,y,heights)
		for j=1,n or 0 do
			local h=heights[j]
			if (not z or math.abs(h-p.z)<math.abs(z-p.z)) and E.Sight(0,p.wx,p.wy,p.z,x,y,h,nav.faction,true) then z=h end
		end
		assert(z,"blocked footstep")
		if (x-goal[1])^2+(y-goal[2])^2<30^2 then
			local terrain=stub.rejoinGround(0,x,y)
			if terrain and math.abs(terrain-z)<=3 then z=terrain end
		end
		nav.place(x,y);nav.player.z=z
		for _=1,6 do
			local s,_,_,nx,ny,seen=step()
			assert(s=="arrived" or (s=="travel" and seen and nx and ny
				and E.Sight(0,x,y,z,x+nx,y+ny,nil,nav.faction,true)), "blocked intermediate frame " .. frames)
			frames=frames+1
		end
	end
	return {arrived=arrived,searches=#jobs,redundant=redundant,frames=frames,maxTurn=maxTurn*180/math.pi,work=job.expansions}
end

return M
