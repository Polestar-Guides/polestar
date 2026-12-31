'use strict';
// Party chat lines for the quests you accept and turn in (Quests/PartyChat.lua, party.chatQuests): several close
// together share a line, turn-ins first; each is said once per party; never solo, in a raid, in lite mode or off.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const run = (script, join = true) => runAddon({
	stubs: ['stub_world.lua', 'stub_party.lua'],
	addons: ['Polestar'],
	script: `
local w, p = stub.world, stub.party
w.titles[7], w.titles[15], w.titles[60] = "Kobold Camp", "Echo Ridge", "Kobold Candles"
w.accept(7, { { text = "Kobold Vermin slain: 0/10", numRequired = 10 } })
stub.login()
stub.advance(1)
${join ? 'p.join("Ana")' : ''}
stub.advance(10)
local TASK = { { text = "Large Candle: 0/8", numRequired = 8 } }
-- The lines, their links as "[title]".
local function said()
	local out = {}
	for _, l in ipairs(p.chat) do out[#out + 1] = (l.text:gsub("|c%x+|Hquest:%d+:0|h(%[.-%])|h|r", "%1")) end
	return out
end
${script}`,
}).emitted[0];

test('a quest accepted, and one turned in, each say a party line; joining says nothing of the log', () => {
	assert.deepEqual(run(`
local before = #said()
w.accept(60, TASK)
stub.advance(4)
w.turnIn(60)
stub.advance(4)
emit({ before, said(), p.chat[1].chatType })`), [0, ['{rt1} Polestar: accepted [Kobold Candles]', '{rt1} Polestar: turned in “Kobold Candles”'], 'PARTY']);
});

test('quests close together share a line, turn-ins first', () => {
	assert.deepEqual(run(`
w.accept(15, TASK)
stub.advance(0.2)
w.turnIn(7)
w.accept(60, TASK)
stub.advance(6)
emit(said())`), ['{rt1} Polestar: turned in “Kobold Camp”', '{rt1} Polestar: accepted [Echo Ridge], [Kobold Candles]']);
});

test('the first line goes out within a second; quests taken while it does share the next, none lost', () => {
	const out = run(`
w.accept(101, TASK)
stub.advance(0.7)
local first = #p.chat
for q = 102, 110 do w.accept(q, TASK); stub.advance(0.6) end
stub.advance(15)
local all = ""
for _, l in ipairs(p.chat) do all = all .. l.text end
local missing = 0
for q = 101, 110 do if not all:find("Hquest:" .. q .. ":", 1, true) then missing = missing + 1 end end
emit({ first = first, missing = missing, lines = #p.chat })`);
	assert.equal(out.first, 1);
	assert.equal(out.missing, 0);
	assert.ok(out.lines <= 6, `${out.lines} lines`);
});

test('many quests split over lines the chat can carry, none lost', () => {
	const out = run(`
for q = 101, 112 do w.accept(q, TASK, "A Quest With Quite A Long Title " .. q) end
stub.advance(20)
local longest, all = 0, ""
for _, l in ipairs(p.chat) do longest = math.max(longest, #l.text); all = all .. l.text end
local missing = 0
for q = 101, 112 do if not all:find("Hquest:" .. q .. ":", 1, true) then missing = missing + 1 end end
emit({ longest = longest, missing = missing, lines = #p.chat })`);
	assert.ok(out.longest <= 255, `longest ${out.longest}`);
	assert.equal(out.missing, 0, `${out.lines} lines`);
});

test('dropped at once says nothing; an abandon says nothing; a repeatable hand-in is said once', () => {
	assert.deepEqual(run(`
w.accept(60, TASK); w.abandon(60)
stub.advance(5)
w.abandon(7)
stub.advance(5)
w.repeatable[15] = true
for _ = 1, 3 do w.accept(15, TASK); stub.advance(10); w.turnIn(15); stub.advance(10) end
emit(said())`), ['{rt1} Polestar: accepted [Echo Ridge]', '{rt1} Polestar: turned in “Echo Ridge”']);
});

test('a quest abandoned and taken again is said again, every time; the abandon itself says nothing', () => {
	assert.deepEqual(run(`
for _ = 1, 3 do w.accept(60, TASK); stub.advance(5); w.abandon(60); stub.advance(5) end
emit(said())`), Array(3).fill('{rt1} Polestar: accepted [Kobold Candles]'));
});

test('nothing solo, in a raid, with the setting off, or in lite mode', () => {
	const act = 'w.accept(60, TASK) w.turnIn(60) stub.advance(8) emit(#p.chat)';
	assert.equal(run(act, false), 0, 'solo');
	assert.equal(run(`p.raid(true) stub.advance(1) ${act}`), 0, 'raid');
	assert.equal(run(`Polestar.Set("party.chatQuests", false) ${act}`), 0, 'off');
	assert.equal(run(`Polestar.Set("ui.mode", "lite") stub.advance(1) ${act}`), 0, 'lite');
	assert.equal(run(`Polestar.Set("party.chat", false) Polestar.Set("party.chatLoot", false) ${act}`), 1, 'on alone');
});
