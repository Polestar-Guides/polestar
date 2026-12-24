'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('hunter menu routes to eligible stock, rechecks weapon and diet and caps food detours', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		before: 'stub.maps.useWorld(); stub.maps.place(0, 0); stub.world.faction = "Alliance"; stub.world.class = "HUNTER"',
		addons: ['Polestar'],
		script: `
local P, N, w = Polestar, Polestar.Nav.nearby, stub.world
local X, C = P.Codex, P.Compat
C.GetPlayerInfo = function() return { class = "HUNTER", faction = "Alliance" } end
local weapon, diet = 2, "Viande"
P.QoL.Client.WornID = function() return 99 end
C.ItemKind = function() return 2, weapon end
UnitLevel = function(unit) return unit == "pet" and 40 or 40 end
UnitExists = function(unit) return unit == "pet" end
C_PetInfo = { GetPetFoodTypes = function() return { [diet] = true } end }
local levels = { [4599] = 30, [8952] = 45, [8932] = 45, [3771] = 30 }
C_Item.GetItemInfo = function(id) return "Test", nil, 1, levels[id] end
local function item(npc, cost)
	return { name = "Goods", sources = { { type = "vendor", npc = npc, cost = cost } } }
end
local items = { [2512] = item(1), [11285] = item(2), [11284] = item(3),
	[4599] = item(1, 200), [3771] = item(1, 100), [8952] = item(2, 1), [8932] = item(3, 5) }
table.insert(items[11285].sources, { type = "vendor", npc = 4 })
X.IsLoaded = function() return true end
X.Item = function(id) return items[id] end
X.WithRole = function(role) return role == "vendor" and { 1, 2, 3, 4 } or {} end
X.Npc = function(id)
	return { name = "Merchant " .. id, faction = id == 4 and "H" or "A",
		spawns = { { map = 1411, x = 50 + id, y = 50 } } }
end
C.MapToWorld = function(_, x, y) return 0, x, y end
local times = { 10, 31, 5, 1 }
P.Nav.journey.Estimate = function(_, p) return times[p.id] end
local function check(key)
	local p = assert(N.Find(key))
	emit({ p.id, p.product.id })
end
C.GetItemName = function(id) return "Item " .. id end
local shown
P.Widgets.ShowMenu = function(_, rows) shown = rows end
P.Widgets.MenuShown = function() return false end
local function click(label)
	for _, row in ipairs(shown) do
		if row.text and row.text:sub(1, #label) == label then return row.onClick() end
	end
	error(label)
end
P.Nav.SetTarget = function(_, x) return { x = x } end
P.Nav.StartTrip = function(target, _, _, _, npc) emit({ target.x, npc.id }) end
P.Nav.SayGuideHidden = function() end
N.ShowMenu({})
click("Vendor")
click("Ammunition")
emit({ shown[3].text, shown[4].text, shown[5].text, shown[6].text })
click("Recommended")
click("Nearest")
weapon = 3
N.ShowMenu({})
click("Vendor")
click("Ammunition")
emit({ shown[3].text, shown[4].text, shown[5].text })

check("ammo")
weapon = 2
P.Set("nav.ammoNearest", true)
check("ammo")
check("petfood")
times[2] = 30
check("petfood")
P.Set("nav.petFoodMode", "nearest")
check("petfood")
times[2] = 400
P.Set("nav.petFoodMode", "best")
check("petfood")
diet = "Fromage"
check("petfood")
emit(#P.Errors())`,
	});
	assert.deepEqual(emitted, [
		['Recommended - Item 11285  0:31', 'Nearest - Item 2512  0:10', 'Arrows', 'Bullets'],
		[52, 2], [51, 1], ['Recommended - Item 11284  0:05', 'Arrows', 'Bullets'], [3, 11284], [1, 2512],
		[1, 3771], [2, 8952], [1, 3771], [2, 8952], [3, 8932], 0,
	]);
});
