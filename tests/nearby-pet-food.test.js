'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('nearby pet foods use the active pet diet and strength, and ignore unknown prices', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local N = Polestar.Nav.nearby
local answers = N.PetFoodChoices
local active, level, diet, otherDiet = false, 40, "Viandes", "Poisson"
UnitExists = function(unit) return unit == "pet" and active end
UnitLevel = function(unit) return unit == "pet" and level or 60 end
GetPetFoodTypes = function() return diet, nil, otherDiet end
local vendor = { sources = { { type = "vendor", npc = 99 } } }
local items = {
	[117] = vendor, [4599] = vendor, [4594] = vendor, [8957] = vendor, [8932] = vendor,
	[8952] = { status = "retired", sources = vendor.sources },
	[3770] = { sources = { { type = "drop", npc = 2 } } },
}
local levels = { [117] = 5, [4599] = 35, [4594] = 30, [8932] = 55 }
Polestar.Codex.Item = function(id) return items[id] end
C_Item = C_Item or {}
local queried = {}
C_Item.GetItemInfo = function(id)
	queried[id] = true
	return "Food", nil, 1, levels[id], 1, nil, nil, 20, nil, nil, 1
end

emit(select(2, answers()))
active = true
local choice, _, pending = answers()
emit({ choice[117] == nil, choice[4599].benefit, choice[4594].benefit, choice[4599].price == nil, pending })
emit({ not queried[8932], not queried[8952], not queried[3770], queried[8957] })
levels[8957] = 26
choice, _, pending = answers()
emit({ choice[8957].benefit, pending })
diet, otherDiet, level = "Cheese", nil, 60
choice = answers()
emit({ choice[8932].benefit, choice[4599] == nil })
diet = "Unknown"
emit(select(2, answers()))
diet, otherDiet, level = "Meat, fish", nil, 60
emit(select(2, answers()))
`,
	});
	assert.deepEqual(emitted, ['pet', [true, 3, 2, true, true], [true, true, true, true], [1, false], [3, true], 'diet', 'none']);
});
