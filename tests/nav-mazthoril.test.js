'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Winterspring: skirt the Mazthoril elites on the way to Donova (#7198)', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua'], before: "stub.clientBuild = '71542'",
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Nav/Nav.xml'] }, 'Polestar_Nav', 'Polestar_Nav_Kalimdor'],
		script: `
			local P = Polestar_NavEngine
			P.budget = math.huge
			-- Winterspring live 64.79,52.14 to the Strange Sources hand-in at 31.01,45.71.
			local start = {x=6065.373, y=-4916.757, z=753}
			local donova = {x=6369.726, y=-2518.377}
			-- Forever spawnz: Cobalt Wyrmkin (7435) and Mageweaver (7437) beside the old walk,
			-- plus Spellmaw (10662) on the northern approach.
			local spawns = {{6048.1,-4376.1,713.3}, {6077.7,-4340.1,723.9}, {6088.3,-4490.8,677.5},
				{6122.2,-4662.4,717.6}, {6112.5,-4501.8,677.7}, {6282.8,-4491.7,721.3}}
			local function walk(style, level, goal, from)
				local pts, why, _, job = P.FindSync(1, from or start, goal, {profile="Alliance", walkLevel=level, style=style, swimFactor=2.37})
				assert(pts and job.walkChecked and not job.reached, tostring(why))
				local closest = math.huge
				for i=2,#pts do
					local a,b = pts[i-1],pts[i]
					local dx,dy,dz = b.x-a.x,b.y-a.y,b.z-a.z
					for _,s in ipairs(spawns) do
						local x,y,z = s[1]-a.x,s[2]-a.y,s[3]-a.z
						local t = math.max(0,math.min(1,(x*dx+y*dy+z*dz)/math.max(.001,dx*dx+dy*dy+dz*dz)))
						closest = math.min(closest,math.sqrt((x-t*dx)^2+(y-t*dy)^2+(z-t*dz)^2))
					end
				end
				emit({style=style, closest=closest, yards=job.yards})
			end
			for _,style in ipairs({"balanced","safest","roads"}) do walk(style,54,donova) end
			-- The previous guide objective at Darkwhisper Gorge (59.8,74.2).
			walk("balanced",54,donova,{x=5021.2,y=-4562.467})
			walk("balanced",54,{x=6048.1,y=-4376.1,z=713.3})
		`,
	});
	assert.equal(emitted.length, 5);
	for (const route of emitted.slice(0, 3)) {
		assert.ok(route.closest > 30, JSON.stringify(route));
		assert.ok(route.yards < 3700, JSON.stringify(route));
	}
	assert.ok(emitted[3].closest > 30, 'the walk from Darkwhisper Gorge avoids the packs too');
	assert.ok(emitted[4].closest < 2, 'a destination in the camp stays reachable');
});
