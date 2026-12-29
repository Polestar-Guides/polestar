'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function scanBags(script) {
	return runAddon({
		stubs: ['stub_qol.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Core/Hooks.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: `
			local Q, q = Polestar.QoL, stub.qol
			local W = Q.Wear
			local weak, strong = "item:14:0:0:0:0:0:-9", "item:14:0:0:0:0:0:-10"
			local links = {}
			local info = Q.Client.SlotInfo
			Q.Client.SlotInfo = function(b, s)
				local v = info(b, s)
				if v then v.hyperlink = links[s] end
				return v
			end
			q.items[14] = { name = "Helm", quality = 2, equipLoc = "INVTYPE_HEAD" }
			Polestar.Gear = { IsUpgrade = function() return true end }
			Q.Equip.Placement = function(_, link)
				if link == strong then return 1, 12 end
			end
			local function offer() return W.Offer() and W.Offer().link or false end
			local function loaded(id)
				stub.fire("GET_ITEM_INFO_RECEIVED", id, true)
				stub.advance(0.3)
			end
			${script}
		`,
	}).emitted;
}

test('a new copy with a delayed link gets one chance to be offered when its data arrives (#6848)', () => {
	const out = scanBags(`
		W.Scan()
		q.addItem(0, 1, 14, 1)
		W.Scan(); W.Scan(); emit(offer())
		links[1] = strong
		loaded(15); emit(offer())
		loaded(14); emit(offer())
		W.Dismiss()
		loaded(14); W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, [false, false, 'item:14:0:0:0:0:0:-10', false]);
});

test('missing links at login and items that have since left the bags are ignored (#6848)', () => {
	const out = scanBags(`
		q.addItem(0, 1, 14, 1); W.Scan()
		links[1] = strong; loaded(14); W.Scan(); emit(offer())
		q.addItem(0, 2, 14, 1); W.Scan()
		q.bags[0].slots[2] = nil; W.Scan(); loaded(14); emit(offer())
	`);
	assert.deepEqual(out, [false, false]);
});

test('a link still missing from login cannot hide a new suffix in another slot (#6848, #6849)', () => {
	const out = scanBags(`
		q.addItem(0, 1, 14, 1); W.Scan(); W.Scan()
		links[2] = strong
		q.addItem(0, 2, 14, 1); W.Scan(); emit(offer())
		W.Dismiss()
		links[1] = weak; loaded(14); W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, ['item:14:0:0:0:0:0:-10', false]);
});

test('a late login link is not new when it resolves alongside a weaker arrival (#6848, #6849)', () => {
	const out = scanBags(`
		q.addItem(0, 1, 14, 1); W.Scan()
		links[1], links[2] = strong, weak
		q.addItem(0, 2, 14, 1); W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, [false]);
});

test('a late second suffix does not borrow the first copy’s stats (#6848, #6849)', () => {
	const out = scanBags(`
		links[1] = weak
		q.addItem(0, 1, 14, 1); W.Scan()
		q.addItem(0, 2, 14, 1); W.Scan(); emit(offer())
		links[2] = strong; loaded(14); emit(offer())
		q.bags[0].slots[1] = nil; W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, [false, 'item:14:0:0:0:0:0:-10', 'item:14:0:0:0:0:0:-10']);
});

test('the new suffix is scored and tracked independently of the first copy in the bag (#6849)', () => {
	const out = scanBags(`
		links[1], links[2] = weak, strong
		q.addItem(0, 1, 14, 1); W.Scan()
		q.addItem(0, 2, 14, 1); W.Scan(); emit(offer())
		links[1], links[2] = strong, weak
		W.Scan(); emit(offer())
		q.bags[0].slots[1] = nil; W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, ['item:14:0:0:0:0:0:-10', 'item:14:0:0:0:0:0:-10', false]);
});

test('two useful suffixes can be dismissed individually but declining still covers the item ID (#6849)', () => {
	const out = scanBags(`
		Q.Equip.Placement = function() return 1, 12 end
		links[1], links[2] = weak, strong
		W.Scan()
		q.addItem(0, 1, 14, 1); W.Scan()
		q.addItem(0, 2, 14, 1); W.Scan()
		W.Dismiss(); emit(offer())
		q.bags[0].slots[1] = nil; W.Scan()
		q.addItem(0, 1, 14, 1); W.Scan()
		W.Decline(); emit(offer())
	`);
	assert.deepEqual(out, ['item:14:0:0:0:0:0:-10', false]);
});

test('a linked arrival waits for the gear score without blocking a ready offer', () => {
	const out = runAddon({
		stubs: ['stub_world.lua', 'stub_gear.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local Q, W = Polestar.QoL, Polestar.QoL.Wear
			local ready, changed, bag = {}, nil, {}
			ForeverLevelingBiS_API = {
				version = 2,
				OnChanged = function(fn) changed = fn end,
				GetGain = function(id)
					if ready[id] then return 1 end
					return nil, true
				end,
				ScoreItem = function() return 1 end,
			}
			local instant = C_Item.GetItemInfoInstant
			C_Item.GetItemInfoInstant = function(id)
				return instant(type(id) == "number" and "item:" .. id or id)
			end
			Q.Client.SlotInfo = function(b, s) if b == 0 then return bag[s] end end
			local function add(id)
				local link = "item:" .. id
				stub.gear.defineItem(link, { equipLoc = "INVTYPE_HEAD", minLevel = 0 })
				bag[#bag + 1] = { itemID = id, hyperlink = link, stackCount = 1 }
				W.Scan()
			end
			local function offer() return W.Offer() and W.Offer().id or false end
			W.Scan()
			add(9001); emit(offer())
			ready[9002] = true
			add(9002); emit(offer())
			ready[9001] = true
			stub.fire("GET_ITEM_INFO_RECEIVED", 9001, true); stub.advance(0.4)
			emit(offer()); W.Dismiss(); emit(offer()); W.Dismiss()
			add(9003); emit(offer())
			ready[9003] = true
			changed(); stub.advance(0.4); emit(offer())
			W.Decline(); changed(); stub.advance(0.4); emit(offer())
		`,
	}).emitted;
	assert.deepEqual(out, [false, 9002, 9002, 9001, false, 9003, false]);
});

test('declining a ready suffix also rules out a pending copy of the same item', () => {
	const out = scanBags(`
		local pending = true
		Polestar.Gear.CompareToEquipped = function(link)
			return { pending = pending and link == strong }
		end
		Q.Equip.Placement = function() return 1, 12 end
		links[1], links[2] = strong, weak
		W.Scan()
		q.addItem(0, 1, 14, 1); W.Scan(); emit(offer())
		q.addItem(0, 2, 14, 1); W.Scan(); emit(offer())
		W.Decline()
		pending = false
		loaded(14); W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, [false, 'item:14:0:0:0:0:0:-9', false]);
});

test('a pending comparison cannot offer an item that left the bags', () => {
	const out = scanBags(`
		local pending = true
		Polestar.Gear.CompareToEquipped = function() return { pending = pending } end
		W.Scan()
		links[1] = strong
		q.addItem(0, 1, 14, 1)
		W.Scan(); emit(offer())
		q.bags[0].slots[1] = nil
		pending = false
		loaded(14); emit(offer())
		q.addItem(0, 1, 14, 1)
		W.Scan(); emit(offer())
	`);
	assert.deepEqual(out, [false, false, 'item:14:0:0:0:0:0:-10']);
});

test('a pending upgrade is compared again when the worn item loads', () => {
	const out = scanBags(`
		local pending = true
		Q.Client.WornID = function(slot) if slot == 1 then return 15 end end
		Polestar.Gear.CompareToEquipped = function() return { pending = pending } end
		W.Scan()
		links[1] = strong
		q.addItem(0, 1, 14, 1)
		W.Scan(); emit(offer())
		pending = false
		loaded(16); emit(offer())
		loaded(15); emit(offer())
	`);
	assert.deepEqual(out, [false, false, 'item:14:0:0:0:0:0:-10']);
});
