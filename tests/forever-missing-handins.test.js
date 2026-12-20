'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const fixes = require('../forever-db/corrections/quests.json');

for (const side of ['Alliance', 'Horde']) {
	test('completed Forever quests have a recipient on ' + side, () => {
		const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
		const recipients = {
			96265: 268606, 96266: 268606, 97235: 266861, 96351: 264797, 96601: 265796,
			96915: 267525, 96916: 267525, 96917: 267525, 96918: 267525,
			...(side === 'Alliance' ? { 100360: 256390 } : { 100361: 256386 }),
		};
		for (const [q, id] of Object.entries(recipients)) {
			if (fixes[q]) codex.quests[q] = { id: Number(q), ...fixes[q].set };
			codex.npcs[id] = { id, name: 'Recipient ' + id, spawns: [{ map: 9001, x: 25, y: 30, f: 'e' }] };
		}
		const pack = writeCodexPack(codex);
		try {
			const { emitted } = runAddon({
				stubs: ['stub_world.lua'],
				before: `${pack.stubLua}
local w = stub.world
w.addMap(9001, { name = "Test", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.level, w.faction = 60, "${side}"
w.moveTo(9001, 10, 10)`,
				addons: ['Polestar'],
				login: true,
				script: `
local P, w = Polestar, stub.world
assert(P.Codex.Load())
local ids = { ${Object.keys(recipients).join(', ')} }
for _, q in ipairs(ids) do w.accept(q, { 1 }) end
emit(#P.Handins.Ready())
for _, q in ipairs(ids) do w.finish(q) end
assert(P.Handins.Start())
local found = {}
for _, step in ipairs(P.Engine.GetGuide().steps) do
	for _, g in ipairs(step.goals) do
		if g.t == "turnin" and g.map == 9001 then found[g.quest] = g.npc end
	end
end
for _, q in ipairs(ids) do emit(found[q] or false) end
emit(#P.Errors())`,
			});
			assert.deepEqual(emitted, [0, ...Object.values(recipients), 0]);
		} finally { pack.cleanup(); }
	});
}
