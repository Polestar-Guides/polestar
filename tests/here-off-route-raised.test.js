'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const run = (codex) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 42.5, 36.0)
w.setLevel(45)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/lvl", pack = "test", title = "Leveling", category = "Leveling", minLevel = 1, maxLevel = 60,
	steps = { { goals = { { t = "task", text = "Wait for the boat" } } } } })
local Q, X = Polestar.QuestDB, Polestar.Codex
local NPCS = {
	[8612] = { name = "Screecher Spirit", spawns = { { map = 1429, x = 43, y = 36 } } },
	[5307] = { name = "Vale Screecher", spawns = { { map = 1429, x = 44, y = 36 } } },
	[5308] = { name = "Rogue Vale Screecher", spawns = { { map = 1429, x = 44, y = 37 } } },
}
Q.IsLoaded = function() return true end
Q.GetQuest = function(q) return q == 3520 and { title = "Screecher Spirits", objectives = { { kind = "kill", id = 8612 } } } or nil end
Q.GetNpc = function(id) return NPCS[id] end
Q.GetObjectiveRaisers = function(q, oi)
	return q == 3520 and oi == 1 and { { id = 5307, name = "Vale Screecher" }, { id = 5308, name = "Rogue Vale Screecher" } } or nil
end
X.Quest = function(q) return ${codex} and q == 3520 and { objectives = { { type = "kill", id = 8612, summonItem = 10699 } } } or nil end
X.Item = function(id) return id == 10699 and { name = "Yeh'kinya's Bramble" } or nil end
stub.login()
w.accept(3520, { 3 }, "Screecher Spirits")
Polestar.Set("ui.shown", true)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local E = Polestar.Engine
E.OpenTab("test/lvl", true)
stub.advance(0.6); stub.advance(0.6)
local line = E.GetWhileHereList()[1]
local names = {}
for i, n in ipairs((Polestar.QoL.Buttons.HereNames())) do names[i] = n end
emit({ text = line and line.hereText or false, names = names })` }).emitted[0];

test('an off-route objective whose target rises from other mobs leads to those mobs (#7461)', () => {
	const screechers = ['Vale Screecher', 'Rogue Vale Screecher'];
	assert.deepEqual(run(true), { text: "Use Yeh'kinya's Bramble, 3 more", names: screechers });
	assert.deepEqual(run(false), { text: 'Kill Vale Screecher, 3 more', names: screechers });
});
