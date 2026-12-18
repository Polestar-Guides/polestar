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
