'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

test('finished quests keep indoor objects, wing doors and journal-only turn-ins', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	const pack = writeCodexPack(codex);
	try {
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}
local w = stub.world
w.addMap(9001, { name = "Test", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.moveTo(9001, 10, 10)`,
			addons: ['Polestar'],
			login: true,
			script: `
local P, w = Polestar, stub.world
local C, D, H = P.Codex, P.Dungeons, P.Handins
assert(C.Load())
local quest, npc, object = C.Quest, C.Npc, C.Object
C.Quest = function(q)
	if q == 1193 then return { id = q, ["end"] = { object = { 179485 } } } end
	if q == 7461 then return { id = q, ["end"] = { npc = { 14358 } } } end
	if q == 95309 or q == 42 then return { id = q, ["end"] = {} } end
	return quest(q)
end
C.Object = function(id)
	if id == 179485 then return { id = id, name = "Broken Trap", instance = "dire-maul", wing = "north", spawns = {} } end
	return object(id)
end
C.Npc = function(id)
	if id == 14358 then return { id = id, name = "Ancient", instance = "dire-maul", wing = "west", spawns = {} } end
	return npc(id)
end
D.Get = function(key) return { name = key, entrance = { map = 9001, x = 20, y = 50, z = 10 } } end
D.EntranceFor = function(key, wing, open)
	if key == "dire-maul" and open then return { map = 9001, x = wing == "north" and 30 or 40, y = 50, z = 15 } end
end
D.QuestMark = function(q) return { key = "alcaz-prison", quest = q == 42 and 95309 or nil } end
D.Quest = function() return { finish = { inside = true } } end
local function start(id)
	assert(H.Start(id))
	local g = P.Engine.GetGuide().steps[1].goals[1]
	emit({ g.t, g.quest or false, g.object or g.npc or false, g.x or false, g.z or false })
end
w.accept(1193, { 1 })
emit(#H.Ready())
w.finish(1193)
start()
start(1193)
P.Compat.IsInInstance = function() return true end
P.Compat.GetInstanceMapID = function() return 900 end
D.ForMap = function() return "dire-maul" end
start()
local at = P.RoutePlan.Ender(7461)
emit({ at.npc, at.x })
w.accept(95309, {})
start(95309)
emit(P.RoutePlan.Ender(42) == nil)
emit(#P.Errors())`,
		});
		assert.deepEqual(emitted, [
			0, ['note', false, false, false, false],
			['turnin', 1193, 179485, 30, 15], ['turnin', 1193, 179485, 30, 15],
			[14358, 40], ['turnin', 95309, false, 20, 10], true, 0,
		]);
	} finally { pack.cleanup(); }
});
