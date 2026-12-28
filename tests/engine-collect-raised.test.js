'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const run = (raisers) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
${TEST_PACK}
${TEST_SOURCE}
local w = stub.world
w.addMap(1440, { name = "Ashenvale", c = 1, top = 4672.9, left = 1700, bottom = 829.2, right = -4066.7 })
w.moveTo(1440, 70, 70)
w.level = 30
Polestar.RegisterGuide({ id = "test/chests", pack = "test", title = "Chests", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ goals = {
		{ t = "collect", quest = 1027, oi = 1, item = 5519, itemName = "Iron Pommel", count = 1, map = 1440, x = 73.4, y = 73.9,
			from = "Rusty Chest", fromKind = "object", fromId = 19021 },
		{ t = "collect", quest = 1028, oi = 1, item = 5520, itemName = "Old Coin", count = 1, map = 1440, x = 60, y = 60,
			from = "Worn Chest", fromKind = "object", fromId = 19022 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
local Q = Polestar.QuestDB
Q.IsLoaded = function() return true end
Q.GetObjectiveRaisers = function(q, oi)
	return ${raisers} and q == 1027 and oi == 1 and { { id = 3928, name = "Rotting Slime" } } or nil
end
stub.login()
Polestar.Set("ui.shown", true)
local E = Polestar.Engine
E.SetGuide("test/chests")
w.accept(1027, { { type = "item", required = 1, text = "Iron Pommel: 0/1" } }, "Raene's Cleansing")
w.accept(1028, { { type = "item", required = 1, text = "Old Coin: 0/1" } }, "Old Coins")
stub.advance(0.6); stub.advance(0.6)
local texts = {}
for i, g in ipairs(E.GetStepView(E.GetStepIndex()).goals) do texts[i] = g.text end
local wp = E.GetWaypoint()
local names = {}
for i, n in ipairs((Polestar.QoL.Buttons.TargetNames())) do names[i] = n end
emit({ texts = texts, at = wp and { wp.x, wp.y } or false, names = names })` }).emitted[0];

test('a collect from an object a dying mob leaves names the mob; a chest that stands there is unchanged (#7479)', () => {
	const tied = run(true);
	assert.deepEqual(tied.texts, ['Kill Rotting Slime for Iron Pommel', 'Collect Old Coin from Worn Chest']);
	assert.deepEqual(tied.names, ['Rotting Slime']);
	const plain = run(false);
	assert.deepEqual(plain.texts, ['Collect Iron Pommel from Rusty Chest', 'Collect Old Coin from Worn Chest']);
	assert.deepEqual(plain.at, tied.at);
});
