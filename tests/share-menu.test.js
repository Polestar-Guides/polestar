'use strict';
// Sharing from a guide line's right-click menu (Quests/ShareMenu.lua): the quest's link in chat,
// the game's own share to the party, and the step's words with its place in the chat box, never sent by itself.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const run = (script) => runAddon({
	stubs: ['stub_world.lua', 'stub_party.lua', 'stub_groupfinder.lua'], addons: ['Polestar'], login: true,
	script: `
local w, party = stub.world, stub.party
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48.5, 42.5)
w.accept(7, { { text = "Kobold Vermin slain: 3/10", type = "monster", required = 10, fulfilled = 3 } }, "Kobold Camp Cleanup")
stub.advance(1)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/kobolds", pack = "test", title = "Kobolds", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Kobolds", goals = { { t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", npc = 6, count = 10, map = 1429, x = 47, y = 35 } } },
} })
Polestar.Engine.SetGuide("test/kobolds")
Polestar.Set("ui.shown", true)
stub.advance(8)
local GF = Polestar.UI.GuideFrame
GF.Layout(); GF.Render(); stub.advance(1)
local typed, inserted, chatOpen = {}, {}, false
ChatFrameUtil.InsertLink = function(t) if not chatOpen then return false end inserted[#inserted + 1] = t; return true end
ChatFrameUtil.OpenChat = function(t) typed[#typed + 1] = t end
local row
for _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal and r.psGoal.t == "kill" then row = r end end
assert(row, "no kill row")
local function open()
	stub.RunScript(row, "OnClick", "RightButton")
	local out = {}
	for _, m in ipairs(PolestarMenu.rows) do if m:IsShown() and m.psItem and m.psItem.text then out[#out + 1] = m end end
	return out
end
local function find(words)
	for _, m in ipairs(open()) do if m.psItem.text:find(words, 1, true) then return m end end
end
local function pick(words) local m = assert(find(words), "no row: " .. words); m:Click() end
${script}`,
}).emitted[0];

const LINK = '|cffffff00|Hquest:7:0|h[Kobold Camp Cleanup]|h|r';

test('a quest line offers the three rows; solo the party share is greyed and says why', () => {
	const out = run(`
local texts = {}
for _, m in ipairs(open()) do texts[#texts + 1] = m.psItem.text end
local s = find("Share with your party").psItem
s = { off = s.disabled, tip = s.tip }
pick("Share with your party")
emit({ texts = texts, share = s, shared = #party.shared, chat = #party.chat })`);
	const own = out.texts.slice(-3);
	assert.deepEqual(own, ['Link in chat', 'Share with your party', 'Send this step to chat']);
	assert.deepEqual(out.share, { off: true, tip: "You're not in a party." });
	assert.equal(out.shared, 0);
});

test('link and step go in the chat box, opened or already being typed in, and nothing is sent', () => {
	const out = run(`
pick("Link in chat")
pick("Send this step to chat")
chatOpen = true
pick("Send this step to chat")
emit({ typed = typed, inserted = inserted, sent = #party.chat, text = row.psGoal.text })`);
	const step = `${LINK}: ${out.text} (3/10) - Elwynn Forest 47.0, 35.0`;
	assert.match(out.text, /Kobold Vermin/);
	assert.deepEqual(out.typed, [LINK, step]);
	assert.deepEqual(out.inserted, [step]);
	assert.equal(out.sent, 0);
});

test('in a party whose members lack Polestar the quest is shared; one the game refuses is greyed', () => {
	const out = run(`
party.members = { { name = "Ana" } }
pick("Share with your party")
local shared = { unpack(party.shared) }
party.pushable[7] = false
local s = find("Share with your party").psItem
emit({ shared = shared, off = s.disabled, tip = s.tip })`);
	assert.deepEqual(out, { shared: [7], off: true, tip: "The game doesn't let this quest be shared." });
});

test('the step text: a named quest becomes its link, codes and brackets go, and it fits one message', () => {
	const out = run(`
local T = Polestar.StepChatText
local long = T({ text = ("\\195\\169"):rep(300), quest = 7, map = 1429, x = 47, y = 35 })
emit({
	accept = T({ t = "accept", text = "Accept Kobold Camp Cleanup", quest = 7, map = 1429, x = 47, y = 35 }),
	codes = T({ text = "|cffff0000Kill|r |Tx:1|t[Big] Rat|nnow" }),
	unknown = T({ text = "Talk to Ana", quest = 99999 }),
	empty = T({ text = "" }) == nil,
	bytes = #long, long = long })`);
	assert.equal(out.accept, `Accept ${LINK} - Elwynn Forest 47.0, 35.0`);
	assert.equal(out.codes, 'Kill Big Rat now');
	assert.match(out.unknown, /Talk to Ana$/);
	assert.equal(out.empty, true);
	assert.ok(out.bytes <= 255 && out.bytes > 245, String(out.bytes));
	assert.ok(out.long.startsWith(LINK) && out.long.endsWith('… - Elwynn Forest 47.0, 35.0') && !out.long.includes('\uFFFD'));
});

test('a line without a quest offers its step alone', () => {
	const out = run(`
local goal = { t = "goto", text = "Go to Goldshire", map = 1429, x = 42, y = 65 }
emit({ link = Polestar.QuestLinkMenuItem(goal.quest) == nil, share = Polestar.ShareQuestMenuItem(goal.quest) == nil, step = Polestar.StepChatText(goal) })`);
	assert.deepEqual(out, { link: true, share: true, step: 'Go to Goldshire - Elwynn Forest 42.0, 65.0' });
});
