'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Review bag upgrades is a one-off scan that preserves the usual exclusions and equip click (#6851)', () => {
	const [before, review, declined, later] = runAddon({
		stubs: ['stub_qol.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Core/Hooks.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		before: `
			local q = stub.qol
			for i = 1, 5 do
				q.items[i] = { name = "Helm " .. i, quality = 2, equipLoc = "INVTYPE_HEAD" }
				q.addItem(0, i, i, 1)
			end
		`,
		script: `
			local Q, q = Polestar.QoL, stub.qol
			local W = Q.Wear
			local canScore = false
			Polestar.Gear = { CanScore = function() return canScore end, IsUpgrade = function() return true end }
			Q.Equip.Placement = function(_, link)
				if not link:find("item:5|", 1, true) then return 1, 12 end
			end
			Q.Kept = function(id) return id == 2 end
			Q.Marks.Get = function(id) if id == 3 then return "junk" end end
			Polestar.QuestDB = { LogHandsOver = function(id) return id == 4 end }
			W.Scan()
			W.Review()
			assert(not W.Offer() and not W.CanReview())
			canScore = true
			W.Scan()
			emit(W.Offer() ~= nil)
			W.Review()
			local o = W.Offer()
			emit({ id = o.id, slot = o.slot, gain = o.pct, equipped = q.worn[1] or false })
			W.Decline()
			W.Review()
			emit({ offered = W.Offer() ~= nil, declined = Q.State().wearDeclined[1] })
			Q.Kept = function() end
			W.Scan()
			assert(not W.Offer(), "automatic scans still need a new copy")
			W.Review()
			assert(W.Offer().id == 2)
			W.Take(); stub.advance(0.5)
			emit({ equipped = q.worn[1], offered = W.Offer() ~= nil })
		`,
	}).emitted;
	assert.equal(before, false);
	assert.deepEqual(review, { id: 1, slot: 1, gain: 12, equipped: false });
	assert.deepEqual(declined, { offered: false, declined: true });
	assert.deepEqual(later, { equipped: 2, offered: false });
});

test('the guide menu only offers a review with scoring and gear offers enabled (#6851)', () => {
	const [off, calls, hidden] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local P, scored, calls = Polestar, false, 0
			P.Gear.CanScore = function() return scored end
			P.QoL.Wear.Review = function() calls = calls + 1 end
			local function find()
				local row
				P.Widgets.ShowMenu = function(_, items)
					for _, it in ipairs(items) do if it.text == "Review bag upgrades" then row = it end end
				end
				P.UI.GuideFrame.OpenMenu(CreateFrame("Button", nil, UIParent))
				return row
			end
			emit(find() ~= nil)
			scored = true
			local action = find()
			assert(action and calls == 0, "opening the menu must not scan the bags")
			action.onClick()
			emit(calls)
			P.Set("qol.wearOffer", false)
			emit(find() ~= nil)
		`,
	}).emitted;
	assert.equal(off, false);
	assert.equal(calls, 1);
	assert.equal(hidden, false);
});
