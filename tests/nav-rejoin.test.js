'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');

test('the arrow follows a rejoined walk around the Goldshire inn and reaches an exact ground target', () => {
	const files = navFiles(path.join(ADDONS, 'Polestar_Nav'));
	// The player walks on the published terrain near the pin. The routing
	// grid rounds its height; the exact-point arrival check uses client XYZ.
	files.push(path.join(__dirname, 'lua/rejoin_ground.lua'));
	const { emitted } = runAddon({
		stubs: ['stub_nav.lua', 'stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }, { name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		before: 'require("rejoin_walk").setup("arrive")',
		login: true,
		script: 'emit(require("rejoin_walk").run("arrive"))',
	});
	assert.equal(emitted[0].arrived, true);
	assert.equal(emitted[0].searches, 2, 'one initial route and one successful rejoin');
	assert.ok(emitted[0].maxTurn < 120, 'no turn back towards the previous waypoint');
});

function scene(name) {
	const files = navFiles(path.join(ADDONS, 'Polestar_Nav'));
	files.push(path.join(__dirname, 'lua/rejoin_ground.lua'));
	return runAddon({
		stubs: ['stub_nav.lua', 'stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }, { name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		before: `require("rejoin_walk").setup("${name}")`,
		login: true,
		script: `emit(require("rejoin_walk").run("${name}") or true)`,
	}).emitted[0];
}

test('a rejoined walk keeps the turns of a passage and its progress', () => scene('passage'));

test('a player in a surveyed doorway leaves by its own walk', () => scene('door'));

test('a player walking a yard beside a rejoined walk is not sent back to the points they passed', () => {
	const { samples, back } = scene('beside');
	assert.ok(samples > 500, `${samples} samples`);
	// A wall beside the road starts a new search, whose first turn may lead back around it.
	assert.ok(back <= samples / 100, `${back} of ${samples} samples point back`);
});

test('a mounted player who turns late does not circle a point of the rejoined walk', () => {
	assert.equal(scene('late').arrived, true);
});

test('a point counts as passed only on the same floor, in sight, over open ground and before a travel stop', () => scene('passed'));
