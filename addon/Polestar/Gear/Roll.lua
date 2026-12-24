-- What to press on a loot roll (#7345): Need or Greed, and why. Words only
-- (UI/PartyLoot.lua shows them under the roll): nothing is rolled for you.
--
--   Gear.RollAdvice(link, canNeed) -> pick ("need" | "greed" | nil), text | nil, gain
--       gain: on an upgrade, what the party hears (Party.SendRoll): percent,
--       or "e" into an empty slot; nil otherwise
--       canNeed false: the game does not offer Need, so none is advised.
--       nil for what nobody wears, an item a quest in the log hands over
--       (Quests/Party.lua says those), with gear.rollAdvice off, and while
--       the item's data or its score is on its way: GEAR_UPDATED fires once
--       it is there.
--
-- Whether it is an upgrade is ForeverLevelingBiS's word, with
-- gear.minUpgrade, as on bags (Gear.IsUpgrade). Without it nothing is called
-- an upgrade or not one: only what the class can never wear gets a pick.

local ADDON, ns = ...

local Gear = ns.Gear
local L = ns.L

local ipairs, select, tonumber, type = ipairs, select, tonumber, type
local concat = table.concat
local DOT = "  \194\183  "
local NEVER = { class = true, armor = true, weapon = true }
local FISHING_POLE = 20

function Gear.RollAdviceOn()
	return Gear.IsEnabled() and ns.Get("gear.rollAdvice") and true or false
end

-- "sells for 12s", or nil for what no vendor buys.
local function sells(link)
	local price = Gear.SellPrice(link)
	return price and price > 0 and (L["sells for %s"]):format(ns.MoneyText(price)) or nil
end

local function join(...)
	local out = {}
	for i = 1, select("#", ...) do
		local s = select(i, ...)
		if s then out[#out + 1] = s end
	end
	return concat(out, DOT)
end

local function gain(r)
	if r.empty then return L["upgrade (empty slot)"] end
	local text, outsized = Gear.PointsText(r.delta, r.pct)
	return outsized and text or (text .. " " .. L["upgrade"])
end

-- An item's ID and random suffix ("of the Bear"): a roll's link and a worn
-- item's differ in their other fields.
local function key(link)
	if type(link) ~= "string" then return nil end
	local id, rest = link:match("item:(%d+)([%-%d:]*)")
	if not id then return nil end
	local suffix = rest:match("^:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:([^:]*)") or ""
	return id .. ":" .. (suffix == "0" and "" or suffix)
end

local function worn(link, slots)
	local k = key(link)
	for _, slot in ipairs(slots) do
		if k and key(Gear.Client.InventoryLink(slot)) == k then return true end
	end
	return false
end

function Gear.RollAdvice(link, canNeed)
	if not Gear.RollAdviceOn() then return nil end
	local info = link and Gear.GetItemInfo(link)
	if not info then return nil end
	local Q = ns.QuestDB
	if Q and Q.LogHandsOver and Q.LogHandsOver(info.id) then return nil end

	local usable, reason, minLevel = Gear.Usability(info)
	if not usable then
		-- Never for this class: Greed. Something it may still learn (a weapon
		-- skill, Dual Wield, a profession) is said without a pick, and tools
		-- and fishing poles, which are not gear to wear, say nothing.
		if not reason or (info.class == 2 and info.subclass == FISHING_POLE) then return nil end
		return NEVER[reason] and "greed" or nil, join(Gear.REASON[reason], sells(link))
	end
	local later = (minLevel or 0) > (Gear.GetPlayer().level or 0)

	local slots = Gear.SLOTS_OF[info.inv]
	if worn(link, slots) then
		-- A second ring, trinket or one-hander can still be worn.
		return #slots < 2 and "greed" or nil, join(L["you wear one already"], sells(link))
	end
	local r = Gear.CompareToEquipped(link)
	if r and r.pending then return nil end
	-- No score for it (or no ForeverLevelingBiS): what is known, no pick.
	if not r or not r.usable or not r.delta then
		local text = join(later and (L["you can wear it at level %d"]):format(minLevel) or nil, sells(link))
		return nil, text ~= "" and text or nil
	end

	local slot = r.slot and Gear.SlotName(r.slot)
	if Gear.IsUpgrade(link) or Gear.FillsEmptySlot(link) then
		return canNeed ~= false and "need" or nil, join(gain(r), slot), r.empty and "e" or r.pct
	end
	-- Better, but not yet: say when, and leave the pick to the player.
	if later and r.delta >= Gear.FLB_GAIN and (not r.pct or r.pct >= (tonumber(ns.Get("gear.minUpgrade")) or 0)) then
		return nil, join(gain(r) .. " " .. L["at level"] .. " " .. minLevel, slot)
	end
	return "greed", join(L["not an upgrade"], sells(link))
end
