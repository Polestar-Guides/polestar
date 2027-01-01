'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

const UI = path.join(__dirname, '..', 'addon', 'Polestar', 'Media', 'UI');

function icons(known) {
	return runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local known = { ${known.map((l) => `[${l}] = true`).join(', ')} }
Polestar.Compat.GetSkillRank = function(line) return known[line] and 1 or nil end
Polestar.Nav.nearby.Weapons = function() return { { line = 43, label = "Swords" } } end
local out = {}
for _, e in ipairs(Polestar.Nav.nearby.MenuItems()) do
	if e.icon then out[e.key .. (e.line and ":" .. e.line or "")] = e.icon end
end
emit(out)`,
	}).emitted[0];
}

test('Nearby services: each profession trainer, the riding trainer and the weapon master have their own icon, each shipped', () => {
	const out = icons([185, 129, 356, 182]);
	assert.equal(out['trainer:185'], 'prof-cooking');
	assert.equal(out['trainer:129'], 'prof-first-aid');
	assert.equal(out['trainer:356'], 'prof-fishing');
	assert.equal(out['trainer:182'], 'prof-herbalism');
	assert.equal(out.riding, 'icon-mount');
	assert.equal(out.weapon, 'icon-weapon');
	assert.equal(out.class, 'icon-train');
	for (const n of Object.values(out)) assert.ok(fs.existsSync(path.join(UI, `${n}.tga`)), `${n}.tga shipped`);
});

test('Nearby services: with no profession known, the one trainer row keeps the skill bars', () => {
	assert.equal(icons([]).trainer, 'icon-skill');
});
