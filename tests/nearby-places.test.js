'use strict';

// The places page of Nearby services: the side's cities and the neutral
// towns, a battleground's battlemaster, and the entry in the menus.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(faction, script) {
	const [result] = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		before: `stub.maps.useWorld(); stub.maps.place(0, 0); stub.world.faction = "${faction}"
stub.world.addMap(1454, { name = "Orgrimmar", c = 1, top = 1000, bottom = -1000, left = 1000, right = -1000 })
stub.world.addMap(1434, { name = "Stranglethorn Vale", c = 0, top = 1000, bottom = -1000, left = 1000, right = -1000 })`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Lookup/Codex.lua'] }],
		script: `
local C, Near = Polestar.Codex, Polestar.Nav.nearby
C.Register("meta", { sources = {} })
C.Register("npc", "\\n" .. [[
7\t\tVendor
101\t\tOrc Innkeeper
102\t\tBay Innkeeper
103\t\tFar Innkeeper
201\t\tWarsong Horde Master
202\t\tValley Horde Master
203\t\tHorde Emissary]], "\\n" .. [[
7\t20;20;H;;;vendor;;9000,l,700,500
101\t60;60;H;;;innkeeper;;1454,l,500,500
102\t60;60;AH;;;innkeeper;;1434,l,280,770
103\t60;60;AH;;;innkeeper;;1434,l,500,500
201\t60;60;H;;;battlemaster;;9000,l,550,500;tWarsong Gulch Battlemaster
202\t60;60;H;;;battlemaster;;9000,l,700,500;tAlterac Valley Battlemaster
203\t60;60;H;;;battlemaster;;9000,l,505,500]], 7, 203)
C.Register("role", "\\n" .. [[
vendor\t\t7
innkeeper\t\t101,102,103
battlemaster\t\t201,202,203]])
${script}`,
	}).emitted;
	return result;
}

test('the places page lists the side\'s cities, the towns and the battlegrounds', () => {
	const r = run('Horde', `
local P = Near.Places()
local cities = {}
for _, c in ipairs(P.cities) do cities[#cities + 1] = c.key end
local menu
for _, e in ipairs(Near.MenuItems()) do if e.key == "places" then menu = e end end
local lists = {}
for _, page in ipairs(Near.PlaceLists(menu)) do lists[#lists + 1] = page[1] .. ":" .. #page[2] end
emit({ cities = cities, bgs = P.battlegrounds, menu = menu and true, lists = lists,
	title = Near.Battleground("Arathi Basin Battlemaster"), other = Near.Battleground("Innkeeper") })`);
	assert.deepEqual(r.cities, ['orgrimmar', 'thunder-bluff', 'undercity', 'booty-bay', 'gadgetzan', 'ratchet', 'everlook']);
	assert.deepEqual(r.bgs, ['Alterac Valley', 'Warsong Gulch'], 'battlegrounds by their battlemasters\' titles; the emissary has none');
	assert.equal(r.menu, true, 'Nearby services has a places entry');
	assert.deepEqual(r.lists, ['Cities:7', 'Battlegrounds:3', 'Dungeon entrances:0', 'Raid entrances:0']);
	assert.equal(r.title, 'Arathi Basin');
	assert.equal(r.other, undefined);
});

test('a city goes to its innkeeper, a town to the inn by its spot', () => {
	const r = run('Horde', `
Near.Go("city", "orgrimmar")
local org = Polestar.Nav.GetTarget()
Near.Go("city", "booty-bay")
local bay = Polestar.Nav.GetTarget()
local missing = Near.Find("city", "nowhere")
emit({ org = org and org.label, orgX = org and org.x, bay = bay and bay.x, bayY = bay and bay.y, missing = missing and true or false })`);
	assert.equal(r.org, 'Orgrimmar');
	assert.equal(r.orgX, 50);
	assert.equal(r.bay, 28, 'the inn nearest the town\'s spot, not the other one on the map');
	assert.equal(r.bayY, 77);
	assert.equal(r.missing, false);
});

test('a battleground goes to its own battlemaster; the plain kind still finds any', () => {
	const r = run('Horde', `
local wsg = Near.Find("battlemaster", "Warsong Gulch")
local av = Near.Find("battlemaster", "Alterac Valley")
local any = Near.Find("battlemaster")
emit({ wsg = wsg and wsg.id, av = av and av.id, any = any and any.id })`);
	assert.equal(r.wsg, 201);
	assert.equal(r.av, 202);
	assert.equal(r.any, 203, 'nearest of the role, with or without a title');
});

test('an Alliance character gets its own capitals', () => {
	const r = run('Alliance', `
local cities = {}
for _, c in ipairs(Near.Cities()) do cities[#cities + 1] = c.key end
emit(cities)`);
	assert.deepEqual(r, ['stormwind', 'ironforge', 'darnassus', 'booty-bay', 'gadgetzan', 'ratchet', 'everlook']);
});
