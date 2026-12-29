'use strict';
// Items for quests ahead in a tab that is not selected (#7426): the bag mark
// and the sale, delete and buyback guards (Q.IsItemNeeded) count every open
// tab's quests ahead, not only the active tab's (Quests/Tooltips.lua,
// Engine.EachTabLive).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 50, 50)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
local function guide(id, quest)
	Polestar.RegisterGuide({ id = id, pack = "test", title = id, minLevel = 1, maxLevel = 20, steps = {
		{ goals = { { t = "accept", quest = quest, title = "Quest " .. quest } } },
		{ goals = { { t = "turnin", quest = quest, title = "Quest " .. quest } } },
	} })
end
guide("test/main", 9001)
guide("test/side", 9002)
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local E, Q = Polestar.Engine, Polestar.QuestDB
-- 9001 asks for item 501, 9002 for three of item 502.
local recs = { [9001] = { objectives = { { kind = "item", id = 501, count = 1 } } },
	[9002] = { objectives = { { kind = "item", id = 502, count = 3 } } } }
Q.GetQuest = function(q) return recs[q] end
Q.IsRunning = function() return true end
E.OpenTab("test/main", true)
E.OpenTab("test/side", false)
stub.advance(1)
local function state()
	local _, a = E.GetTabs()
	local list = Q.ItemAheadList(502)
	return { active = E.GetTabs()[a].guideId, main = Q.IsItemNeededAhead(501), side = Q.IsItemNeededAhead(502),
		needed = Q.IsItemNeeded(502), q = list and list[1].q, n = list and list[1].n, guide = E.GetGuide().id }
end
`;

const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `${SCRIPT}\n${script}` }).emitted;

test('a quest ahead in a tab not selected keeps its item needed', () => {
	const [out] = run('emit(state())');
	assert.equal(out.active, 'test/main');
	assert.equal(out.main, true, 'the active tab\'s quest item');
	assert.equal(out.side, true, 'the other tab\'s quest item');
	assert.equal(out.needed, true, 'the guards see it too');
	assert.equal(out.q, 9002);
	assert.equal(out.n, 3);
	assert.equal(out.guide, 'test/main', 'the active tab stays loaded');
});

test('closing the other tab lets its item go', () => {
	const [out] = run(`
local before = state()
E.CloseTab(2)
stub.advance(1)
emit({ before = before.side, after = state() })`);
	assert.equal(out.before, true);
	assert.equal(out.after.side, false);
	assert.equal(out.after.main, true);
});

test('the other tab moving past its quest lets its item go', () => {
	const [out] = run(`
local before = state()
w.accept(9002, { { type = "item", text = "Thing", need = 3 } }, "Quest 9002")
w.turnIn(9002)
stub.advance(1)
emit({ before = before.side, after = state(), live = E.TabLiveSteps()[2].live or "done" })`);
	assert.equal(out.before, true);
	assert.equal(out.live, 'done', 'the other tab is past its quest');
	assert.equal(out.after.side, false);
	assert.equal(out.after.main, true);
	assert.equal(out.after.active, 'test/main');
});
