'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');

function scenario(name) {
	const files = navFiles(path.join(ADDONS, 'Polestar_Nav'));
	files.push(path.join(__dirname, 'lua/rejoin_ground.lua'));
	const { emitted } = runAddon({
		stubs: ['stub_nav.lua', 'stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }, { name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		before: 'require("rejoin_walk").setup()',
		login: true,
		script: `emit(require("rejoin_walk").run("${name}"))`,
	});
	return emitted[0];
}

test('the arrow follows a rejoined walk around the Goldshire inn and reaches an exact ground target', () => {
	const result = scenario('arrive');
	assert.equal(result.arrived, true);
	assert.equal(result.redundant, 0, 'a visible bearing does not ask for its tile again');
	assert.equal(result.searches, 2, 'one initial route and one successful rejoin');
	assert.ok(result.maxTurn < 120, 'no turn back towards the previous waypoint');
});

for (const name of ['policy', 'wet', 'floor', 'ride', 'after']) {
	test(`rejoin fallback uses a checked walk (${name})`, () => {
		const result = scenario(name);
		assert.equal(result.checked, true);
		if (name === 'policy' || name === 'after') assert.equal(result.style, 'roads');
	});
}

test('a short stray in sight of the road keeps the walk', () => {
	assert.equal(scenario('open').searches, 1);
});

test('changing targets during a sliced rejoin cancels the old answer', () => {
	assert.equal(scenario('retarget').checked, true);
});

for (const name of ['pending', 'direct']) {
	test(`the arrow withholds a blocked bearing until the turn around the inn is ready (${name})`, () => {
		const { frames } = scenario(name);
		assert.ok(frames > 0 && frames < 5, 'the local turn beats a fresh walk in this replay');
	});
}

test('walking back into view keeps a clear bearing while the local search runs', () => {
	assert.equal(scenario('clear').searches, 2);
});
