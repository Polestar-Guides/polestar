'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const cases = require('./fixtures/codex/missing-quest-recipients.json');
const corrections = require('../forever-db/corrections/quests.json');

test('finished quests guide retains the recipient of each documented Forever quest', () => {
	const codex = structuredClone(require('./fixtures/codex/free-mode.json'));
	const maps = new Map();
	const ids = Object.keys(cases);
	for (const [q, row] of Object.entries(cases)) {
		const { id, recipient: name, faction, spawn } = row;
		const frame = { c: 0, left: 1000, right: -1000, top: 1000, bottom: -1000 };
		maps.set(spawn.map, frame);
		codex.frames[spawn.map] = frame;
		codex.zones[spawn.map] = { id: spawn.map, name: String(spawn.map) };
		if (row.type === 'npc') {
			codex.npcs[id] = { id, name, faction: faction === '-' ? undefined : faction, spawns: [spawn], roles: [] };
		} else {
			codex.objects[id] = { id, name, spawns: [spawn] };
		}
		codex.quests[q] = { id: +q, title: row.name, level: 60, end: corrections[q]?.set?.end };
	}
	const pack = writeCodexPack(codex);
	try {
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: pack.stubLua + '\nlocal w = stub.world\n' +
				[...maps].map(([m]) => 'w.addMap(' + m + ', { name = "' + m + '", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })').join('\n') +
				'\nw.level = 60\nw.moveTo(1453, 60, 40)',
			addons: ['Polestar'],
			login: true,
			script: [
				'local P, w = Polestar, stub.world',
				'assert(P.Codex.Load())',
				'local function check(q, faction)',
				'	w.faction = faction',
				'	w.accept(q, { 1 })',
				'	assert(#P.Handins.Ready(q) == 0)',
				'	w.finish(q)',
				'	assert(#P.Handins.Ready(q) == 1)',
				'	local def = assert(P.Handins.BuildGuide(q))',
				'	local g = def.steps[1].goals[1]',
				'	emit({ g.t, g.quest, g.npc or g.object or false, g.map or false })',
				'	w.turnIn(q)',
				'	assert(#P.Handins.Ready(q) == 0)',
				'end',
				...ids.map(q => 'check(' + q + ', "' + (cases[q].faction === 'A' ? 'Alliance' : 'Horde') + '")'),
				'w.faction = "Alliance"',
				'assert(not P.RoutePlan.Ender(98919))',
				'w.faction = "Horde"',
				'assert(not P.RoutePlan.Ender(92094))',
				'w.faction = "Alliance"',
				'w.accept(99206, { 1 })',
				'w.finish(99206)',
				'local key, reason = P.Handins.Start(99206)',
				'assert(key, tostring(reason))',
				'local goal = P.Engine.GetGuide().steps[1].goals[1]',
				'emit({ goal.t, goal.npc or false, goal.map or false })',
			].join('\n'),
		});
		assert.deepEqual(emitted, [
			...ids.map(q => ['turnin', +q, cases[q].id, cases[q].spawn.map]),
			['turnin', 384, 1429],
		]);
	} finally { pack.cleanup(); }
});
