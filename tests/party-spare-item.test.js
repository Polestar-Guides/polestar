'use strict';
// #2566: a quest item in your bags that a party member still needs. The loot window already says "For Ana: she still
// needs 2" (UI/PartyLoot.lua); the item's tooltip now says it too, with how many you can spare: only an item that
// does not bind, and only what your own quests in the log do not keep. Words only: nothing is traded for you.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Maps/Maps.lua', 'UI/UI.xml', 'Quests/QuestDB.lua', 'Quests/Party.lua'];

function party(script) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_party.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		login: true,
		script: `local P, w, p = Polestar.Party, stub.world, stub.party
			p.join("Ana"); p.receive("Ana-TestRealm", "1H|0.0.1")
			p.set("Ana", { sex = 3 })
			Polestar.Engine.GetGuide = function() return { id = "test/g", steps = { { goals = { { t = "collect", item = 723, quest = 33, oi = 1 } } } } } end
			w.itemInfo[723] = { name = "Goretusk Liver", bind = 0 }
			-- Your own quests in the log that use the liver (Quests/Tracker.lua's index).
			local Q = Polestar.QuestDB
			Q.IsLoaded = function() return true end
			mine = {}
			Q.ObjectivesForItem = function(id) if id == 723 and #mine > 0 then return mine end end
			p.receive("Ana-TestRealm", "1|33:3/5")
			local function tip()
				GameTooltip:SetOwner(UIParent, "ANCHOR_NONE")
				Polestar.Hooks.OnItemTooltip(GameTooltip, { id = 723 })
				return GameTooltip.lines
			end
			${script}`,
	}).emitted;
}

const DOT = '  ·  ';

test('a spare quest item in your bags says who in the party still needs it (#2566)', () => {
	const [spare, done] = party(`w.items[723] = 3; emit(tip())
		mine = { { max = 5, done = true } }; w.items[723] = 7; emit(tip())`);
	assert.deepEqual(Object.values(spare), [`For Ana: she still needs 2${DOT}you have 3 spare`], 'none of your quests keep it');
	assert.deepEqual(Object.values(done), [`For Ana: she still needs 2${DOT}you have 2 spare`], 'your own quest keeps 5 of the 7');
});

test('nothing is said with no spare, for an item that binds, or with the setting off', () => {
	const [kept, bound, off] = party(`mine = { { max = 5, done = true } }; w.items[723] = 5; emit(tip())
		mine = {}; w.items[723] = 3; w.itemInfo[723].bind = 1; emit(tip())
		w.itemInfo[723].bind = 0; Polestar.Set("party.lootNeeds", false); emit(tip())`);
	assert.deepEqual(Object.values(kept), [], 'all 5 are your own quest\'s');
	assert.deepEqual(Object.values(bound), [], 'a soulbound item cannot be traded');
	assert.deepEqual(Object.values(off), []);
});
