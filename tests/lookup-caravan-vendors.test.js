'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Lookup uses stationary merchants before the Gizelton Caravan when both sell the item', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, w = Polestar, stub.world
local L, C = P.Lookup, P.Codex
P.Set("lookup.enabled", true)
w.faction, w.level = "Horde", 60
w.addMap(1443, { name = "Desolace", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.moveTo(1443, 60.22, 38.16)
local shops = {}
local function shop(id, name, x, y, faction)
	shops[id] = { id = id, name = name, faction = faction, spawns = { { map = 1443, x = x, y = y } } }
end
shop(12245, "Vendor-Tron 1000", 60.22, 38.16, "AH")
shop(12246, "Super-Seller 680", 40.47, 79.29, "AH")
shop(989, "Banalash", 90, 90, "H")
shop(960, "Gunder Thornbush", 90, 90, "A")
local item = { id = 6532, kind = "item", name = "Bright Baubles" }
C.Load, C.IsLoaded = function() return true end, function() return true end
C.Item = function(id) if id == item.id then return item end end
C.Npc = function(id) return shops[id] end
P.TravelCost = function(_, to) return to.x == 90 and 500 or 5 end
local function setup(...)
	item.sources = {}
	for _, id in ipairs({ ... }) do item.sources[#item.sources + 1] = { type = "vendor", npc = id } end
	L.ResetSources()
	return L.Sources("item", item.id)
end
local function start(i)
	assert(L.Guide("item", item.id, i))
	emit(P.Engine.GetGuide().steps[1].goals[2].npc)
end
local rows = setup(12245, 12246, 989)
start()
for i, row in ipairs(rows) do if row.src.npc == 12245 then start(i) end end
setup(12246, 989)
start()
setup(12245, 960)
start()
setup(12246)
start()
emit(#P.Errors())
`,
	});
	assert.deepEqual(emitted, [989, 12245, 989, 12245, 12246, 0]);
});
