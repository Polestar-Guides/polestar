'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

test('Manual Lookup finds Thera without a quest and still targets ordinary enemies', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	codex.frames[1452] = { c: 1, left: -316.667, right: -7416.667, top: 8533.333, bottom: 3800 };
	codex.zones[1452] = { id: 1452, name: 'Winterspring' };
	codex.npcs[268606] = {
		id: 268606, name: 'Thera Duskwhisper', level: 63, elite: true, roles: [],
		spawns: [{ map: 1452, x: 52.9, y: 40.4, f: 'e' }],
	};
	Object.assign(codex.npcs[268606], require('../forever-db/corrections/npcs.json')[268606]?.set);
	codex.npcs[90001] = { ...codex.npcs[268606], id: 90001, name: 'Enemy', faction: null };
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
for _, id in ipairs({ 268606, 90001 }) do
	assert(P.Lookup.Guide("npc", id))
	local goals = P.Engine.GetGuide().steps[1].goals
	emit({ goals[1].t, goals[1].map, goals[2] and goals[2].t or false })
end
emit(#P.Errors())`,
		});
		assert.deepEqual(emitted, [['goto', 1452, false], ['goto', 1452, 'kill'], 0]);
	} finally { pack.cleanup(); }
});
