'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { emitPack } = require('../tools/lib/codex/pack');
const { runAddon } = require('./helpers/lua');

const how = 'Undamaged Venom Sac leaves your bags 30 minutes after you get it.';
const q = {
	id: 2934, title: 'Undamaged Venom Sac', level: 45, minLevel: 40,
	start: { npc: [], object: [], item: [] }, end: { npc: [], object: [] },
	pre: [], preAny: [], rewards: [], choices: [], objectives: [], how,
};
function pack(quest) {
	const data = { meta: { schema: 1 }, quests: { 2934: quest }, items: {}, npcs: {}, objects: {},
		instances: {}, zones: {}, factions: {}, spells: {}, frames: {} };
	return Object.values(emitPack(data, { version: '0', build: 'test' })).join('\n');
}

test('a timer retains the complete English for older readers', () => {
	assert.ok(pack({ ...q, itemTimers: [0, 9322, 30, 1] }).includes(';h' + how + ';D0,9322,30,1'));
	assert.ok(!pack(q).includes(';D0,'));
});

test('Lookup uses the cached item name, or the complete original note', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'], login: true,
		script: `
local C, lookup, L = Polestar.Codex, Polestar.Lookup, Polestar.L
C.Register("meta", { sources = {} })
local how = "${how}"
C.Register("quest", "\\n2934\\t\\tUndamaged Venom Sac", "\\n2934\\t45;40;;0;0;0;;;;;;;;;;h" .. how .. ";D0,9322,30,1", 2934, 2934)
local q = assert(C.Quest(2934))
lookup.QuestEnd = function() return { object=1, name="test", spawn={map=1,x=1,y=1} } end
local function note() return lookup.QuestStep(q, {map=1,x=1,y=1}).note end
local english = note()
L["%s leaves your bags %d minutes after you get it."] = "“%s”会在获得%d分钟后从背包中消失。"
Polestar.Names.Cached = function(kind, id) if kind == "item" and id == 9322 then return "完好无损的毒囊" end end
local translated = note()
Polestar.Names.Cached = function() return nil end
local missing = note()
q.itemTimers = nil
local legacy = note()
L[how] = "whole"
emit({ english=english, translated=translated, missing=missing, legacy=legacy, whole=note() })
`,
	}).emitted;
	assert.equal(out.english, how);
	assert.equal(out.translated, '“完好无损的毒囊”会在获得30分钟后从背包中消失。');
	assert.equal(out.missing, how);
	assert.equal(out.legacy, how);
	assert.equal(out.whole, 'whole');
});
