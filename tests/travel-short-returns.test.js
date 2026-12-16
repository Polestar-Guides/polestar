'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// The real navigation manifest, with the same small travel world as Forge's travel suites.
function run(script) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `
			local N, nav = Polestar.Nav, stub.nav
			nav.faction = "Alliance"
			nav.useTravelWorld()
			nav.items[6948], nav.bind = 1, "Testshire Inn"
			Polestar.CharState().flags.taxi = {}
			Polestar.CharState().flags.taxiSeen = { [0] = true, [1] = true }
			local recall = { spell = 556, name = "Astral Recall", cast = 10, ready = 0, bind = true, length = 900 }
			Polestar.Transit = { Now = function() return 0 end, Teleports = function() return { recall } end }
			GetItemSpell = function(id) if id == 6948 then return "Hearthstone", 8690 end end
			GetSpellBaseCooldown = function(id) if id == 8690 then return 3600000, 0 end end
			local function trial(seconds)
				stub.advance(6) -- past the estimate cache's five-second lifetime
				nav.place(60, -700 + seconds * 5.6, 0)
				local m, x, y = nav.mapPoint(60, -700)
				N.SetTarget(m, x, y, "Past the inn")
				local legs = N.GetRoute()
				return { kind = legs[1].kind, seconds = legs[1].seconds + legs[1].rest,
					estimate = N.EstimateTravel(nil, { map = m, x = x, y = y }), label = legs[1].label }
			end
			${script}`,
	}).emitted[0];
}

test('a short-cooldown return saves at least one minute, including at the cutoff', () => {
	// The inn is 100 s from the target; casting and loading take 15 s.
	const out = run('emit({ under = trial(174), exact = trial(175), over = trial(176) })');
	assert.equal(out.under.kind, 'walk');
	assert.equal(out.exact.kind, 'teleport');
	assert.equal(out.over.kind, 'teleport');
	assert.equal(out.exact.seconds, 115);
	assert.equal(out.exact.estimate, out.exact.seconds);
	assert.equal(out.under.estimate, out.under.seconds);
	assert.match(out.exact.label, /saves 1 min/);
});

test('a fractional trip estimated below a minute saved still walks', () => {
	// Route ETAs round to whole seconds: this alternative is estimated at 174 s.
	const out = run('emit(trial(174.49))');
	assert.equal(out.kind, 'walk');
	assert.equal(out.estimate, out.seconds);
});

test('cooldown waits count against the one-minute saving', () => {
	const out = run('recall.ready = 30; emit({ under = trial(204), exact = trial(205) })');
	assert.equal(out.under.kind, 'walk');
	assert.equal(out.exact.kind, 'teleport');
	assert.equal(out.exact.seconds, 145);
	assert.equal(out.exact.estimate, out.exact.seconds);
});

test('unknown, equal and longer cooldowns retain the Hearthstone thresholds', () => {
	const out = run(`
		local r = {}
		recall.length = nil; r.unknownSpell = trial(176)
		recall.length = 3600; r.equal = trial(176)
		recall.length = 7200; r.longer = trial(176)
		recall.length = 900; GetSpellBaseCooldown = nil; r.unknownStone = trial(176)
		emit(r)`);
	for (const value of Object.values(out)) assert.equal(value.kind, 'walk');
});

test('the Hearthstone still needs a long trip and a two-minute saving', () => {
	const out = run(`
		Polestar.Transit.Teleports = function() return {} end
		emit({ short = trial(176), under = trial(234), over = trial(236) })`);
	assert.equal(out.short.kind, 'walk');
	assert.equal(out.under.kind, 'walk');
	assert.equal(out.over.kind, 'hearth', JSON.stringify(out));
});

test('Astral Recall still works without a Hearthstone in the bags', () => {
	const out = run('nav.items[6948] = nil; emit(trial(176))');
	assert.equal(out.kind, 'teleport');
	assert.equal(out.seconds, 115);
});

test('skipping a short return leaves it out of the current route', () => {
	const out = run(`
		local before = trial(176)
		local skipped = N.travel.SkipLeg()
		local legs = N.GetRoute()
		emit({ before = before.kind, skipped = skipped, after = legs[1].kind })`);
	assert.equal(out.before, 'teleport');
	assert.equal(out.skipped, true);
	assert.equal(out.after, 'walk');
});

test('a quest timer prevents short returns until the timer ends', () => {
	const out = run(`
		local running = false
		Polestar.Compat.QuestTimerRunning = function() return running end
		local before = trial(176)
		running = true; stub.fire("QUEST_LOG_UPDATE")
		local timed = trial(176)
		running = false; stub.fire("QUEST_LOG_UPDATE")
		emit({ before = before.kind, timed = timed, after = trial(176).kind })`);
	assert.equal(out.before, 'teleport');
	assert.equal(out.timed.kind, 'walk');
	assert.equal(out.timed.estimate, out.timed.seconds);
	assert.equal(out.after, 'teleport');
});

test('an active return stays selected below its initial saving threshold', () => {
	const out = run(`
		local start = trial(176)
		nav.place(60, -700 + 170 * 5.6, 0)
		N.travel.Replan()
		local held = N.GetRoute()
		emit({ start = start.kind, held = held[1].kind, fresh = trial(170).kind })`);
	assert.equal(out.start, 'teleport');
	assert.equal(out.held, 'teleport');
	assert.equal(out.fresh, 'walk');
});

test('Forever-new zones already have their bind-point inns in the shipped data', () => {
	const out = run(`
		assert(loadfile("addon/Polestar/Nav/TravelData.lua"))("Polestar", Polestar)
		local r = {}
		for _, name in ipairs({ "Powderfuse Port", "Rog'mar", "Farholde Keep", "Shen'dar Village", "Valanaar", "Summit of Eternity" }) do
			local inn = assert(N.FindInn(nil, name), name)
			r[name] = { map = inn.map, x = inn.x, y = inn.y, npc = inn.npc, area = inn.area }
		end
		emit(r)`);
	for (const name of ['Powderfuse Port', "Rog'mar", 'Farholde Keep']) assert.equal(out[name].map, 2548);
	for (const name of ["Shen'dar Village", 'Valanaar']) assert.equal(out[name].map, 2521);
	assert.equal(out['Summit of Eternity'].map, 2482);
	for (const inn of Object.values(out)) {
		assert.ok(inn.x > 0 && inn.x < 100 && inn.y > 0 && inn.y < 100);
		assert.ok(inn.npc > 0 && inn.area > 0);
	}
});
