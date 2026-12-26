'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('optional formula purchases keep their own Skip, Undo and vendor target beside required materials', () => {
	const { emitted } = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
local w, E, GF = stub.world, Polestar.Engine, Polestar.UI.GuideFrame
w.addMap(1455, { name = "Ironforge", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1455, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
assert(Polestar.RegisterGuide({ id = "test/vendor", pack = "test", title = "Recipes", minLevel = 1, maxLevel = 60,
	category = "Professions", steps = { { title = "Supplies", goals = {
		{ t = "buy", item = 20752, itemName = "Formula: Minor Mana Oil", optional = true,
			npc = 5158, npcName = "Tilli Thistlefuzz", map = 1455, x = 60.79, y = 44.29 },
		{ t = "learn", spell = 25125, spellName = "Minor Mana Oil", item = 20752, skillLine = 333 },
		{ t = "buy", item = 20753, itemName = "Formula: Lesser Wizard Oil", only = { factions = { "Horde" } } },
		{ t = "buy", item = 2320, itemName = "Coarse Thread", count = 3 },
	} }, { title = "Extra supplies", goals = {
		{ t = "buy", item = 2320, itemName = "Coarse Thread", count = 12, optional = true },
	} } } }))
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
GetContainerNumFreeSlots = function() return 0, 0 end
E.SetGuide("test/vendor"); stub.advance(1)
local get, shop = GF.RegionModel("get"), GF.RegionModel("shopping")
emit({ covers = get.covers, items = #get.items, slots = get.bagShort and get.bagShort.need,
	rows = #shop.rows, item = shop.rows[1].item, need = shop.rows[1].need })
local function purchase()
	for _, row in ipairs(GF.RegionFrame("get").List) do
		if row:IsShown() and row.psGoal and row.psGoal.t == "buy" then
			emit({ row.psGoal.index, row.psGoal.status, row.Skip:IsShown() and row.Skip.Label:GetText() })
			return row
		end
	end
	error("Missing optional purchase row")
end
local row = purchase()
emit({ row.Text:GetText():match("optional"), row.Sub:IsShown() and row.Sub:GetText():match("Tilli Thistlefuzz") })
row:Click(); stub.advance(0.5)
emit(E.GetWaypoint().goalIndex)
row.Skip:Click(); stub.advance(0.5)
purchase().Skip:Click(); stub.advance(0.5)
purchase()
Polestar.Set("ui.compact", true)
E.Goto(2); stub.advance(0.5)
get = GF.RegionModel("get")
emit({ items = #get.items, warning = get.bagShort or false, rows = #GF.RegionFrame("get").List })
purchase()` });
	assert.deepEqual(emitted, [
		{ covers: [1, 4], items: 1, slots: 1, rows: 1, item: 2320, need: 3 },
		[1, 'active', 'Skip'], ['optional', 'Tilli Thistlefuzz'], 1,
		[1, 'skipped', 'Undo'],
		[1, 'active', 'Skip'],
		{ items: 0, warning: false, rows: 1 },
		[1, 'active', 'Skip'],
	]);
});
