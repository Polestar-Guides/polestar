'use strict';
const { test } = require('node:test');
const { runAddon } = require('./helpers/lua');

test('#6011: the guide catches up when the accepted quest appears after the last log event', () => {
	runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local w, P = stub.world, Polestar
w.level, w.race, w.faction = 60, "Orc", "Horde"
stub.login()
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
assert(P.RegisterGuide({ id = "test/rexxar", pack = "test", title = "The Testament of Rexxar", minLevel = 60, maxLevel = 60, steps = {
	{ goals = {
		{ t = "accept", quest = 6568, title = "The Testament of Rexxar", npc = 10182, npcName = "Rexxar", map = 1443, x = 40.9, y = 78.2 },
		{ t = "turnin", quest = 6568, title = "The Testament of Rexxar", npc = 11872, npcName = "Myranda the Hag", map = 1422, x = 50.8, y = 77.9 },
	} },
} }))
assert(P.Engine.SetGuide("test/rexxar"))
P.Set("ui.shown", true)
stub.advance(2)
local function row()
	for _, r in ipairs(P.Theme.GuideParts().rows) do
		if r:IsShown() and r.psGoal and r.psGoal.status == "active" then return r.psGoal.t end
	end
end
assert(row() == "accept", "start at Rexxar")
P.Nav.SetTarget(1443, 40.9, 78.2, "Rexxar")
local override = assert(P.Nav.GetOverride(), "override")
stub.fire("QUEST_ACCEPTED", 6568)
stub.fire("QUEST_LOG_UPDATE")
stub.fire("UNIT_QUEST_LOG_CHANGED", "player")
stub.advance(0.4)
assert(row() == "accept", "the event alone cannot confirm acceptance")
-- The client now reports the quest without sending another event.
w.log[6568] = { title = "The Testament of Rexxar", objectives = {} }
stub.advance(2)
assert(P.Engine.GetStepView(1).goals[1].status == "done", "fresh view")
assert(row() == "turnin", "the visible row should now lead to Myranda")
assert(P.Nav.GetOverride() == override, "keep the separate arrow target")
`,
	});
});
