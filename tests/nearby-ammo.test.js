'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('nearby ammunition uses the equipped weapon, level and optional own-side Alterac reputation', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local P = Polestar

local weapon, level, faction, standing, check
GetInventoryItemID = function(unit, slot)
	assert(unit == "player" and slot == P.QoL.Client.RANGED_SLOT)
	return weapon and 1234
end
P.Compat.ItemKind = function(id)
	if id == 1234 then return 2, weapon end
end
UnitLevel = function() return level end
UnitFactionGroup = function() return faction end
P.Compat.GetFactionStanding = function(id)
	check = id
	return standing
end
local function choose(includeAlterac)
	check = nil
	local choices, why = P.Nav.nearby.AmmoChoices(includeAlterac)
	if not choices then emit(why); return end
	local ids = {}
	for id, row in pairs(choices) do ids[row.benefit] = id end
	emit({ ids = ids, faction = check or false })
end
choose(true)
weapon, level = 19, 60
choose(true)
weapon, level = 2, 1
choose()
level = 10
choose()
level = 25
choose()
weapon, level = 18, 40
choose()
weapon, level, faction, standing = 3, 50, "Horde", 6
choose(true)
level = 51
choose()
standing = 5
choose(true)
standing = 6
choose(true)
weapon, faction, standing = 2, "Alliance", 7
choose(true)
standing = nil
choose(true)
`,
	});
	assert.deepEqual(emitted, [
		'weapon', 'weapon',
		{ ids: [2512], faction: false },
		{ ids: [2512, 2515], faction: false },
		{ ids: [2512, 2515, 3030], faction: false },
		{ ids: [2512, 2515, 3030, 11285], faction: false },
		{ ids: [2516, 2519, 3033, 11284], faction: false },
		{ ids: [2516, 2519, 3033, 11284], faction: false },
		{ ids: [2516, 2519, 3033, 11284], faction: 729 },
		{ ids: [2516, 2519, 3033, 11284, 19317], faction: 729 },
		{ ids: [2512, 2515, 3030, 11285, 19316], faction: 730 },
		{ ids: [2512, 2515, 3030, 11285], faction: 730 },
	]);
});
