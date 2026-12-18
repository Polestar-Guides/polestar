'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');
// POLESTAR_GOAL_CORPUS=1 LUA=luajit node --test tests/nav-goal-corpus.test.js
// Run a selection in CI with the same projection, choice of origins and policies.
test('a changing origin keeps the ordinary walk across the shipped route corpora', t => {
	const { Geo } = require('../tools/lib/planner/geo');
	const { resolveRoutes } = require('../tools/lib/nav/eval/run');
	const { luaLiteral } = require('../tools/lib/travel/route');
	const { emitted: [frames] } = runAddon({script: `
local frames = {}
Polestar = { RegisterMapFrames=function(f) frames.era=f.era end }
dofile("addon/Polestar_Guides/MapFrames.lua")
local ns = {Nav={RegisterTravelData=function() end, RegisterCrossings=function(c) frames.forever=c.zones end}}
assert(loadfile("addon/Polestar/Nav/TravelData.lua"))("Polestar",ns)
emit(frames)`});
	// The guides only ship the Era frames they use. The reported Stormwind
	// walk starts on the Eastern Kingdoms continent map in the travel fixture.
	frames.era[1415] ??= require('./fixtures/travel/data/map-frames.json').era[1415];
	const geo = new Geo(frames);
	const selected = new Set(['goldshire-fargodeep', 'kharanos-thelsamar', 'barrens-taurajo-northwatch', 'sw-nwshore-grimand', 'b-uc-zinge-norman']);
	const full = process.env.POLESTAR_GOAL_CORPUS === '1';
	const raw = ['routes', 'acceptance', 'pathing'].flatMap(name => require(`../tools/lib/nav/eval/${name}.json`).routes);
	const queries = resolveRoutes(raw.filter(r => full || selected.has(r.id)), geo).map(({id, map, from, to, profile, level, danger}) =>
		({id, map, from, to, profile, level, danger}));
	if (!full) assert.equal(queries.length, selected.size);
	const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
	const { emitted: [result] } = runAddon({
		before:'stub.clientBuild = "70532"',
		stubs:['stub_encoding.lua'],
		addons:[{name:'Polestar_Nav', files}, {name:'Polestar', files:['Core/Init.lua']}],
		script:`
Polestar.Nav, Polestar.Maps = {}, {}
for _, name in ipairs({"Maps/WorldMap","Maps/ZoneLevels","Nav/Danger","Nav/GroundSafety"}) do
	assert(loadfile("addon/Polestar/" .. name .. ".lua"))("Polestar",Polestar)
end
assert(loadfile("tests/lua/nav_goal_corpus.lua"))(${luaLiteral(queries)})`,
	});
	assert.ok(result.queries >= queries.length * 2 && result.found > 0);
	assert.ok(result.hits > 0, 'at least one changed origin used the goal attachment');
	t.diagnostic(`${queries.length} routes, ${result.queries} comparisons, ${result.found} walks, ${result.hits} used the goal attachment`);
});

test('the 3D goal attachment is bounded and invalidated by policy, destination and map changes', () => {
	const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
	const { emitted } = runAddon({
		stubs: ['stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }],
		script: `
local P = Polestar_NavEngine
local queue, owner, danger = {}, {}, {}
P.after = function(f) queue[#queue+1] = f end
P.budget = math.huge
local goal = {x=-5352.104, y=-2959.167, z=323.921}
local function ask(style)
	local options = {goalSearch=owner, danger=danger, style=style}
	local result
	P.Find(0,{x=-5617.25, y=-497.892, z=401.493},goal,function(line,cost,job)
		assert(line,tostring(cost))
		assert(owner.attachment and #owner.attachment.nodes<=256)
		result = not not job.goalHit
	end,options)
	while #queue>0 do table.remove(queue,1)() end
	assert(result~=nil)
	return result
end
assert(not ask("balanced") and ask("balanced"))
danger[1] = 4
assert(not ask("balanced") and ask("balanced"))
assert(not ask("roads"))
goal.reach = 10
assert(not ask("roads"))
P.ClearCaches()
assert(not ask("roads"))
emit(true)`,
	});
	assert.deepEqual(emitted, [true]);
});

for (const [cap, elapsed] of [[0.5, 0.12], [3, 2]]) {
	test(`a repeat leaves a cold load for the next frame after ${elapsed} ms of ${cap} ms`, () => {
		const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
		const { emitted } = runAddon({
			stubs: ['stub_encoding.lua'],
			addons: [{ name: 'Polestar_Nav', files }],
			script: `
local P = Polestar_NavEngine
local queue, owner = {}, {}
P.after = function(f) queue[#queue+1]=f end
local cap = ${cap}
P.sliceMin, P.sliceMax, P.budget = cap, cap, cap
local now = 0
P.clock = function() return now end
local function step()
	now = now + 16
	assert(table.remove(queue,1), "missing pump")()
end
local goal = {x=-9978,y=214,z=30.456078186035,reach=10}
local answered
local function ask(x)
	answered = false
	return P.Find(0,{x=x,y=22,z=58},goal,function(line,cost)
		assert(line,tostring(cost))
		answered = true
	end,{goalSearch=owner,profile="Alliance",walkLevel=60})
end
ask(-9434)
while #queue>0 do step() end
assert(answered and owner.box)
P.ClearCaches()
local checkpoint, paused, loaded = P.Checkpoint
P.Checkpoint = function(cold)
	if cold == true and not paused then
		paused = true
		assert(P.lastSlice==cap, "unexpected clock budget")
		now = now + ${elapsed}
		checkpoint(cold)
		loaded = true
	else
		checkpoint(cold)
	end
end
local job = ask(-9435)
assert(job.repeatGoal)
while not paused do step() end
assert(not loaded and not answered, "the load spent the reserved time in the same frame")
while #queue>0 do step() end
assert(loaded and answered)
emit(true)`,
		});
		assert.deepEqual(emitted, [true]);
	});
}

test('tile eviction respects access order, search pins and the floor reader after a repeat', () => {
	const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
	const { emitted } = runAddon({
		stubs: ['stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }],
		script: `
-- Use an isolated cache with the shipped map and a limit chosen to evict one tile.
local ns = {Path={}}
assert(loadfile("addon/Polestar_Nav/Nav3D/TileStore.lua"))("Polestar_Nav",ns)
local T = ns.Nav3DTileStore
local st = assert(T.State(0))
local x,y = T.WorldToTile(st,-9434,22)
local function at(i) return T.GetLoaded(st,x+i,y) end
for _=1,2 do
	local a = assert(T.GetTile(st,x,y))
	local b = assert(T.GetTile(st,x+1,y))
	local c = assert(T.GetTile(st,x+2,y))
	local d = assert(T.GetTile(st,x+3,y))
	a.pin = 1
	T.KeepReader(st,b)
	assert(T.GetTile(st,x+2,y)==c)
	ns.Path.restTileKB = T.CacheStats()-.01
	T.Rest()
	assert(at(0)==a and at(1)==b and at(2)==c and not at(3))
	assert(not c.xNbr[0])
	local fresh = assert(T.GetTile(st,x+3,y))
	assert(fresh~=d and c.xNbr[0]==fresh)
	a.pin = 0
	T.DropReader()
	T.Rest()
	assert(not at(0) and at(1)==b and at(2)==c and at(3)==fresh)
	T.ClearCaches()
	assert(T.CacheStats()==0 and not at(1))
end
emit(true)`,
	});
	assert.deepEqual(emitted, [true]);
});
