'use strict';
// `learn <spell> npc <id>,<id>…`: the trainers who teach a recipe, when that is fewer than its rank's (the trainer
// a player started with teaches only the first recipes of a profession). They become the goal's smart-target
// `candidates`, so the arrow takes the nearest of the character's faction. The Rust twin: forge-guide's
// tests/guide/dsl_learn_trainers.rs.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, compile, plain } = require('./helpers/dsl');

const goalOf = (r) => plain(r.guides[0].steps)[0].goals[0];
const BOTH = ['guide t/both', 'title Both', 'levels 1-10', 'zone Elwynn Forest', ''];

test('a learn names several trainers: each is a candidate of its own faction, and none is pinned', () => {
	const r = compile(guideText([...BOTH, 'step Learn Heavy Linen Bandage', '  learn 3276 npc 5150,3373']));
	assert.deepEqual(r.errors, [], r.text);
	const g = goalOf(r);
	assert.equal(g.npc, undefined);
	assert.deepEqual(g.candidates.map((c) => [c.npc, c.faction]).sort(), [[3373, 'H'], [5150, 'A']]);
});

test('one npc still pins the learn to that trainer', () => {
	const r = compile(guideText([...BOTH, 'step Learn Heavy Linen Bandage', '  learn 3276 npc 5150']));
	assert.deepEqual(r.errors, [], r.text);
	assert.equal(goalOf(r).npc, 5150);
	assert.equal(goalOf(r).candidates, undefined);
});

test('the sole trainer for both factions can be named inside an instance without a waypoint', () => {
	const { Data } = require('../tools/lib/dsl/data');
	const base = require('./helpers/dsl').fixtureData();
	const annora = { id: 11073, name: 'Annora', faction: 'AH', instances: [70], spawns: {} };
	const enchanting = {
		id: 333, name: 'Enchanting',
		ranks: [{ max: 75 }, { max: 150 }, { max: 225 }, { name: 'Artisan', max: 300, trainers: { Alliance: [11073], Horde: [11073] } }],
		recipes: [{ spell: 13905, name: 'Enchant Shield - Greater Spirit', source: 'trainer', learnedAt: 230 }],
	};
	const data = new Data({ ...base, 'map-frames': base.mapFrames, npcs: { ...base.npcs, 11073: annora }, professions: { 333: enchanting } }, { dir: base.dir });
	const run = (pin) => compile(guideText([...BOTH, 'step S', '  train Enchanting Artisan' + pin, '  learn 13905' + pin]), data);
	const r = run('');
	assert.deepEqual(r.errors, [], r.text);
	const goals = plain(r.guides[0].steps)[0].goals;
	assert.deepEqual(goals, plain(run(' npc 11073').guides[0].steps)[0].goals);
	for (const g of goals) {
		assert.equal(g.npcName, 'Annora');
		assert.equal(g.map, undefined);
	}
	annora.instances = [];
	assert.equal(run('').errors.length, 2);
});
