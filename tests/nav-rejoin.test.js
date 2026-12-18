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
