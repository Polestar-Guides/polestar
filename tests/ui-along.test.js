'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function alongRows(along, after = '') {
	const { emitted } = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `
			uistub.install()
			stub.login()
			uistub.setGuide(uistub.elwynn, 3)
			local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
			E.GetAlong = function() return ${along} end
			GF.Update()
			local rows = {}
			for _, row in ipairs(GF.alongRows) do
				if row:IsShown() then
					rows[#rows + 1] = { step = row.psStep, goal = row.psGoal, pin = row.psPin, place = row.psPlace }
				end
			end
			emit(rows)
			${after}
		`,
	});
	return emitted;
}

test('the guide window shows each along-the-way objective once', () => {
	const [rows] = alongRows(`{
		{ index = 1, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" },
		} },
		{ index = 2, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" },
			{ t = "collect", quest = 496, oi = 2, item = 3477, index = 2, text = "Creeper Ichor" },
		} },
	}`);
	assert.deepEqual(rows, [{ step: 1, goal: 1 }, { step: 2, goal: 2 }]);
});

test('an along row that hides a pinned quest\'s row keeps its pin: a right-click unpins', () => {
	const [rows, unpinned] = alongRows(`{
		{ index = 1, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" },
		} },
		{ pin = 496, title = "Elixir of Suffering", goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, step = 7, text = "Gray Bear Tongue" },
		} },
	}`, `
		local calls = {}
		E.PinQuest = function(quest, on) calls[#calls + 1] = { quest, on } end
		local row = GF.alongRows[1]
		row:GetScript("OnClick")(row, "RightButton")
		emit(calls)
	`);
	assert.deepEqual(rows, [{ step: 1, goal: 1, pin: 496 }]);
	assert.deepEqual(unpinned, [[496, false]]);
});

test('a located Along the way objective can be previewed without aiming the arrow', () => {
	const [, point] = alongRows(`{
		{ index = 1, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue", map = 1424, x = 55.1, y = 34.2 },
		} },
	}`, `
		local point
		Polestar.Maps = { GuidePointMenuItem = function(g)
			return { text = "Show on map", onClick = function() point = { g.map, g.x, g.y } end }
		end }
		E.AimAlong = function() error("unexpected navigation") end
		stub.RunScript(GF.alongRows[1], "OnClick", "RightButton")
		for _, row in ipairs(PolestarMenu and PolestarMenu.rows or {}) do
			if row:IsShown() and row.Text:GetText() == "Show on map" then row:Click() end
		end
		emit(point or false)
	`);
	assert.deepEqual(point, [1424, 55.1, 34.2]);
});

test('the same objective with another count is a row of its own', () => {
	const [rows] = alongRows(`{
		{ index = 1, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue", progress = { cur = 3, max = 10 } },
		} },
		{ index = 2, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue", progress = { cur = 3, max = 10 } },
		} },
		{ index = 3, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue", progress = { cur = 3, max = 20 } },
		} },
	}`);
	assert.deepEqual(rows, [{ step: 1, goal: 1 }, { step: 3, goal: 1 }]);
});

test('a row with no place takes the step, goal and place of the duplicate it hides', () => {
	const [rows] = alongRows(`{
		{ index = 1, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" },
		} },
		{ index = 2, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 4, text = "Gray Bear Tongue", map = 1424, x = 55.1, y = 34.2 },
		} },
		{ index = 3, goals = {
			{ t = "collect", quest = 496, oi = 1, item = 3476, index = 2, text = "Gray Bear Tongue", map = 1424, x = 60, y = 40 },
		} },
	}`);
	assert.deepEqual(rows, [{ step: 2, goal: 4, place: true }]);
});

test('held along-until step past its stop label drops untilStep and shows "Along the way"', () => {
	const [beforeUntil, beforeLabel, afterCount, afterUntil, afterLabel] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local w = stub.world
			w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
			w.moveTo(1429, 48.5, 42.5)
			w.accept(33, { { text = "Tough Wolf Meat: 1/8", type = "item", required = 8, have = 1 } }, "Wolves Across the Border")
			w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
			w.accept(15, { { text = "Kobold Workers slain: 0/10", required = 10 } }, "Investigate Echo Ridge")
			w.accept(21, { { text = "Kobold Laborers slain: 0/12", required = 12 } }, "Skirmish at Echo Ridge")
			Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
			assert(Polestar.RegisterGuide({ id = "test/along-held", pack = "test", title = "Along Held", minLevel = 1, maxLevel = 10, steps = {
				{ title = "Wolves", along = "camp", goals = {
					{ t = "collect", quest = 33, oi = 1, item = 750, itemName = "Tough Wolf Meat", count = 8, map = 1429, x = 46, y = 38 },
				} },
				{ title = "Vermin", goals = {
					{ t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", count = 10, map = 1429, x = 47, y = 35 },
				} },
				{ title = "Echo Ridge", label = "camp", goals = {
					{ t = "kill", quest = 15, oi = 1, target = "Kobold Worker", count = 10, map = 1429, x = 47, y = 32 },
				} },
				{ title = "Deep Mine", goals = {
					{ t = "kill", quest = 21, oi = 1, target = "Kobold Laborer", count = 12, map = 1429, x = 49, y = 28 },
				} },
			} }))
			local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
			assert(E.SetGuide("test/along-held"))
			stub.advance(1)
			GF.Update()
			local before = E.GetAlong()
			emit(before[1] and before[1].untilStep or false)
			emit(GF.parts.along.Label:GetText())
			-- Advance past the "camp" stop label (step 3) to step 4 while quest 33 is still unfinished in the log.
			w.progress(7, 1, 10)
			w.progress(15, 1, 10)
			stub.advance(1)
			GF.Update()
			local after = E.GetAlong()
			emit(#after)
			emit(after[1] and after[1].untilStep or false)
			emit(GF.parts.along.Label:GetText())
		`,
	}).emitted;
	assert.equal(beforeUntil, 3);
	assert.equal(beforeLabel, 'Along the way, until step 2');
	assert.equal(afterCount, 1);
	assert.equal(afterUntil, false, 'held along step past stop label must not report stale untilStep');
	assert.equal(afterLabel, 'Along the way');
});

// The tooltip of the first along row, hovered.
const HOVER = `
	stub.RunScript(GF.alongRows[1], "OnEnter")
	emit(GameTooltip.lines)
`;

test('hovering an Along the way row shows its step\'s tip, not with Step tips off', () => {
	const along = `{
		{ index = 1, title = "Assassin's Contract", note = "A random event: skip it if you don't see it.", goals = {
			{ t = "collect", item = 3668, index = 1, text = "Assassin's Contract", map = 1424, x = 50, y = 58 },
		} },
	}`;
	const [, on] = alongRows(along, HOVER);
	assert.deepEqual(on.slice(0, 3), ['Assassin\'s Contract', 'A random event: skip it if you don\'t see it.', 'Click to point the arrow here']);
	const [, off] = alongRows(along, `Polestar.Set("ui.showNotes", false)\n${HOVER}`);
	assert.deepEqual(off.slice(0, 2), ['Assassin\'s Contract', 'Click to point the arrow here']);
});

test('a reused Along the way row drops the tip of the step it showed before', () => {
	const goal = '{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" }';
	const [, lines] = alongRows(`{ { index = 1, title = "Bears", note = "Old tip.", goals = { ${goal} } } }`, `
		E.GetAlong = function() return { { index = 2, title = "Spiders", goals = { ${goal} } } } end
		GF.Update()
		${HOVER}
	`);
	assert.equal(lines[0], 'Spiders');
	assert.ok(!lines.includes('Old tip.'));
});

test('an objective listed twice keeps the first tip there is', () => {
	const goal = '{ t = "collect", quest = 496, oi = 1, item = 3476, index = 1, text = "Gray Bear Tongue" }';
	const [, lines] = alongRows(`{
		{ index = 1, title = "Bears", goals = { ${goal} } },
		{ index = 2, title = "More bears", note = "They roam the hills.", goals = { ${goal} } },
	}`, HOVER);
	assert.deepEqual(lines.slice(0, 2), ['Bears', 'They roam the hills.']);
});

test('the Engine lists an along step with its tip, and the row shows it', () => {
	const [note, lines] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local w = stub.world
			w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
			w.moveTo(1429, 48.5, 42.5)
			w.accept(33, { { text = "Tough Wolf Meat: 1/8", type = "item", required = 8, have = 1 } }, "Wolves Across the Border")
			w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
			Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
			assert(Polestar.RegisterGuide({ id = "test/along-tip", pack = "test", title = "Along Tip", minLevel = 1, maxLevel = 10, steps = {
				{ title = "Wolves", along = true, note = "Wolves roam the whole forest.", goals = {
					{ t = "collect", quest = 33, oi = 1, item = 750, itemName = "Tough Wolf Meat", count = 8 },
				} },
				{ title = "Vermin", goals = {
					{ t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", count = 10, map = 1429, x = 47, y = 35 },
				} },
			} }))
			local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
			assert(E.SetGuide("test/along-tip"))
			stub.advance(1)
			GF.Update()
			emit(E.GetAlong()[1].note or false)
			${HOVER}
		`,
	}).emitted;
	assert.equal(note, 'Wolves roam the whole forest.');
	assert.deepEqual(lines.slice(0, 2), ['Wolves', 'Wolves roam the whole forest.']);
});
