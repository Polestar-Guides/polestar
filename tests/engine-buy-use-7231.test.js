'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('buy goals feeding a step-local use goal go na when that quest is grey-skipped (#7231)', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		before: `
local w = stub.world
w.level = 18
w.race, w.raceName, w.faction = "Tauren", "Tauren", "Horde"
w.class, w.className = "HUNTER", "Hunter"
PolestarDB = { schema = 1, settings = { behavior = { skipGrey = true, autoSelectGuide = false } } }
PolestarCharDB = nil
`,
		script: `
local P = Polestar
local E = P.Engine
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })

assert(P.RegisterGuide({
	id = "test/bluff",
	pack = "test",
	title = "Traditions of the Bluff",
	faction = "Horde",
	category = "Leveling",
	minLevel = 1, maxLevel = 15,
	steps = {
		{
			title = "Traditions of the Bluff",
			goals = {
				{ t = "accept", quest = 97485, qlvl = 10, title = "Traditions of the Bluff", npc = 269068, npcName = "Eylah Sunhorn", map = 1456, x = 44, y = 40 },
				{ t = "buy", item = 278079, itemName = "Bundle of Herbs", count = 1, npc = 3014, npcName = "Nida Winterhoof", map = 1456, x = 49, y = 40 },
				{ t = "buy", item = 278080, itemName = "Bundle of Dried Cedar Twigs", count = 1, npc = 3012, npcName = "Nata Dawnstrider", map = 1456, x = 45, y = 39 },
				{ t = "buy", item = 278081, itemName = "Sinew Thread", count = 1, npc = 3005, npcName = "Mahu", map = 1456, x = 44, y = 45 },
				{ t = "buy", item = 278083, itemName = "Ceremonial Flint and Tinder", count = 1, npc = 3027, npcName = "Naal Mistrunner", map = 1456, x = 51, y = 52 },
				{ t = "use", quest = 97485, oi = 1, item = 278079, itemName = "Bundle of Herbs", title = "Traditions of the Bluff" },
				{ t = "buy", item = 159, itemName = "Refreshing Spring Water", count = 1, npc = 3014, npcName = "Nida Winterhoof", map = 1456, x = 49, y = 40 },
			},
		},
	},
}))

stub.login()
E.OpenTab("test/bluff", true)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)

local function statuses()
	local v = E.GetStepView(1)
	local s = {}
	for i, g in ipairs(v.goals) do s[i] = g.status end
	return table.concat(s, ",")
end

local on = statuses()
Polestar.Set("behavior.skipGrey", false)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local off = statuses()

emit({ on = on, off = off })
`,
	}).emitted;

	assert.equal(out.on, 'na,na,na,na,na,na,active', 'all four incense buys go na with grey-skipped 97485 while unrelated buy stays active');
	assert.equal(out.off, 'active,active,active,active,active,active,active', 'with Skip grey quests off all buys are active again');
});
