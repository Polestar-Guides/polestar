'use strict';
// Slithering Looters: the Staff of Archmage Selwyn lies in Sesspira's Hoard, which only Lady Sesspira's Key opens. The
// quest never names the key, so the arrow stopped at the locked chest. The Codex's `bring` (from our public mechanics)
// names it, and since Lady Sesspira alone drops it, its goal leads to her, before the chest.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

const steps = (sources) => Object.values(runAddon({
	stubs: ['stub_world.lua'],
	addons: ['Polestar'],
	login: true,
	script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 55, "Dwarf", "Dwarf", "Alliance"
w.moveTo(1447, 50.0, 43.0)
local NPCS = {
	[239831] = { id = 239831, name = "Saria Fairmoon", faction = "A", spawns = { { map = 1447, x = 50.5, y = 42.6 } } },
	[239942] = { id = 239942, name = "Lady Sesspira", level = 52, spawns = { { map = 1447, x = 36.3, y = 54.7 }, { map = 1447, x = 37.5, y = 50.8 } } },
}
local CHEST = { id = 524759, name = "Sesspira's Hoard", spawns = { { map = 1447, x = 41.0, y = 50.6 } } }
local ITEMS = {
	[238345] = { id = 238345, name = "Lady Sesspira's Key", sources = { ${sources} } },
	[238347] = { id = 238347, name = "Staff of Archmage Selwyn", sources = { { type = "object", object = 524759, chance = 100 } } },
}
local QUEST = { id = 88917, title = "Slithering Looters", level = 52, minLevel = 47,
	start = { npc = { 239831 }, object = {}, item = {} }, ["end"] = { npc = { 239831 }, object = {} },
	objectives = { { type = "item", id = 238347, count = 1, text = "Staff of Archmage Selwyn" } }, pre = {}, preAny = {},
	bring = { { item = 238345, count = 1 } } }
local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return id == 88917 and QUEST or nil end
C.Npc = function(id) return NPCS[id] end
C.Object = function(id) return id == 524759 and CHEST or nil end
C.Item = function(id) return ITEMS[id] end
local out = {}
for i, g in ipairs(Polestar.Lookup.QuestStep(QUEST, { map = 1447, x = 50.0, y = 43.0 }).goals) do
	out[i] = { t = g.t, item = g.item or 0, x = g.x or 0, from = g.from or "", fromId = g.fromId or 0, bringFor = g.bringFor or 0,
		mob = g.fromNpcs and g.fromNpcs[1].npcName or "" }
end
emit(out)`,
}).emitted[0]);

test('a key only one mob drops leads to that mob before the chest it opens (#7258)', () => {
	const goals = steps('{ type = "drop", npc = 239942 }');
	const key = goals.findIndex((g) => g.item === 238345);
	const staff = goals.findIndex((g) => g.item === 238347);
	assert.ok(key > 0 && key < staff, JSON.stringify(goals));
	assert.equal(goals[key].bringFor, 88917);
	assert.equal(goals[key].fromId, 239942);
	assert.equal(goals[key].from, 'Lady Sesspira');
	assert.ok(goals[key].x > 36 && goals[key].x < 38, JSON.stringify(goals[key]));
	assert.equal(goals[key].mob, 'Lady Sesspira', 'the target button and list name a collect\'s mobs from its sources');
	assert.equal(goals[staff].x, 41);
});

test('the target button and the account macro name the mob that has the key (#7258)', () => {
	const [out] = runAddon({
		stubs: ['stub_qol.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: `
local q, B = stub.qol, Polestar.QoL.Buttons
q.step({ { t = "collect", item = 238345, itemName = "Lady Sesspira's Key", count = 1, bringFor = 88917, from = "Lady Sesspira", fromId = 239942, fromKind = "npc",
	fromNpcs = { { npc = 239942, npcName = "Lady Sesspira" } } } })
local box, macro = {}, {}
for i, n in ipairs(B.TargetNames()) do box[i] = n end
for i, n in ipairs(B.AccountTargetNames()) do macro[i] = n end
emit({ box = box, macro = macro })`,
	}).emitted;
	assert.deepEqual(out, { box: ['Lady Sesspira'], macro: ['Lady Sesspira'] });
});

test('a brought item had in several ways keeps no place', () => {
	const goals = steps('{ type = "drop", npc = 239942 }, { type = "vendor", npc = 239831 }');
	const key = goals.find((g) => g.item === 238345);
	assert.equal(key.x, 0);
	assert.equal(key.from, '');
	assert.equal(key.mob, '');
});

test('the public mechanics name Lady Sesspira\'s Key for Slithering Looters (#7258)', () => {
	const m = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'mechanics-public.json'), 'utf8'));
	const step = m.quests['88917'].steps.find((s) => s.action === 'collect');
	assert.equal(step.item.id, 238345);
	assert.ok(!step.target, 'a targetless collect is what the Codex build turns into `bring`');
});

// The checked-in guide takes the tip when the maintainer publishes the next generated routes.
test('the Winterspring guide\'s step says who has the key: a data/guide-fixes.json record (#7258)', () => {
	const { fixes } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8'));
	const fix = fixes.find((f) => f.issue === 7258);
	assert.deepEqual(fix.at, { quest: 88917, goal: 'objective', objective: 1, guide: 'forever/alliance/50-60/03-winterspring' });
	assert.match(fix.tip, /Kill Lady Sesspira .* for Lady Sesspira's Key first/);
});
