'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const corrections = require('../forever-db/corrections/npcs.json');

const questNpcs = {
	773: 'Krazek',
	10305: 'Umi Rumplesnicker',
	10468: 'Felnok Steelspring',
	11191: 'Lilith the Lithe',
	11192: 'Kilram',
	11193: 'Seril Scourgebane',
	11754: 'Meggi Peppinrocker',
	11755: 'Harlo Wigglesworth',
};

for (const faction of ['Alliance', 'Horde']) {
	test('Lookup finds the Everlook quest givers and Krazek for ' + faction, () => {
		const codex = structuredClone(require('./fixtures/codex/lookup.json'));
		for (const [id, name] of Object.entries(questNpcs)) {
			codex.npcs[id] = {
				id: +id, name, level: 55, roles: [],
				spawns: [{ map: 9001, x: 52, y: 50, f: 'e' }],
				...corrections[id]?.set,
			};
		}
		codex.npcs[5099] = { id: 5099, name: 'Test enemy', roles: [], spawns: [{ map: 9001, x: 52, y: 50, f: 'e' }] };
		const pack = writeCodexPack(codex);
		try {
			const { emitted } = runAddon({
				stubs: ['stub_world.lua'],
				addons: ['Polestar'],
				login: true,
				before: pack.stubLua + '\n' + [
					'local w = stub.world',
					'w.level, w.faction = 60, "' + faction + '"',
					'w.addMap(9001, { name = "Test zone", c = 0, left = 1000, right = 0, top = 1000, bottom = 0 })',
					'w.moveTo(9001, 50, 50)',
				].join('\n'),
				script: [
					'local P = Polestar',
					'assert(P.Codex.Load())',
					'for _, id in ipairs({' + Object.keys(questNpcs).join(', ') + '}) do',
					'	local g = assert(P.Lookup.BuildGuide("npc", id)).steps[1].goals',
					'	emit({ id, g[1].t, g[2] and g[2].t or false })',
					'end',
					'assert(P.Lookup.Guide("npc", 773))',
					'local goals = P.Engine.GetGuide().steps[1].goals',
					'emit({ goals[1].t, goals[2] and goals[2].t or false })',
					'local enemy = assert(P.Lookup.BuildGuide("npc", 5099)).steps[1].goals',
					'emit(enemy[2].t)',
				].join('\n'),
			});
			assert.deepEqual(emitted, [
				...Object.keys(questNpcs).map(id => [+id, 'goto', false]),
				['goto', false],
				'kill',
			]);
		} finally { pack.cleanup(); }
	});
}
