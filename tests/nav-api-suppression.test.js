'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(script, files = []) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml', ...files] }],
		login: true,
		script: `local N, API, nav = Polestar.Nav, Polestar.Nav.API, stub.nav
local function label() local t = N.GetTarget(); return t and t.label or false end
local function wp(label, step)
	nav.setWaypoint({ map = 9000, x = 50, y = 50, label = label, stepIndex = step, goalIndex = 1, kind = "goto", r = 8 })
end
wp("First", 1)
${script}`,
	}).emitted[0];
}

test('suppression is owner-specific and retains changing Engine waypoints (#2713)', () => {
	const out = run(`
local r = { original = label(), available = type(API.SuppressEngine) == "function" }
if API.SuppressEngine then
	r.a = API.SuppressEngine("A", true)
	r.hidden = label()
	r.b = API.SuppressEngine("B", true)
	wp("Second", 2)
	r.stillHidden = label()
	API.SuppressEngine("A", false)
	r.oneLeft = label()
	API.SuppressEngine("B", false)
	r.back = label()
	r.invalid = API.SuppressEngine("", true)
end
emit(r)`);
	assert.deepEqual(out, { original: 'First', available: true, a: true, hidden: false, b: true,
		stillHidden: false, oneLeft: false, back: 'Second', invalid: false });
});

test('overrides and holds still work and an owner can cancel beneath a hold', () => {
	const out = run(`
local r = {}
if API.SuppressEngine then API.SuppressEngine("A", true) end
API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
r.override = label()
N.Hold(9000, 70, 50, "Corpse")
r.hold = label()
r.other = API.Cancel("Someone")
r.cancel = API.Cancel("Helper")
r.stillHeld = label()
N.Unhold()
r.after = label()
if API.SuppressEngine then API.SuppressEngine("A", false) end
r.back = label()
emit(r)`);
	assert.deepEqual(out, { override: 'Camp', hold: 'Corpse', other: false, cancel: true, stillHeld: 'Corpse',
		after: false, back: 'First' });
});

test('an override set beneath a hold returns, but a replaced override does not belong to the old owner', () => {
	const out = run(`
API.SuppressEngine("A", true)
N.HoldNothing()
API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
local r = { held = label() }
N.Unhold()
r.released = label()
N.SetTarget(9000, 25, 75, "Replacement")
N.Hold(9000, 70, 50, "Corpse")
r.stale = API.Cancel("Helper")
N.Unhold()
r.replaced = label()
N.ReleaseTarget()
r.hidden = label()
API.SuppressEngine("A", false)
r.restored = label()
emit(r)`);
	assert.deepEqual(out, { held: false, released: 'Camp', stale: false, replaced: 'Replacement',
		hidden: false, restored: 'First' });
});

test('the bug report names the owners suppressing the Engine waypoint in order', () => {
	const out = run(`
Polestar.Compat = nav.Compat
local function arrowLine()
	local details = Polestar.UI.Report.Details()
	for i, kind in ipairs(details.kinds) do
		if kind == "arrow" then return details.lines[i] end
	end
end
API.SuppressEngine("Zebra", true)
API.SuppressEngine("Alpha", true)
local r = { both = arrowLine() }
API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
r.override = arrowLine()
API.Cancel("Helper")
API.SuppressEngine("Alpha", false)
r.oneLeft = arrowLine()
N.HoldNothing()
r.held = arrowLine()
N.Unhold()
Polestar.SetPaused(true)
r.paused = arrowLine()
Polestar.SetPaused(false)
nav.setWaypoint(nil)
r.empty = arrowLine()
wp("First", 1)
N.ClearTarget()
r.dismissed = arrowLine()
wp("Second", 2)
r.newWaypoint = arrowLine()
API.SuppressEngine("Zebra", false)
r.restored = arrowLine()
emit(r)`, ['Core/Compat.lua', 'UI/UI.lua', 'UI/Report.lua']);
	assert.equal(out.both, 'Arrow: kept off by Alpha, Zebra');
	assert.match(out.override, /^Arrow: Camp/);
	assert.equal(out.oneLeft, 'Arrow: kept off by Zebra');
	assert.equal(out.held, 'Arrow: none');
	assert.equal(out.paused, 'Arrow: none');
	assert.equal(out.empty, 'Arrow: none');
	assert.equal(out.dismissed, 'Arrow: none');
	assert.equal(out.newWaypoint, 'Arrow: kept off by Zebra');
	assert.match(out.restored, /^Arrow: Second/);
});
