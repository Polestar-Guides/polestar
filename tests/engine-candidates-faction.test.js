'use strict';
// A goal with several NPCs (`candidates`) is ranked for the character and the ranking kept until a
// zone change, a landing or a level-up (Core/Engine.lua, pickFor). Which NPCs serve the character
// depends on their side, so a side chosen after login (a neutral start's
// NEUTRAL_FACTION_SELECT_RESULT) must rank them again where the character stands.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const MULGORE = 'w.addMap(1412, { name = "Mulgore", c = 1, left = 0, right = -5000, top = 0, bottom = -5000 })';

// Where the arrow leads (its x on the map, "none" without a place) before the side is chosen, right
// after, and after the next zone change. `hidden`: Polestar is hidden while the side is chosen and
// shown again after (what a hidden Polestar owes is ranked then, #4841).
function sidePicked(side, hidden = false) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `local w = stub.world
			w.race, w.raceName, w.faction, w.class, w.className, w.level = "Skyborne", "Skyborne", "Neutral", "WARRIOR", "Warrior", 8
			${MULGORE}
			w.moveTo(1412, 50, 50)`,
		addons: ['Polestar'],
		script: `${TEST_PACK}
			${TEST_SOURCE}
			Polestar.Set("nav.travel", false)
			local E, w = Polestar.Engine, stub.world
			Polestar.RegisterGuide({ id = "test/sides", pack = "test", title = "Sides", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
				{ goals = { { t = "buy", item = 2678, itemName = "Mild Spices", count = 5, candidates = {
					{ npc = 101, npcName = "Alliance vendor", map = 1412, x = 40, y = 40, faction = "A" },
					{ npc = 102, npcName = "Horde vendor", map = 1412, x = 60, y = 60, faction = "H" },
				} } } },
				{ goals = { { t = "level", level = 60 } } },
			} })
			stub.login()
			E.SetGuide("test/sides")
			stub.advance(1)
			local function at()
				local wp = E.GetWaypoint()
				return wp and wp.x or "none"
			end
			local r = { before = at() }
			${hidden ? 'local isHidden = Polestar.Hidden; Polestar.Hidden = function() return true end' : ''}
			w.faction = "${side}"
			stub.fire("NEUTRAL_FACTION_SELECT_RESULT", true)
			stub.advance(1)
			${hidden ? 'Polestar.Hidden = isHidden; Polestar.Fire("POLESTAR_HIDDEN"); stub.advance(1)' : ''}
			r.after = at()
			stub.fire("ZONE_CHANGED_NEW_AREA")
			stub.advance(1)
			r.moved = at()
			emit(r)`,
	}).emitted[0];
}

test('a side chosen after login leads to that side\'s vendor at once, not after the next zone change', () => {
	assert.deepEqual(sidePicked('Alliance'), { before: 'none', after: 40, moved: 40 });
	assert.deepEqual(sidePicked('Horde'), { before: 'none', after: 60, moved: 60 });
});

test('a side chosen while Polestar is hidden: its vendor once Polestar shows', () => {
	assert.equal(sidePicked('Horde', true).after, 60);
});
