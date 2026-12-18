'use strict';
// The watch list (rares.watch). A creature the player put on it always has a row in the target list, after the
// step's mobs (QoL/Buttons.lua, TargetNames), green while a nameplate, the target or the mouseover shows it. No rare
// card, no history; a short alert when one comes into sight (Rares/Watch.lua). Ways on: /polestar watch, the target's
// menu, Shift-right-click on a row, the Watch list tab, and the offer after a few kills.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Lookup/Lookup.xml', 'UI/UI.xml', 'Rares/Rares.xml'];

function run(script, saved = 'PolestarDB = { schema = 1 }') {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_rares.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		saved: { Polestar: saved },
		login: true,
		script: `local R = Polestar.Rares\nlocal S = stub.rares\nlocal fired = {}\nPolestar.GuideShown = function() return true end
Polestar.On("RARE_SPOTTED", function(a) fired[#fired + 1] = a end)\n${script}`,
	}).emitted;
}

test('a normal mob is in range for the target list only once it is on the watch list: no card, not on the rare button', () => {
	const [out] = run(`
S.unit("nameplate1", { npc = 1234, name = "Mottled Boar", level = 5, class = "normal" })
local before = R.Detect.Unit("nameplate1", "nameplate")
R.Watch(R.WatchKey(1234), "Mottled Boar")
S.unit("nameplate2", { npc = 1234, name = "Mottled Boar", level = 5, class = "normal", guid = "Creature-0-1-0-1-1234-0000AAA2" })
local after = R.Detect.Unit("nameplate2", "nameplate")
local w = R.NearbyWatched()
local h = 0
for _ in pairs(R.History()) do h = h + 1 end
emit({ before = before or false, after = after or false, n = #fired, near = w[1] and w[1].name or false, id = w[1] and w[1].id or false,
	rareButton = R.Nearby()[1] or false, history = h })`);
	assert.deepEqual(out, { before: false, after: 'watch', n: 0, near: 'Mottled Boar', id: 1234, rareButton: false, history: 0 });
});

test('by name, any case; friendly ones too; off the list it is quiet again', () => {
	const [out] = run(`
R.Watch(R.WatchKey(nil, "Innkeeper Gryshka"), "Innkeeper Gryshka")
S.unit("target", { npc = 6929, name = "innkeeper gryshka", class = "normal", friendly = true })
local a = R.Detect.Unit("target", "target")
local list = R.WatchList()
R.Watch(list[1].key, nil)
S.unit("mouseover", { npc = 6929, name = "Innkeeper Gryshka", class = "normal", friendly = true, guid = "Creature-0-1-0-1-6929-0000BBB2" })
local b = R.Detect.Unit("mouseover", "mouseover")
emit({ a = a or false, n = #list, name = list[1].name, b = b or false, empty = PolestarDB.settings and PolestarDB.settings.rares and PolestarDB.settings.rares.watch or false })`);
	assert.equal(out.a, 'watch');
	assert.equal(out.n, 1);
	assert.equal(out.name, 'Innkeeper Gryshka');
	assert.equal(out.b, false);
});

test('/polestar watch adds the target, and again takes it off', () => {
	const [out] = run(`
S.unit("target", { npc = 4321, name = "Kolkar Bloodcharger", level = 14, class = "normal" })
Polestar.RunCommand("watch")
local on = R.Watched(4321)
local n1 = #fired
Polestar.RunCommand("watch")
emit({ on = on, n1 = n1, off = R.Watched(4321) })`);
	assert.deepEqual(out, { on: true, n1: 0, off: false });
});

test('a rare still alerts as before, also when it is on the watch list, and the faction leaders stay out', () => {
	const [out] = run(`
R.Watch(R.WatchKey(61), "Thuros Lightfingers")
S.unit("nameplate1", { npc = 61, name = "Thuros Lightfingers", level = 11, class = "rare" })
local a = R.Detect.Unit("nameplate1", "nameplate")
local d = R.Decide({ source = "target", kind = "rare", id = 4949, name = "Thrall", classification = "elite" }, R.Context())
emit({ a = a or false, d = d, kind = fired[1] and R.KindText(fired[1].kind, fired[1].elite) or false })`);
	assert.deepEqual(out, { a: 'alert', d: 'skip', kind: 'Rare' });
});

const QOL = { name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] };

test('the target list always names the watched creatures after the step mobs, with room made for them', () => {
	const [plain, withWatch, info] = runAddon({
		stubs: ['stub_qol.lua'], addons: [QOL], before: 'SLASH_PING1 = "/ping"\n', login: true,
		script: `
local B, q = Polestar.QoL.Buttons, stub.qol
local list = {}
Polestar.Rares = { WatchList = function() return list end }
q.step({ { t = "kill", target = "Razormane Thornweaver" } })
emit(B.TargetNames(nil, nil, true, true))
list = { { name = "Mottled Boar", id = 1234 }, { name = "Razormane Thornweaver", id = 3268 } }
emit(B.TargetNames(nil, nil, true, true, nil, true))
local i = B.TargetInfo("Mottled Boar")
emit({ npc = i and i.npc or false })
`,
	}).emitted;
	assert.deepEqual(plain, ['Razormane Thornweaver']);
	assert.deepEqual(withWatch, ['Razormane Thornweaver', 'Mottled Boar']);
	assert.deepEqual(info, { npc: 1234 });
});

test('with no guide step the watched creatures are the whole target list', () => {
	const [none, noStep, noGuide] = runAddon({
		stubs: ['stub_qol.lua'], addons: [QOL], before: 'SLASH_PING1 = "/ping"\n', login: true,
		script: `
local B, q = Polestar.QoL.Buttons, stub.qol
local list = {}
Polestar.Rares = { WatchList = function() return list end }
emit(B.TargetNames(false, nil, true, true, nil, true))
list = { { name = "Sea Spray", id = 6152 } }
emit(B.TargetNames(false, nil, true, true, nil, true))
q.step({ { t = "kill", target = "Razormane Thornweaver" } })
emit(B.TargetNames(false, nil, true, true, nil, true))
`,
	}).emitted;
	assert.equal(Object.keys(none).length, 0);
	assert.deepEqual(noStep, ['Sea Spray']);
	assert.deepEqual(noGuide, ['Sea Spray']);
});

test('a watched creature newly in sight says so once, then stays quiet for the cooldown', () => {
	const [out] = run(`
stub.messages = {}
R.Watch(R.WatchKey(1234), "Mottled Boar")
S.unit("nameplate1", { npc = 1234, name = "Mottled Boar", level = 5, class = "normal" })
R.Detect.Unit("nameplate1", "nameplate")
local first = #stub.messages
S.unit("nameplate2", { npc = 1234, name = "Mottled Boar", level = 5, class = "normal", guid = "Creature-0-1-0-1-1234-0000AAA2" })
R.Detect.Unit("nameplate2", "nameplate")
local again = R.WatchAlert({ id = 1234, name = "Mottled Boar" })
R.WatchReset()
Polestar.Set("rares.watchAlert", false)
local off = R.WatchAlert({ id = 1234, name = "Mottled Boar" })
emit({ first = first, line = stub.messages[1] or false, again = again, off = off })`);
	assert.equal(out.first, 1);
	assert.match(out.line, /Watch list: Mottled Boar is close\./);
	assert.equal(out.again, false);
	assert.equal(out.off, false);
});

test('three kills of one creature in a minute ask to watch it; Watch it puts it on the list', () => {
	const [out] = run(`
local W = Polestar.Widgets
local a = R.CountKill(3099, "Dire Mottled Boar", 10)
local b = R.CountKill(3099, "Dire Mottled Boar", 30)
local shownEarly = W.ModalShown()
local c = R.CountKill(3099, "Dire Mottled Boar", 65)
local shown = W.ModalShown()
local text = _G.PolestarModal.Box.Text and _G.PolestarModal.Box.Text:GetText() or ""
_G.PolestarModal.Box.Action:Click()
local again = R.CountKill(3099, "Dire Mottled Boar", 70)
emit({ a = a, b = b, c = c, shownEarly = shownEarly, shown = shown, watched = R.Watched(3099), again = again })`);
	assert.deepEqual(out, { a: false, b: false, c: true, shownEarly: false, shown: true, watched: true, again: false });
});

test('kills spread over more than a minute do not ask; Never for this one is kept', () => {
	const [out] = run(`
local W = Polestar.Widgets
R.CountKill(3100, "Plainstrider", 0)
R.CountKill(3100, "Plainstrider", 50)
local slow = R.CountKill(3100, "Plainstrider", 100)
R.CountKill(3100, "Plainstrider", 101)
local asked = W.ModalShown()
_G.PolestarModal.Box.Alt:Click()
R.WatchReset()
R.CountKill(3100, "Plainstrider", 200)
R.CountKill(3100, "Plainstrider", 201)
local never = R.CountKill(3100, "Plainstrider", 202)
emit({ slow = slow, asked = asked, never = never, watched = R.Watched(3100), saved = Polestar.Get("rares.watchNever") })`);
	assert.equal(out.slow, false);
	assert.equal(out.asked, true);
	assert.equal(out.never, false);
	assert.equal(out.watched, false);
	assert.deepEqual(out.saved, { 'id:3100': true });
});

test('a creature the target list already names is never offered, nor one in a fight until it ends', () => {
	const [out] = run(`
local W = Polestar.Widgets
Polestar.QoL = Polestar.QoL or {}
Polestar.QoL.Buttons = Polestar.QoL.Buttons or {}
local had = Polestar.QoL.Buttons.InTargetList
Polestar.QoL.Buttons.InTargetList = function(name) return name == "Kobold Vermin" end
for t = 1, 3 do R.CountKill(6, "Kobold Vermin", t) end
local listed = W.ModalShown()
Polestar.QoL.Buttons.InTargetList = had
local fight = true
local was = Polestar.Compat.InCombat
Polestar.Compat.InCombat = function() return fight end
for t = 1, 3 do R.CountKill(257, "Kobold Worker", t) end
local during = W.ModalShown()
fight = false
stub.fire("PLAYER_REGEN_ENABLED")
stub.advance(2)
local after = W.ModalShown()
Polestar.Compat.InCombat = was
emit({ listed = listed, during = during, after = after })`);
	assert.deepEqual(out, { listed: false, during: false, after: true });
});

test('a dead target that was the player\'s counts once; one tapped by others never', () => {
	const [out] = run(`
local n = 0
local count = R.CountKill
R.CountKill = function(...) n = n + 1 return count(...) end
S.unit("target", { npc = 300, name = "Young Wolf", dead = true, guid = "Creature-0-1-0-1-300-0000F001" })
R.WatchOnTarget()
R.WatchOnTarget()
UnitIsTapDenied = function() return true end
S.unit("target", { npc = 300, name = "Young Wolf", dead = true, guid = "Creature-0-1-0-1-300-0000F002" })
R.WatchOnTarget()
UnitIsTapDenied = function() return false end
S.unit("target", { npc = 300, name = "Young Wolf", guid = "Creature-0-1-0-1-300-0000F003" })
R.WatchOnTarget()
emit({ n = n })`);
	assert.deepEqual(out, { n: 1 });
});

test('the target\'s menu adds it to the target list and takes it off; not for a player', () => {
	const [out] = run(`
local function menu(unit)
	local root = { items = {} }
	function root:CreateDivider() self.items[#self.items + 1] = "-" end
	function root:CreateButton(text, fn) self.items[#self.items + 1] = text; self.fn = fn end
	R.AddUnitMenu(nil, root, { unit = unit })
	return root
end
S.unit("target", { npc = 4321, name = "Kolkar Bloodcharger", level = 14, class = "normal" })
local m1 = menu("target")
m1.fn()
local on = R.Watched(4321)
local m2 = menu("target")
m2.fn()
S.unit("target", { name = "Somebody", player = true, guid = "Player-1-0000AAAA" })
local m3 = menu("target")
emit({ m1 = m1.items, on = on, m2 = m2.items, off = R.Watched(4321), m3 = #m3.items })`);
	assert.deepEqual(out.m1, ['-', 'Add to the target list (Polestar)']);
	assert.equal(out.on, true);
	assert.deepEqual(out.m2, ['-', 'Take off the target list (Polestar)']);
	assert.equal(out.off, false);
	assert.equal(out.m3, 0);
});

test('Rares has a Watch list tab with the list and its count', () => {
	const [out] = run(`
R.Watch(R.WatchKey(1234), "Mottled Boar")
R.Watch(R.WatchKey(nil, "Bristleback Shaman"), "Bristleback Shaman")
local RV = Polestar.UI.RaresSection
local nav = RV.Nav()
local watch
for _, e in ipairs(nav) do if e.key == "watch" then watch = e end end
Polestar.Fire("SHOW_RARES", "watch")
local shown = RV.Shown()
emit({ count = watch and watch.count or false, tab = shown.tab, list = shown.list, name = shown.name or false })`);
	assert.deepEqual(out, { count: 2, tab: 'watch', list: 2, name: 'Bristleback Shaman' });
});
