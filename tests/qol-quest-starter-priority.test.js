'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('#6580: the current step item that starts a quest takes priority over an item for nearby work', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: `
local P = Polestar
local note, phial = 12564, 5868
stub.world.items[note], stub.world.items[phial] = 1, 1
P.Engine.GetWhileHere = function() return { quest = 1197, t = "use", item = phial } end
local B = P.QoL.Buttons
local accept = { t = "accept", quest = 4881, status = "pending", optional = true }
local use = { t = "use", quest = 1197, status = "active", item = phial }
local raw = { { t = "accept", item = note } }
local function choose(goals) return B.ChooseQuestItem({ goals = goals }, raw) end
local withNote = choose({ accept })
local currentUse = choose({ accept, use })
accept.status = "done"
local finished = choose({ accept })
accept.status = "pending"
stub.world.items[note] = 0
emit({ withNote, currentUse, finished, choose({ accept }) })`,
	}).emitted;
	assert.deepEqual(out, [12564, 5868, 5868, 5868]);
});

test('#3079: wearable quest starters bypass the secure equip action on the item button and step key', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: `
local P, B = Polestar, Polestar.QoL.Buttons
stub.world.items[3985], stub.world.items[12564] = 1, 1
stub.world.itemInfo[3985] = { name = "Monogrammed Sash", equipLoc = "INVTYPE_WAIST" }
stub.world.itemInfo[12564] = { equipLoc = "" }
B.Shown = function() return true end
local goal = { t = "accept", quest = 8552, item = 3985, status = "pending" }
P.QoL.CurrentStep = function() return { goals = { goal } }, { goal } end
local function action(b)
	return { b:GetAttribute("type"), b:GetAttribute("item") or false, b:GetAttribute("macrotext") or false }
end
local function read()
	B.Refresh()
	return { action(PolestarQuestItemButton), action(PolestarStepButton) }
end
local sash = read()
goal.t = "use"
local use = read()
goal.t, goal.item, goal.quest = "accept", 12564, 4881
local note = read()
goal.status = "done"
P.QoL.QuestLoot.Current = function() return 3985, 8552 end
B.Refresh()
emit({ sash, use, note, action(PolestarQuestItemButton) })`,
	}).emitted;
	const sash = ['macro', false, '/use item:3985'];
	const use = ['item', 'item:3985', false];
	const note = ['item', 'item:12564', false];
	assert.deepEqual(out, [[sash, sash], [use, use], [note, note], sash]);
});
