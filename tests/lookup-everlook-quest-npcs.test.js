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
	16226: "Guard Didier",
	16281: "Keeper of the Rolls",
	10431: "Gregor Greystone",
	11034: "Lord Maxwell Tyrosus",
	11035: "Betina Bigglezink",
	11036: "Leonid Barthalomew the Revered",
	11039: "Duke Nicholas Zverenhoff",
	11063: "Carlin Redpath",
	11629: "Jessica Redpath",
	11863: "Azore Aldamort",
	16284: "Argent Medic",
	11795: "Mylentha Riverbend",
	11802: "Dendrite Starblaze",
	11805: "Jarund Stoutstrider",
	11939: "Umber",
	13220: "Layo Starstrike",
	15181: "Commander Mar'alith",
	15182: "Vish Kozus",
	15183: "Geologist Larksbane",
	15191: "Windcaller Proudhorn",
	15270: "Huum Wildmane",
	15282: "Aurel Goldleaf",
	15540: "Windcaller Kaldon",
};

for (const faction of ['Alliance', 'Horde']) {
	test('Lookup finds shared quest contacts for ' + faction, () => {
		const codex = structuredClone(require('./fixtures/codex/lookup.json'));
		for (const [id, name] of Object.entries(questNpcs)) {
			codex.npcs[id] = {
				id: +id, name, level: 55, roles: [],
				spawns: [{ map: 9001, x: 52, y: 50, f: 'e' }],
				...corrections[id]?.set,
			};
		}
		for (const [id, name] of [[5676, 'Summoned Voidwalker'], [266849, 'Ridgeshade Lurker']]) {
			codex.npcs[id] = {
				id, name, roles: [], spawns: [{ map: 9001, x: 52, y: 50, f: 'e' }],
				...corrections[id]?.set,
			};
		}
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
					'for _, id in ipairs({ 5676, 266849 }) do',
					'	local enemy = assert(P.Lookup.BuildGuide("npc", id)).steps[1].goals',
					'	emit({ id, enemy[2] and enemy[2].t or false })',
					'end',
				].join('\n'),
			});
			assert.deepEqual(emitted, [
				...Object.keys(questNpcs).map(id => [+id, 'goto', false]),
				['goto', false],
				[5676, 'kill'],
				[266849, 'kill'],
			]);
		} finally { pack.cleanup(); }
	});
}
