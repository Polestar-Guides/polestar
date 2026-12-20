'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const quests = require('../forever-db/corrections/quests.json');
const objects = require('../forever-db/corrections/objects.json');

test('finished Artisan writs guide to an existing NPC or the Scorched Dwarf object', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	for (const [map, name] of [[1447, 'Azshara'], [1428, 'Burning Steppes']]) {
		codex.frames[map] = { c: 1, left: 1000, right: -1000, top: 1000, bottom: -1000 };
		codex.zones[map] = { id: map, name };
	}
	codex.npcs[11705] = {
		id: 11705, name: 'Rayan Dawnrisen', faction: 'AH', roles: [],
		spawns: [{ map: 1447, x: 30, y: 40.2, z: 304.9, f: 'e' }],
	};
	const dwarf = objects[619030];
	if (dwarf) {
		const { f, pts } = dwarf.addSpawns[1428];
		codex.objects[619030] = {
			id: 619030, name: dwarf.set.name,
			spawns: pts.map(([x, y]) => ({ map: 1428, x, y, f })),
		};
	}
	for (const [id, title] of [[94325, 'Radiant Circlet'], [94345, 'Volcanic Breastplate']]) {
		codex.quests[id] = { id, title, level: 60, ...quests[id]?.set };
	}
	const pack = writeCodexPack(codex);
	try {
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}
local w = stub.world
w.addMap(1447, { name = "Azshara", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1428, { name = "Burning Steppes", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.level, w.faction, w.race, w.raceName = 60, "Horde", "Tauren", "Tauren"
w.moveTo(1447, 29, 41)`,
			addons: ['Polestar'],
			login: true,
			script: `
local P, w = Polestar, stub.world
local function start(q)
	local id, reason = P.Handins.Start(q)
	if not id then emit(reason); return end
	local g = P.Engine.GetGuide().steps[1].goals[1]
	emit({ g.t, g.quest, g.npc or g.object or false, g.map or false, g.x or false, g.y or false })
end
start()
w.accept(94325, {1}, "Radiant Circlet")
start()
w.finish(94325)
start()
w.turnIn(94325)
w.accept(94345, {1}, "Volcanic Breastplate")
w.finish(94345)
start(94345)
emit(#P.Errors())`,
		});
		assert.deepEqual(emitted, [
			'nothing', 'nothing',
			['turnin', 94325, 11705, 1447, 30, 40.2],
			['turnin', 94345, 619030, 1428, 84.4, 26.8],
			0,
		]);
	} finally { pack.cleanup(); }
});
