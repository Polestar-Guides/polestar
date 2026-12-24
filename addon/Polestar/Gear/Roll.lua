-- What to press on a loot roll (#7345): Need or Greed. Words only
-- (UI/PartyLoot.lua shows them under the roll): nothing is rolled for you.
--
--   Gear.RollAdvice(link, canNeed) -> pick ("need" | "greed"), why, gain | nil
--       One answer and a few plain words. Need: an upgrade. Greed: no
--       upgrade, worn already, never for the class, for a later level, or one
--       the game offers no Need on (canNeed false).
--       gain: on Need, what the party hears (Party.SendRoll): percent, or "e"
--           into an empty slot; nil when the score gives no percent.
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

local ipairs, type = ipairs, type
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
		if not NEVER[reason or ""] then return nil end
		return "greed", L["You can't use it"]
	end
	local slots = Gear.SLOTS_OF[info.inv]
	if worn(link, slots) then
		-- A second ring, trinket or one-hander can still be worn.
		if #slots > 1 then return nil end
		return "greed", L["You have one"]
	end
	local r = Gear.CompareToEquipped(link)
	if not r or r.pending or not r.usable or not r.delta then return nil end

	if Gear.IsUpgrade(link) or Gear.FillsEmptySlot(link) then
		if canNeed == false then return "greed", L["Need isn't offered"] end
		return "need", L["Upgrade for you"], r.empty and "e" or r.pct
	end
	if (minLevel or 0) > (Gear.GetPlayer().level or 0) and r.delta >= Gear.FLB_GAIN then
		return "greed", (L["Not until level %d"]):format(minLevel)
	end
	return "greed", L["Not an upgrade"]
end
