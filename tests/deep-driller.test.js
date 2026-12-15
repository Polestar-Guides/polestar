'use strict';
// Deep Driller by hologramm0220, one of the flight games in Polestar_Arcade (games/driller; Maps/Arcade.lua opens
// it): loaded with the folder on the first /polestar drill, played with its keys (drilling down, the station's
// shop, the items, pause, starting over), put away with its run saved by a fight and by a landing, offered by
// the flight card and the settings' picker, and every text it shows translated in each of Polestar's languages.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { findLua } = require('../tools/lib/lua');

const ROOT = path.join(__dirname, '..');
const DRILLER = path.join(ROOT, 'addon/Polestar_Arcade/games/driller');
const skip = (() => {
	if (!fs.existsSync(path.join(DRILLER, 'Driller.lua'))) return 'no Polestar_Arcade submodule with Deep Driller';
	try {
		findLua();
		return false;
	} catch {
		return 'no Lua 5.1';
	}
})();
const login = { addons: ['Polestar'], stubs: ['stub_world.lua'], login: true };
// Polestar_Arcade in the AddOns list, loadable on demand, as the client gives it.
const ARCADE = 'stub.addons[#stub.addons + 1] = { name = "Polestar_Arcade", reason = "DEMAND_LOADED" }';
// A key held for `seconds` on the game's window, then let go.
const HOLD = `
local function hold(key, seconds)
	local f = PolestarDrillerFrame
	f.scripts.OnKeyDown(f, key)
	stub.advance(seconds)
	f.scripts.OnKeyUp(f, key)
end
local function press(key)
	local f = PolestarDrillerFrame
	stub.advance(0.25) -- a toggle takes one press every 0.2 s
	f.scripts.OnKeyDown(f, key)
	f.scripts.OnKeyUp(f, key)
end`;

test('Deep Driller loads with Polestar_Arcade on the first /polestar drill and opens its window', { skip }, () => {
	const { emitted } = runAddon({
		...login,
		script: `${ARCADE}
local before = PolestarDrillerAPI == nil and not C_AddOns.IsAddOnLoaded("Polestar_Arcade")
Polestar.RunCommand("drill")
emit({ before = before, loaded = C_AddOns.IsAddOnLoaded("Polestar_Arcade"), active = Polestar.Arcade.Active(),
  shown = PolestarDrillerAPI.IsOpen() and PolestarDrillerFrame:IsShown(), run = PolestarDriller.Run() ~= nil })`,
	});
	assert.deepEqual(emitted, [{ before: true, loaded: true, active: 'driller', shown: true, run: true }]);
});

test('Deep Driller plays: it drills down, comes back up, sells at the station, buys, pauses and starts over', { skip }, () => {
	runAddon({
		...login,
		script: `${ARCADE}${HOLD}
Polestar.RunCommand("drill")
local D = PolestarDriller
local r = D.Run()
local y0, fuel0 = r.y, r.fuel
assert(D.AtStation(), "a new claim starts on the station's pad")
hold("RIGHT", 1.2) -- off the pad, onto the ground
hold("DOWN", 3)
assert(D.Run().y > y0 + 2, "holding Down did not drill into the ground: " .. tostring(D.Run().y) .. " from " .. tostring(y0))
assert(D.Run().fuel < fuel0, "drilling burnt no fuel")
hold("LEFT", 0.6)
hold("RIGHT", 0.6)
hold("UP", 6)
stub.advance(2)
-- At the station: the shop opens with E and sells the cargo.
press("E")
local shop = D.Run().shop
if shop then
	press("E")
	assert(not D.Run().shop, "E did not close the station")
end
-- The items' keys and the pause toggle.
press("1"); press("2"); press("3"); press("4")
press("P")
assert(D.Run().paused, "P did not pause")
stub.advance(1)
press("P")
assert(not D.Run().paused, "P did not resume")
-- A key the game does not use goes on to WoW (Enter opens the chat); the game's own keys stay with it.
local propagate
PolestarDrillerFrame.SetPropagateKeyboardInput = function(_, on) propagate = on end
PolestarDrillerFrame.scripts.OnKeyDown(PolestarDrillerFrame, "ENTER")
assert(propagate == true, "Enter did not go on to the chat")
PolestarDrillerFrame.scripts.OnKeyDown(PolestarDrillerFrame, "LEFT")
PolestarDrillerFrame.scripts.OnKeyUp(PolestarDrillerFrame, "LEFT")
assert(propagate == false, "the game's own key went on to WoW")
-- Ctrl + wheel changes the window's size, and keeps it within its bounds.
IsControlKeyDown = function() return true end
for _ = 1, 40 do PolestarDrillerFrame.scripts.OnMouseWheel(PolestarDrillerFrame, 1) end
local big = PolestarDrillerAPI.Scale()
for _ = 1, 40 do PolestarDrillerFrame.scripts.OnMouseWheel(PolestarDrillerFrame, -1) end
local small = PolestarDrillerAPI.Scale()
IsControlKeyDown = function() return false end
assert(big == 2.5 and small == 0.8, "the window size left its bounds: " .. big .. ", " .. small)
-- Start over asks first, then starts a new claim.
local restart = PolestarDrillerFrame.Restart
local before = D.Run()
restart.scripts.OnClick(restart)
assert(D.Run() == before, "Start over did not ask first")
restart.scripts.OnClick(restart)
assert(D.Run() ~= before and D.Run().money == 50 and D.AtStation() and not D.Run().paused, "Start over did not start a new claim")
stub.advance(2)
assert(Polestar.Arcade.PutAway() and not PolestarDrillerFrame:IsShown(), "the run was not put away")
assert(Polestar_DrillerDB and Polestar_DrillerDB.run, "the run was not saved")`,
	});
});

test('Deep Driller can be won: the Ember Heart comes back after a wreck, and selling it at the station wins', { skip }, () => {
	runAddon({
		...login,
		script: `${ARCADE}${HOLD}
Polestar.RunCommand("drill")
local D, T = PolestarDriller, PolestarDriller.T
local r, g = D.Run(), D.Grid()
-- Find the heart, and put the driller in the cell over the one above it, with the best drill.
local hx, hy
for y = 0, #g do for x = 0, #g[y] do if g[y][x] == T.CORE then hx, hy = x, y end end end
assert(hx, "no Ember Heart in the claim")
r.levels.drill, r.fuel, r.hull = 6, 80, 1
g[hy - 2][hx] = T.AIR
local under = g[hy + 1][hx] -- lava: the test stops on the heart, not in it
g[hy + 1][hx] = T.GRANITE
r.x, r.y, r.vx, r.vy = hx + (1 - D.SIZE) / 2, hy - 1 - D.SIZE, 0, 0
local function digToHeart()
	local f = PolestarDrillerFrame
	f.scripts.OnKeyDown(f, "DOWN")
	for _ = 1, 100 do
		stub.advance(0.1)
		if D.Run().cargo[T.CORE] then break end
	end
	f.scripts.OnKeyUp(f, "DOWN")
	stub.advance(0.3)
end
digToHeart()
assert(r.cargo[T.CORE] == 1 and g[hy][hx] == T.AIR, ("drilling down did not take the heart: at %.2f,%.2f heart %d,%d below %s fuel %.1f hull %s paused %s"):format(D.Run().x, D.Run().y, hx, hy, tostring(g[hy-1][hx]), D.Run().fuel, tostring(D.Run().hull), tostring(D.Run().paused)))
-- Into the lava beside it with a hull of 1: wrecked, the cargo lost, the heart back where it lay.
hold(hx > 4 and "LEFT" or "RIGHT", 4)
r = D.Run()
assert(not r.cargo[T.CORE] and g[hy][hx] == T.CORE and r.y < D.SKY, ("a wreck lost the Ember Heart for good: core %s cell %s at %.2f,%.2f hull %s side %s"):format(tostring(r.cargo[T.CORE]), tostring(g[hy][hx]), r.x, r.y, tostring(r.hull), tostring(g[hy][hx-1])))
-- Taken again and brought up with a recall rune: sold at the station, the claim is won.
r.hull, r.fuel, r.items.recall = 100, 80, 1
r.x, r.y, r.vx, r.vy = hx + (1 - D.SIZE) / 2, hy - 1 - D.SIZE, 0, 0
g[hy - 1][hx] = T.AIR
digToHeart()
assert(r.cargo[T.CORE] == 1, "the heart was not taken again")
press("1")
assert(D.AtStation(), "the recall rune did not bring the driller home")
press("E")
assert(r.shop, "E at the station did not open it")
local sell
local function find(fr)
	for _, c in ipairs(fr.children) do
		if c.scripts.OnClick and c:IsVisible() then
			for _, t in ipairs(c.regions) do
				if t.kind == "FontString" and (t:GetText() or ""):find("^Sell ore") then sell = c end
			end
		end
		find(c)
	end
end
find(PolestarDrillerFrame)
assert(sell, "no Sell button in the station")
local money = r.money
sell.scripts.OnClick(sell, "LeftButton")
stub.advance(0.2)
assert(r.money >= money + 40000 and not r.cargo[T.CORE], "selling did not pay for the heart")
local won = false
local function said(fr)
	for _, t in ipairs(fr.regions) do
		if t.kind == "FontString" and (t:GetText() or ""):find("You have conquered the deep", 1, true) then won = true end
	end
	for _, c in ipairs(fr.children) do said(c) end
end
said(PolestarDrillerFrame)
assert(won, "the station did not say the claim is won")`,
	});
});

test('a fight on the ground saves, pauses and closes Deep Driller, and it opens again after', { skip }, () => {
	const { emitted } = runAddon({
		...login,
		script: `${ARCADE}
Polestar.RunCommand("drill")
local open = PolestarDrillerAPI.IsOpen()
stub.inCombat = true
stub.fire("PLAYER_REGEN_DISABLED")
local fight = { open = PolestarDrillerAPI.IsOpen(), paused = PolestarDriller.Run().paused }
local said = 0
for _, line in ipairs(stub.messages) do
  if line:find("Deep Driller is saved and paused for the fight: type /polestar drill to continue.", 1, true) then said = said + 1 end
end
Polestar.RunCommand("drill")
local inFight = PolestarDrillerAPI.IsOpen()
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
Polestar.RunCommand("drill")
emit({ open = open, fight = fight, said = said, inFight = inFight, again = PolestarDrillerAPI.IsOpen() })`,
	});
	assert.deepEqual(emitted, [{ open: true, fight: { open: false, paused: true }, said: 1, inFight: false, again: true }]);
});

test('Deep Driller opened on a flight is put away on landing, and another game puts it away', { skip }, () => {
	runAddon({
		...login,
		script: `${ARCADE}
Polestar.Set("maps.flightTimer", false)
stub.world.onTaxi = true
stub.fire("PLAYER_CONTROL_LOST")
stub.advance(0.6)
Polestar.RunCommand("drill")
stub.advance(0.6)
assert(Polestar.Arcade.IsOpen("driller"), "Deep Driller did not stay open on a flight")
Polestar.RunCommand("tetris")
assert(Polestar.Arcade.Active() == "tetris" and not PolestarDrillerAPI.IsOpen(), "Tetris did not put Deep Driller away")
Polestar.RunCommand("drill")
assert(Polestar.Arcade.Active() == "driller" and not PolestarTetrisAPI.IsOpen(), "Deep Driller did not put Tetris away")

stub.world.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(0.6)
assert(not Polestar.Arcade.IsOpen("driller"), "Deep Driller stayed open after landing")
assert(PolestarDriller.Run().paused, "the landing did not pause the run")
local said = false
for _, line in ipairs(stub.messages) do
	if line:find("Landed. Deep Driller is saved and paused: type /polestar drill to continue.", 1, true) then said = true end
end
assert(said, "the landing did not say how to go on")`,
	});
});

test('Deep Driller is a game the flight card and the guide menu offer once picked', { skip }, () => {
	const { emitted } = runAddon({
		...login,
		script: `${ARCADE}
Polestar.Set("arcade.game", "driller")
local A = Polestar.Arcade
local ids = {}
for _, g in ipairs(A.Games()) do ids[#ids + 1] = g.id end
emit({ ids = table.concat(ids, ","), choice = A.Choice() and A.Choice().id, menu = A.MenuGame() and A.MenuGame().play,
  available = A.Available("driller") })`,
	});
	assert.deepEqual(emitted, [{ ids: 'freedoom,skyjewels,tetris,driller', choice: 'driller', menu: 'Play Deep Driller', available: true }]);
});

test('every text Deep Driller shows is translated in each of Polestar\'s languages', { skip }, () => {
	const source = ['Driller.lua', 'DrillerEngine.lua'].map((f) => fs.readFileSync(path.join(DRILLER, f), 'utf8')).join('\n')
		+ fs.readFileSync(path.join(ROOT, 'addon/Polestar/Maps/Arcade.lua'), 'utf8').split('\n').filter((l) => l.includes('Deep Driller')).join('\n')
		+ fs.readFileSync(path.join(ROOT, 'addon/Polestar_Options/Maps/Options.lua'), 'utf8').split('\n').filter((l) => /Deep Driller/.test(l)).join('\n')
		+ fs.readFileSync(path.join(ROOT, 'addon/Polestar_Options/UI/Options.lua'), 'utf8').split('\n').filter((l) => /Deep Driller/.test(l)).join('\n');
	const keys = new Set([...source.matchAll(/L\["((?:[^"\\]|\\.)*)"\]/g)].map((m) => m[1]));
	assert.ok(keys.size > 60, `found only ${keys.size} texts`);
	const locales = fs.readdirSync(path.join(ROOT, 'addon')).filter((d) => /^Polestar_[a-z]{2}[A-Z]{2}$/.test(d));
	assert.equal(locales.length, 10);
	for (const dir of locales) {
		const file = fs.readFileSync(path.join(ROOT, 'addon', dir, 'Interface.lua'), 'utf8');
		const have = new Set([...file.matchAll(/^L\["((?:[^"\\]|\\.)*)"\] = "/gm)].map((m) => m[1]));
		const missing = [...keys].filter((k) => !have.has(k));
		assert.deepEqual(missing, [], `${dir} lacks Deep Driller texts`);
	}
});

test('the flight card shows every game\'s credit, Deep Driller\'s too, on a second line rather than cut off', { skip }, () => {
	const { emitted } = runAddon({
		...login,
		script: `${ARCADE}
local A = Polestar.Arcade
A.ShowCard("ask")
local by = A.Card().Ask.By
emit({ wraps = by.wordWrap == true, text = by:GetText() })`,
	});
	assert.equal(emitted[0].wraps, true, 'the credits line does not wrap');
	assert.match(emitted[0].text, /Deep Driller by hologramm0220$/);
});
