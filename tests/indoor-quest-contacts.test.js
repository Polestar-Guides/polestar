'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const npcFixes = require('../forever-db/corrections/npcs.json');
const questFixes = require('../forever-db/corrections/quests.json');

test('indoor hand-ins use existing dungeon entrances, never dummy spawn coordinates', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	const instances = { 109: 'sunken-temple', 229: 'blackrock-spire', 230: 'blackrock-depths', 2974: 'blackmaw-hold' };
	const cases = [[8619, 15549, 230], [8644, 15560, 229], [8713, 15593, 109], [8995, 16073, 229], [92067, 249717, 2974]];
	for (const [q, id] of cases) {
		const map = npcFixes[id]?.set.instances?.[0];
		codex.npcs[id] = { id, name: 'Contact ' + id, spawns: [], instance: instances[map] };
		codex.quests[q] = { id: q, title: 'Quest ' + q, end: q === 92067 ? questFixes[q]?.set.end : { npc: [id] } };
	}
	const pack = writeCodexPack(codex);
	try {
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}
stub.world.addMap(9001, { name = "Test", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
stub.world.moveTo(9001, 10, 10)`,
			addons: ['Polestar'],
			login: true,
			script: `
local P, w = Polestar, stub.world
assert(P.Codex.Load())
P.Dungeons.Get = function(key) return { name = key, entrance = { map = 9001, x = 25, y = 30 } } end
for _, q in ipairs({ 8619, 8644, 8713, 8995, 92067 }) do
	w.accept(q, {})
	local def = P.Handins.BuildGuide(q)
	local g = def.steps[1].goals[1]
	emit({ g.t, g.npc or false, g.x or false, g.npc and P.Codex.Npc(g.npc).instance or false })
end
assert(P.Handins.Start())
emit(P.Engine.GetGuide().steps[1].goals[1].t)
emit(#P.Errors())`,
		});
		assert.deepEqual(emitted, [...cases.map(([, id, map]) => ['turnin', id, 25, instances[map]]), 'note', 0]);
	} finally { pack.cleanup(); }
});
