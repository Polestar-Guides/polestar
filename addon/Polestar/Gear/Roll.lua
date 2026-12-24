-- What to press on a loot roll (#7345): Need or Greed. Words only
-- (UI/PartyLoot.lua shows them under the roll): nothing is rolled for you.
--
--   Gear.RollAdvice(link, canNeed) -> pick ("need" | "greed" | "later"), detail | nil, gain
--       need: an upgrade, its gain as detail ("+40%", nil into an empty slot)
--       greed: no upgrade, worn already, never for the class, or an upgrade
--           the game offers no Need on (canNeed false)
--       later: an upgrade for a later level, which is the detail ("level 40")
--       gain: on an upgrade, what the party hears (Party.SendRoll): percent,
--           or "e" into an empty slot
--       nil: nothing useful to say. What nobody wears, an item a quest in the
--           log hands over (Quests/Party.lua says those), one with no score,
--           one the character may still learn to use, gear.rollAdvice off; and
--           while item data or a score is on its way (GEAR_UPDATED follows).
--
-- Whether it is an upgrade is ForeverLevelingBiS's word, with
-- gear.minUpgrade, as on bags (Gear.IsUpgrade). Without it only what the
-- class can never wear gets a pick.

local ADDON, ns = ...

local Gear = ns.Gear
local L = ns.L

local ipairs, tonumber, type = ipairs, tonumber, type
local NEVER = { class = true, armor = true, weapon = true }
local FISHING_POLE = 20

function Gear.RollAdviceOn()
	return Gear.IsEnabled() and ns.Get("gear.rollAdvice") and true or false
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
		-- Fishing poles and profession tools (no reason) are not gear to wear.
		if info.class == 2 and info.subclass == FISHING_POLE then return nil end
		return NEVER[reason or ""] and "greed" or nil
	end
	local slots = Gear.SLOTS_OF[info.inv]
	if worn(link, slots) then
		-- A second ring, trinket or one-hander can still be worn.
		return #slots < 2 and "greed" or nil
	end
	local r = Gear.CompareToEquipped(link)
	if not r or r.pending or not r.usable or not r.delta then return nil end

	if Gear.IsUpgrade(link) or Gear.FillsEmptySlot(link) then
		local gain = r.empty and "e" or r.pct
		if canNeed == false then return "greed", nil, gain end
		return "need", type(gain) == "number" and Gear.GainText(gain) or nil, gain
	end
	if (minLevel or 0) > (Gear.GetPlayer().level or 0) and r.delta >= Gear.FLB_GAIN
		and (not r.pct or r.pct >= (tonumber(ns.Get("gear.minUpgrade")) or 0)) then
		return "later", (L["level %d"]):format(minLevel)
	end
	return "greed"
end
