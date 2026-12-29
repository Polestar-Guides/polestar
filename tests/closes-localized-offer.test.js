'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a localized offer skips same-title variants but still warns for a distinct quest', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Guides', 'Polestar_Guides_Horde'],
		before: `
local w = stub.world
w.race, w.raceName, w.raceID, w.faction = "Scourge", "Undead", 5, "Horde"
w.setLevel(6)
w.complete({ 96656 })
w.addMap(1420, { name = "Tirisfal", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1420, 57.17, 55.38)`,
		login: true,
		script: `
local P, w = Polestar, stub.world
local E, Q = P.Engine, P.QuestDB
P.Set("behavior.warnClosing", true)
E.SetGuide("forever/horde/undead/01-tirisfal-glades")
for i, s in ipairs(E.GetGuide().steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and g.quest == 96607 then E.Goto(i) end
	end
end
P.Closes.BuildNow()
local rows = {
	[96607] = { "The Great Outdoors", 6, 4 },
	[96604] = { "The Great Outdoors", 6, 4 },
	[123] = { "A different errand", 6, 4 },
}
local ids = { 96604, 123 }
Q.IsLoaded = function() return true end
Q.ClosedBy = function(q) if q == 96607 then return ids end end
Q.QuestRecord = function(q) return rows[q] end
Q.GetQuest = function() return { finish = { npc = {} } } end
local title = "Les grands espaces sauvages"
local missed, shown = P.Closes.Missed(96607, title, 265812)
emit({ #missed, missed[1].id, shown })
w.questDetail(265812, 96607, { title = title })
emit(P.Closes.HoldsOffer())
w.close()
ids[2] = nil
w.questDetail(265812, 96607, { title = title })
for _, call in ipairs(w.calls) do if call[1] == "AcceptQuest" then emit(call[2]) end end
emit(#P.Errors())`,
	});
	assert.deepEqual(emitted, [[1, 123, 'Les grands espaces sauvages'], true, 96607, 0]);
});
