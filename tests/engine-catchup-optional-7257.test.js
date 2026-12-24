'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('skipGrey catch-up does not keep a grey prerequisite solely for an optional non-grey quest (#7257)', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		before: `
local w = stub.world
w.level = 50
w.race, w.raceName, w.faction = "Human", "Human", "Alliance"
w.class, w.className = "PALADIN", "Paladin"
w.complete({ 1001 })
PolestarDB = { schema = 1, settings = { behavior = { skipGrey = true, autoSelectGuide = false, suggestFrom = { "test" } } } }
PolestarCharDB = nil
`,
		script: `
local P = Polestar
local G, E = P.Guides, P.Engine
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })

assert(P.RegisterGuide({
	id = "test/start-1-10",
	pack = "test",
	title = "Elwynn Forest (1-10)",
	faction = "Alliance",
	races = { "Human" },
	category = "Leveling",
	minLevel = 1, maxLevel = 10,
	next = "test/stv-32-34",
	steps = {
		{ title = "Starter", goals = { { t = "accept", quest = 1001, qlvl = 2, title = "Starter Quest" }, { t = "turnin", quest = 1001, title = "Starter Quest" } } },
	},
}))
assert(P.RegisterGuide({
	id = "test/stv-32-34",
	pack = "test",
	title = "Stranglethorn Vale (32-34)",
	faction = "Alliance",
	category = "Leveling",
	minLevel = 32, maxLevel = 34,
	next = "test/felwood-48-51",
	steps = {
		{
			title = "Nesingwary's Expedition",
			goals = {
				{ t = "accept", quest = 583, qlvl = 30, title = "Welcome to the Jungle" },
				{ t = "turnin", quest = 583, title = "Welcome to the Jungle" },
				{ t = "accept", quest = 338, qlvl = 43, pre = { 583 }, optional = true, title = "The Green Hills of Stranglethorn" },
			},
		},
	},
}))
assert(P.RegisterGuide({
	id = "test/felwood-48-51",
	pack = "test",
	title = "Felwood & Feralas (48-51)",
	faction = "Alliance",
	category = "Leveling",
	minLevel = 48, maxLevel = 51,
	steps = {
		{ title = "At level work", goals = { { t = "accept", quest = 9950, qlvl = 50, title = "Level 50 Quest" } } },
	},
}))

stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)

assert(E.StartGuide())
for _ = 1, 6 do stub.advance(0.25) end
emit({
	suggest = G.Suggest(),
	guide = E.GetGuide() and E.GetGuide().id or false,
	step = E.GetStepIndex(),
})
`,
	}).emitted;

	assert.equal(out.suggest, 'test/felwood-48-51');
	assert.equal(out.guide, 'test/felwood-48-51', `catch-up should pass STV optional chain and land on Felwood & Feralas, got ${out.guide} step ${out.step}`);
});

test('empty noguide Start guide button opens the displayed Guides.Suggest guide instead of StartingGuide (#7257)', () => {
	const [out] = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `
uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local west = "forever/alliance/02-westfall"
uistub.suggestions = { west }
Polestar.Engine.StartingGuide = function() return uistub.elwynn end
local startGuideCalled = false
Polestar.Engine.StartGuide = function() startGuideCalled = true; return Polestar.Engine.OpenTab(uistub.elwynn, true, true) end
Polestar.Engine.SetGuide(nil)
Polestar.Set("ui.shown", true)
GF.Render(); GF.Layout(); stub.advance(0.2)
local text = GF.parts.empty.Text:GetText()
GF.parts.empty.Primary:Click()
emit({
	text = text,
	startGuideCalled = startGuideCalled,
	opened = Polestar.Engine.GetGuide() and Polestar.Engine.GetGuide().id or false,
})
`,
	}).emitted;

	assert.match(out.text, /Westfall/);
	assert.equal(out.startGuideCalled, false, 'Start guide button should open the suggested guide directly, not StartingGuide');
	assert.equal(out.opened, 'forever/alliance/02-westfall');
});
