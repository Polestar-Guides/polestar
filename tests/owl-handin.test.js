'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

test('Ready Unsullied Owl Statuette goes to Thera only while in the log and complete', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	codex.frames[1452] = { c: 1, left: -316.667, right: -7416.667, top: 8533.333, bottom: 3800 };
	codex.zones[1452] = { id: 1452, name: 'Winterspring' };
	codex.npcs[268606] = {
		id: 268606, name: 'Thera Duskwhisper', level: 63, elite: true, roles: [],
		spawns: [{ map: 1452, x: 52.9, y: 40.4, f: 'e' }],
	};
	const fix = require('../forever-db/corrections/quests.json')[97267];
	if (fix) codex.quests[97267] = { id: 97267, ...fix.set };
	const pack = writeCodexPack(codex);
	try {
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}
local w = stub.world
w.addMap(1452, { name = "Winterspring", c = 1, left = -316.667, right = -7416.667, top = 8533.333, bottom = 3800 })
w.level, w.faction, w.race, w.raceName = 60, "Horde", "Tauren", "Tauren"
w.moveTo(1452, 60, 40)`,
			addons: ['Polestar'],
			login: true,
			script: `
local P, w = Polestar, stub.world
assert(P.Codex.Load())
local function start(q)
	local id, reason = P.Handins.Start(q)
	if not id then emit(reason); return end
	local g = P.Engine.GetGuide().steps[1].goals[1]
	emit({ g.t, g.quest, g.npc or false, g.map or false, g.x or false, g.y or false })
end
start()
w.accept(97267, { 1 }, "Unsullied Owl Statuette")
start()
w.finish(97267)
start()
start(97267)
w.turnIn(97267)
start()
emit(#P.Errors())`,
		});
		assert.deepEqual(emitted, [
			'nothing', 'nothing',
			['turnin', 97267, 268606, 1452, 52.9, 40.4],
			['turnin', 97267, 268606, 1452, 52.9, 40.4],
			'nothing', 0,
		]);
	} finally { pack.cleanup(); }
});
