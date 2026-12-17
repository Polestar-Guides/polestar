-- Goldshire and Undercity rejoin scenes, driven through the arrow on the shipped maps.
local M = {}
local inn, stray = {-9462.7,16.2,57}, {-9434,22,58}
local elwynn, mine = {-9978,214,30.456078186035}, {-9791.249,164.438,27.373}
local upper, below, drop = {1493.75,389.5833333333,-62}, {1460.4166666667,422.9166666667,-84}, {1489.5833333333,422.9166666667,-62}
local frame = 1/60

local function place(p)
	stub.nav.place(p[1],p[2])
	stub.nav.player.z=p[3]
end

function M.setup(case)
	local nav=stub.nav
	local b=nav.maps[9000]
	nav.level,nav.faction=60,"Alliance"
	b.left,b.right,b.top,b.bottom=1535.417,-1935.417,-7939.583,-10254.166
	if case=="oneway" then
		nav.faction="Horde"
		b.left,b.right,b.top,b.bottom=900,-500,2200,800
	end
	nav.Compat.GetPlayerUnitPosition=function()
		local p=nav.player
		local height = p.z
		if case=="inferred" or case=="initialFloor" then height=nil end
		return p.wx,p.wy,height,p.c
	end
	local starts={oneway=upper,open={-9465.5,74,56.8}}
	place(starts[case] or inn)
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
	local advanced
	local find=E.Find
	E.Find=function(c,a,b,cb,options)
		local record={to=b,options=options}
		jobs[#jobs+1]=record
		record.job=find(c,a,b,function(points,cost,job)
			-- The avatar has walked on while the sliced recovery was busy.
			if case=="moving" and job.rejoined then
				local p=assert(points[5])
				advanced=math.sqrt((p.x-stray[1])^2+(p.y-stray[2])^2)
				place({p.x,p.y,p.z})
			end
			if case=="passage" and record==jobs[1] then
				for i=2,#points-1 do points[i].terrainTurn=true end
				for i=#points-2,#points-1 do points[i].covered,points[i].terrainTurn=true,nil end
			end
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
	local goals={oneway=drop,retarget=mine,budget=mine,open=mine,inferred=mine,initialFloor=mine}
	local goal=goals[case] or elwynn
	target(goal)
	untilFrame(lastAnswered)
	local old=assert(jobs[1].points)
	-- A floor discovered in the five seconds after an initial heightless ask
	-- triggers its own fresh search. Exercise that separately from a later stray.
	local settleFrames = case=="inferred" and 360 or 180
	for _=1,settleFrames do step() end
	if case=="open" then
		local x,y,z=-9530,76,58
		place({x,y,z})
		local state,_,_,dx,dy,measured=N.Sample()
		assert(state=="travel" and measured and E.Sight(0,x,y,z,x+dx,y+dy,nil,nav.faction,true),
			"no immediately visible aim on the open walk")
		local along,off=N.walk.Progress(0,goal[1],goal[2])
		assert(along>60 and off>4 and off<10)
		for _=1,180 do step() end
		assert(#jobs==1,"open ground launched another full path search")
		return
	end
	local point=case=="oneway" and below or stray
	place(point)
	if case=="budget" then E.rejoinBudget=20 end
	if case=="door" then
		local x,y,z=stray[1],stray[2],stray[3]
		table.insert(stub.rejoinDoors[0],{width=.5,sill=2,path={{x-8,y,z},{x-4,y,z},{x,y,z}}})
	end
	untilFrame(function() return #jobs>1 end)
	local recovery=jobs[2]
	if case=="retarget" then
		untilFrame(function() return recovery.job.rejoinWork and recovery.job.rejoinWork>0 end)
		assert(not recovery.answered, "recovery must still be sliced")
		local replacement={-9465.5,74,56.8}
		target(replacement)
		untilFrame(function() return #jobs>2 and lastAnswered() end)
		assert(recovery.job.cancelled and not recovery.answered, "old goal published a late callback")
		local newest=jobs[#jobs]
		assert(not newest.job.rejoined and newest.points and at(newest.to,replacement))
		return
	end
	untilFrame(function() return recovery.answered end)
	if case=="door" then
		assert(not recovery.job.rejoined and not recovery.job.rejoinWork,"a rejoin cut across a surveyed doorway")
		return
	end
	local job,line=recovery.job,assert(recovery.points)
	if case=="oneway" or case=="budget" then
		assert(not job.rejoined and job.rejoinWork and job.rejoinWork>0, "local recovery should decline")
		assert(at(line[#line],goal) and job.walkChecked, "the ordinary walk must reach its requested floor")
		if case=="oneway" then
			local bottom={1485.4166666667,431.25,-84}
			for i=2,#line do
				assert(not (at(line[i-1],bottom) and at(line[i],drop)), "climbed a one-way drop")
			end
			assert(job.yards>150 and (job.rejoinVerified or 0)==0)
			-- The ordinary downhill walk traverses the actual directed drop.
			local lowerWalk
			find(0,{x=1497.7,y=415.5,z=-62},{x=1434.5,y=404.9,z=-85.2},function(points)
				lowerWalk=assert(points)
			end,recovery.options)
			untilFrame(function() return lowerWalk end)
			local fell=false
			for i=2,#lowerWalk do
				if at(lowerWalk[i-1],drop) and at(lowerWalk[i],bottom) then fell=true end
			end
			assert(fell,"the downhill control missed the native drop")
		else
			assert(job.rejoinWork<=20 and job.expansions>job.rejoinWork)
		end
		return
	end
	if case=="inferred" or case=="initialFloor" then
		assert(jobs[1].job.from.z==nil and at(job.from,stray),
			"the first ask had no client height and the recovery starts on the resolved floor")
	end
	if case=="initialFloor" then
		assert(not job.rejoined and job.walkChecked and at(line[#line],goal),
			"a newly resolved starting floor must get a checked path to the goal")
		return
	end
	assert(job.rejoined and line.joinEnd>1,"expected a local turn onto the remaining walk")
	if case=="passage" then
		local a,b=old[#old-2],old[#old-1]
		local kept
		for i=line.joinEnd,#line-1 do
			if at(line[i],{a.x,a.y,a.z}) then
				kept=line[i].covered and line[i+1].covered and at(line[i+1],{b.x,b.y,b.z})
			end
		end
		assert(kept,"the rejoined walk lost the turns of a passage")
		local state=N.Sample()
		local _,off=N.walk.Progress(0,goal[1],goal[2])
		local left=N.walk.LiveLeft(0,goal[1],goal[2],goal[3])
		assert(state=="travel" and off and off<5 and left and left<=job.yards+10,"the planner cannot read the rejoined walk")
		for i=1,#line do
			local q=line[i]
			place({q.x,q.y,q.z})
			N.Sample()
			if q.covered then
				local along,_,covered=N.walk.Progress(0,goal[1],goal[2])
				assert(along and covered==true,"cover missing on the rejoined passage")
				return
			end
		end
		error("no covered segment on the rejoined walk")
	end
	if case=="inferred" then
		local floors={}
		assert(E.SurfacesAt(0,stray[1],stray[2],floors)==1 and floors[1]==stray[3])
		assert(job.walkChecked and #jobs==2)
		return
	end
	if case=="moving" then
		local state,_,_,dx,dy,measured=N.Sample()
		local p,q=line[5],line[6]
		assert(advanced and advanced>10 and state=="travel" and measured and dx and dy)
		assert(dx*(q.x-p.x)+dy*(q.y-p.y)>0, "aim points back along the completed connector")
		assert(E.Sight(0,p.x,p.y,p.z,p.x+dx,p.y+dy,nil,nav.faction,true)
			and E.WalkSegment(0,p.x,p.y,p.z,p.x+dx,p.y+dy,nil,nav.faction), "blocked forward aim")
		assert(#jobs==2,"movement along the connector started an extra search")
		return
	end
	if case=="floor" then
		place({-9438,6,75})
		for _=1,1200 do
			local state,_,_,dx,dy,measured=step()
			local p=nav.player
			assert(not (state=="travel" and measured and dx and dy and E.Sight(0,p.wx,p.wy,p.z,p.wx+dx,p.wy+dy,nil,nav.faction,true)), "a stale aim survived the floor change")
		end
		assert(#jobs>2,"no new search on changing floor")
		for i=3,#jobs do assert(not jobs[i].job.rejoined and not jobs[i].points) end
		return
	end
	if case=="surface" then
		local function segment(a,b) return E.WalkSegment(0,-9434,22,a,-9433.95,22,b,nav.faction) end
		assert(segment(58,58),"missing dry ground control")
		assert(not segment(66,58) and not segment(58,66),"joined two unrelated floors")
		return
	end
	if case=="beside" then
		-- A player keeping a yard to the side of the road never touches its points.
		local samples,back=0,0
		for i=line.joinEnd+1,#line-1 do
			local p,q=line[i],line[i+1]
			local dx,dy=q.x-p.x,q.y-p.y
			local d=math.sqrt(dx*dx+dy*dy)
			local ux,uy=dx/d,dy/d
			for s=0,d,.7 do
				local x,y,z=p.x+ux*s-uy,p.y+uy*s+ux,p.z+(q.z-p.z)*s/d
				local heights,floor={},nil
				for k=1,E.SurfacesAt(0,x,y,heights) or 0 do
					if not floor or math.abs(heights[k]-z)<math.abs(floor-z) then floor=heights[k] end
				end
				if floor and math.abs(floor-z)<3 then
					place({x,y,floor})
					for _=1,6 do step() end
					local state,_,_,ax,ay=N.Sample()
					if state=="travel" and ax then
						samples=samples+1
						if ax*ux+ay*uy<math.cos(math.rad(100))*math.sqrt(ax*ax+ay*ay) then back=back+1 end
					end
				end
			end
		end
		return {samples=samples,back=back}
	end
	if case=="late" then
		-- A mounted player turns a quarter of a second after the arrow does.
		local speed,lag=14,15
		local bearings={}
		for i=1,60*120 do
			local state,_,_,dx,dy=step()
			if state=="arrived" then return {arrived=true,seconds=i/60} end
			bearings[i]=state=="travel" and dx and math.atan2(dy,dx) or bearings[i-1] or 0
			local a=bearings[math.max(1,i-lag)]
			local p=nav.player
			local x,y=p.wx+math.cos(a)*speed/60,p.wy+math.sin(a)*speed/60
			local heights,z={},nil
			for k=1,E.SurfacesAt(0,x,y,heights) or 0 do
				local h=heights[k]
				if (not z or math.abs(h-p.z)<math.abs(z-p.z)) and E.Sight(0,p.wx,p.wy,p.z,x,y,h,nav.faction,true) then z=h end
			end
			if z then
				if (x-goal[1])^2+(y-goal[2])^2<30^2 then
					local terrain=stub.rejoinGround(0,x,y)
					if terrain and math.abs(terrain-z)<=3 then z=terrain end
				end
				place({x,y,z})
			end
		end
		return {arrived=false}
	end
	if case=="passed" then
		local W=N.walk
		local function near(x,y)
			for i,p in ipairs(line) do if (p.x-x)^2+(p.y-y)^2<.1 then return i end end
			error("the rejoined walk changed")
		end
		-- Beside the leaving segment of `j`, `s` yards along it and `side` yards off.
		local function beside(j,s,side)
			local p,q=line[j],line[j+1]
			local dx,dy=q.x-p.x,q.y-p.y
			local d=math.sqrt(dx*dx+dy*dy)
			return p.x+dx*s/d-dy*side/d,p.y+dy*s/d+dx*side/d,d
		end
		local j=near(-9514.6,43)
		local x,y,d=beside(j,2,1)
		local z=line[j].z
		local function passed(px,py,pz,stop) return W.PassedRejoin(E,0,px,py,pz,j,stop,nav.faction) end
		assert(passed(x,y,z),"a point passed a yard to the side still holds")
		local bx,by=beside(j,-2,1)
		assert(not passed(bx,by,z),"a point still ahead was passed")
		assert(not passed(x,y,z+20),"passed from another floor")
		assert(not passed(x,y,nil),"passed without a known floor")
		assert(not passed(x,y,z,j),"passed a travel stop")
		-- A stop just beyond the point bounds the place that is checked.
		local walk,far=E.WalkSegment,0
		E.WalkSegment=function(c,ax,ay,az,tx,ty,...)
			far=math.max(far,math.sqrt((tx-line[j].x)^2+(ty-line[j].y)^2))
			return walk(c,ax,ay,az,tx,ty,...)
		end
		local clipped=passed(x,y,z,j+3/d)
		E.WalkSegment=walk
		assert(clipped and far>0 and far<3.01,"looked past the travel stop")
		local sight=E.Sight
		E.Sight=function() return false end
		local unseen=passed(x,y,z)
		E.Sight=sight
		assert(not unseen,"passed towards a place out of sight")
		local blocked=N.danger.Blocked
		N.danger.Blocked=function() return true end
		local unsafe=passed(x,y,z)
		N.danger.Blocked=blocked
		assert(not unsafe,"passed across blocked ground")
		-- A wall of the shipped maps beside the next turn.
		j=near(-9622.9,31.25)
		local wx,wy=beside(j,.7,-1)
		local walked,open=E.WalkSegment,nil
		E.WalkSegment=function(...)
			local ok,height=walked(...)
			open=ok
			return ok,height
		end
		local through=passed(wx,wy,62)
		E.WalkSegment=walked
		assert(open==false and not through,"passed through a wall")
		return
	end
	if case=="clip" then
		-- The travel leg stops half a yard along this first dry segment.
		local p,q=line[1],line[2]
		local span=math.sqrt((p.x-q.x)^2+(p.y-q.y)^2)
		assert(span>.5)
		local stop=1+.5/span
		local function clipped() return N.walk.RejoinAim(E,0,p.x,p.y,p.z,stop) end
		local map,wx,wy=clipped()
		assert(map==0 and math.abs(math.sqrt((wx-p.x)^2+(wy-p.y)^2)-.5)<1e-5)
		local blocked=N.danger.Blocked
		local calls=0
		N.danger.Blocked=function(c,x,y,tx,ty,...)
			if c==0 and x==p.x and y==p.y and (tx~=x or ty~=y) then
				calls=calls+1
				return true
			end
			return blocked(c,x,y,tx,ty,...)
		end
		local aim=clipped()
		N.danger.Blocked=blocked
		assert(calls>0 and not aim,"the close travel stop crossed blocked ground")
		return
	end
	if case=="style" then
		Polestar.Set("nav.routeStyle","roads")
		untilFrame(function() return #jobs>2 and lastAnswered() end)
		local newest=jobs[#jobs]
		assert(newest.options.style=="roads" and not newest.job.rejoined and newest.points)
		return
	end
	assert(case=="arrive")
	local nearby=0
	for _,p in ipairs(old) do
		if (p.x-stray[1])^2+(p.y-stray[2])^2 <= 80^2 then
			nearby=nearby+1
			assert(not E.Sight(0,stray[1],stray[2],stray[3],p.x,p.y,p.z,nav.faction,true))
		end
	end
	assert(nearby>0)
	local goalX,goalY=goal[1],goal[2]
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
		if (x-goalX)^2+(y-goalY)^2<30^2 then
			local terrain=stub.rejoinGround(0,x,y)
			if terrain and math.abs(terrain-z)<=3 then z=terrain end
		end
		nav.place(x,y);nav.player.z=z
		for _=1,6 do
			local s,_,_,nx,ny,seen=step()
			assert(s=="arrived" or (s=="travel" and seen and nx and ny
				and E.Sight(0,x,y,z,x+nx,y+ny,nil,nav.faction,true)), "blocked intermediate frame")
			frames=frames+1
		end
	end
	return {arrived=arrived,searches=#jobs,frames=frames,maxTurn=maxTurn*180/math.pi}
end

return M
