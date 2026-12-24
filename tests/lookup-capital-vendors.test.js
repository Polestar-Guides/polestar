'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Lookup avoids enemy-only capital spawns for vendors marked as shared', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, w = Polestar, stub.world
local L, C = P.Lookup, P.Codex
P.Set("lookup.enabled", true)
w.faction, w.level = "Horde", 60
for _, map in ipairs({ 1453, 1454, 1446 }) do
	w.addMap(map, { name = tostring(map), c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
end
w.moveTo(1453, 75.89, 66.91)
local function point(map) return { map = map, x = 75.89, y = 66.91 } end
local shops = {
	[12777] = { id = 12777, name = "Captain Dirgehammer", faction = "AH", spawns = { point(1453) } },
	[12792] = { id = 12792, name = "Lady Palanseer", faction = "AH", spawns = { point(1454) } },
	[7] = { id = 7, name = "Travelling Test Merchant", faction = "AH", spawns = { point(1453), point(1446) } },
}
local item = { id = 16369, kind = "item", name = "Knight-Lieutenant's Silk Boots" }
C.Load, C.IsLoaded = function() return true end, function() return true end
C.Item = function(id) if id == item.id then return item end end
C.Npc = function(id) return shops[id] end
P.DirectTravelCost = function(_, to) return to.map == 1453 and 0 or 300 end
P.TravelCost = P.DirectTravelCost
local function setup(...)
	item.sources = {}
	for _, id in ipairs({ ... }) do item.sources[#item.sources + 1] = { type = "vendor", npc = id } end
	L.ResetSources()
	return L.Sources("item", item.id)
end
local rows = setup(12777)
item.sources[#item.sources + 1] = { type = "pvp", npc = 12777, rank = 7 }
L.ResetSources()
rows = L.Sources("item", item.id)
for _, row in ipairs(rows) do emit({ row.type, row.why or "-", row.guideable }) end
local function start(i)
	local id, reason = L.Guide("item", item.id, i)
	if not id then emit(reason); return end
	local g = P.Engine.GetGuide().steps[1].goals[2]
	emit({ g.npc, g.map })
end
rows = setup(12777, 12792)
start()
for i, row in ipairs(rows) do
	if row.src.npc == 12777 then
		emit({ row.map, row.why or "-", row.guideable })
		start(i)
	end
end
setup(12777)
start()
setup(7)
start()
w.faction = "Alliance"
setup(12777, 12792)
start()
emit(#P.Errors())
`,
	});
	assert.deepEqual(emitted, [
		['vendor', 'faction', false], ['pvp', 'faction', false],
		[12792, 1454], [1453, 'faction', false], 'noguide', 'noguide',
		[7, 1446], [12777, 1453], 0,
	]);
});
