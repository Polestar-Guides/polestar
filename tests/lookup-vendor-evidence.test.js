'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Lookup uses a reachable merchant, keeps explicit alternatives and checks shop prerequisites', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, w = Polestar, stub.world
local L, C = P.Lookup, P.Codex
P.Set("lookup.enabled", true)
w.faction, w.level = "Horde", 60
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = -2185, right = -6056, top = 3800, bottom = 1219 })
w.moveTo(1423, 71.8, 48.52)
local shops = {}
local function shop(id, name, x, faction, q)
	shops[id] = { id = id, name = name, spawns = { { map = 1423, x = x, y = 48.52 } }, faction = faction, vendorAfter = q }
end
shop(16256, "Jessica Chambers", 71.8)
shop(11038, "Caretaker Alen", 69.94)
shop(3, "Alliance seller", 71.8, "A")
shop(4, "Ordinary seller", 71.81)
shop(5, "Unpriced seller", 72)
shop(14637, "Zorbin", 71.8, "AH", 7003)
local function seller(id, origin) return { type = "vendor", npc = id, from = { origin or "questie" } } end
local alen, jess = seller(11038, "recordings"), seller(16256)
local milk = { id = 1179, kind = "item", name = "Ice Cold Milk" }
C.Load, C.IsLoaded = function() return true end, function() return true end
C.Item = function(id) if id == milk.id then return milk end end
C.Npc = function(id) return shops[id] end
P.TravelCost = function(_, to) if to.x ~= 72 then return math.abs(to.x - 71.8) * 15 end end
local function pick(...)
	milk.sources = { ... }
	L.ResetSources()
	local rows = L.Sources("item", milk.id)
	local best = L.BestSource(rows)
	emit(best and best.src.npc or false)
	return rows
end
pick(seller(5), alen)
pick(seller(5))
local rows = pick(jess, alen, seller(3, "recordings"))
for i, r in ipairs(rows) do
	if r.src == jess then
		local manual = assert(L.BuildGuide("item", milk.id, i))
		emit({ r.why or "-", manual.steps[1].goals[2].npc })
	end
end
assert(L.Guide("item", milk.id))
emit(P.Engine.GetGuide().steps[1].goals[2].npc)
pick(jess)
local build = GetBuildInfo
GetBuildInfo = function() return "1.15.8" end
pick(jess, alen)
GetBuildInfo = build
pick(seller(4), alen)
pick(seller(16256, "recordings"), alen)
pick(seller(14637, "recordings"), alen)
w.turnIn(7003)
pick(seller(14637, "recordings"), alen)
emit(#P.Errors())
`,
	});
	assert.deepEqual(emitted, [11038, 5, 11038, ['unseen', 16256], 11038, 16256, 16256, 4, 16256, 11038, 14637, 0]);
});
