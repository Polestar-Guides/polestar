-- Loot a party member still needs: on a loot window or a loot roll holding
-- a quest item a member's counts are short of while you need none
-- (Quests/Party.lua, Party.ItemNeeds), a short line under it: "Boar Ribs:
-- For Ana: she still needs 2". Only words on screen: nothing is passed,
-- rolled or said in chat for you. Those listen only while party sync does
-- (PARTY_LIVE) and party.lootNeeds is on.
--
-- On a loot roll for gear, also whether to press Need or Greed (Gear/Roll.lua,
-- gear.rollAdvice, #7345), with or without party sync: "Need  Militia Helm
-- +25%", the word and the gain in its colour, the item in its quality's. With
-- party sync, under it whom it helps, by their own Polestar (Party.SendRoll,
-- Party.RollGains): "Better for Ana  +40%", "Also helps Ana  +10%".

local ADDON, ns = ...
local UI, W = ns.UI, ns.Widgets
local L = ns.L

local PL = {}
UI.PartyLoot = PL

local PAD = 8
local DOT = "  \194\183  "
local GAP = "  "

local F
local looted = {} -- the open loot window's lines
local rolls = {} -- roll id -> { link, canNeed, lines }
local needsOn, adviceOn = false, false

local function itemOf(link)
	if type(link) ~= "string" then return nil end
	return tonumber(link:match("item:(%d+)")), link:match("%[(.-)%]")
end

-- The lines for one item link: "<name>: For Ana: she still needs 2", one per
-- member who needs it.
function PL.LinesFor(link)
	local id, name = itemOf(link)
	local P = ns.Party
	if not (id and P and P.ItemNeeds) then return {} end
	local out = {}
	for _, e in ipairs(P.ItemNeeds(id)) do
		local text = P.NeedText(e)
		out[#out + 1] = name and (name .. DOT .. text) or text
	end
	return out
end

local function ink(colour, text) return "|c" .. ns.Theme.Hex(colour) .. text .. "|r" end

-- An item's name in its quality's colour, as its link has it.
local function nameOf(link)
	local _, name = itemOf(link)
	if not name or name == "" then return nil end
	local colour = link:match("|c(%x%x%x%x%x%x%x%x)|Hitem:")
	return colour and "|c" .. colour .. name .. "|r" or name
end

local PICK = {
	need = { "success", function() return NEED or L["Need"] end },
	greed = { "warning", function() return GREED or L["Greed"] end },
	later = { "textMuted", function() return L["Later"] end },
}

-- The line for a roll on gear: "Need  <item>  +25%", or nil with nothing to
-- say; and your gain on it (Gear.RollAdvice).
function PL.AdviceFor(link, canNeed)
	local G = ns.Gear
	if not (G and G.RollAdvice) then return nil end
	local pick, detail, mine = G.RollAdvice(link, canNeed)
	local p = PICK[pick or ""]
	if not p then return nil end
	local parts = { ink(p[1], p[2]()) }
	parts[#parts + 1] = nameOf(link)
	if detail then parts[#parts + 1] = ink(p[1], detail) end
	return table.concat(parts, GAP), mine
end

-- A member's name in their class's colour.
local function memberName(e)
	local file = e.unit and UnitClass and ns.Compat.Readable((select(2, UnitClass(e.unit))))
	local r, g, b = ns.Theme.ClassColor(file or "")
	if not (file and r) then return e.name end
	return ("|cff%02x%02x%02x%s|r"):format(r * 255, g * 255, b * 255, e.name)
end

-- Whom in the party the roll's item helps, one line each: "Better for" when
-- theirs beats your own gain (percent, "e" into an empty slot, nil: none).
function PL.PartnerLines(link, mine)
	local P = ns.Party
	local out = {}
	if not (P and P.RollGains) then return out end
	for _, e in ipairs(P.RollGains(link)) do
		local better = mine == nil or (mine ~= "e" and (e.gain == "e" or e.gain > mine + 0.5))
		local line = (better and L["Better for %s"] or L["Also helps %s"]):format(memberName(e))
		if e.gain ~= "e" then line = line .. GAP .. ink(better and "success" or "textMuted", (ns.Gear.GainText(e.gain))) end
		out[#out + 1] = line
	end
	return out
end

-- Every line shown now: the loot window's, then each roll's.
function PL.Lines()
	local out = {}
	for _, line in ipairs(looted) do out[#out + 1] = line end
	local ids = {}
	for id in pairs(rolls) do ids[#ids + 1] = id end
	table.sort(ids)
	for _, id in ipairs(ids) do
		for _, line in ipairs(rolls[id].lines) do out[#out + 1] = line end
	end
	return out
end

local function anchor()
	local loot = LootFrame and LootFrame.IsShown and LootFrame:IsShown() and LootFrame
	local roll = GroupLootContainer and GroupLootContainer.IsShown and GroupLootContainer:IsShown() and GroupLootContainer
	local at = (#looted > 0 and loot) or (next(rolls) and roll) or loot or roll
	F:ClearAllPoints()
	if at then
		F:SetPoint("TOPLEFT", at, "BOTTOMLEFT", 0, -4)
	else
		F:SetPoint("TOP", UIParent, "TOP", 0, -160)
	end
end

local function paint()
	local lines = PL.Lines()
	if #lines == 0 then
		if F then F:Hide() end
		return
	end
	if not F then
		F = CreateFrame("Frame", "PolestarLootNeeds", ns.UIParent)
		F:SetFrameStrata("HIGH")
		F:SetClampedToScreen(true)
		if ns.Theme and ns.Theme.Skin then ns.Theme.Skin(F, "panel") end
		F.Text = W.Text(F, "small", "text")
		F.Text:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -PAD)
		F.Text:SetJustifyH("LEFT")
		if F.Text.SetSpacing then F.Text:SetSpacing(3) end
	end
	F.Text:SetText(table.concat(lines, "\n"))
	F:SetSize(math.floor(F.Text:GetStringWidth() + PAD * 2 + 0.5), math.floor(F.Text:GetStringHeight() + PAD * 2 + 0.5))
	anchor()
	F:Show()
end

function PL.Frame() return F end

local function onLoot()
	looted = {}
	local n = GetNumLootItems and GetNumLootItems() or 0
	for slot = 1, n do
		for _, line in ipairs(PL.LinesFor(GetLootSlotLink and GetLootSlotLink(slot))) do looted[#looted + 1] = line end
	end
	paint()
end

local function onLootClosed()
	looted = {}
	paint()
end

-- The party hears of an upgrade once per roll, as soon as it is known; one the
-- client refused is tried again while the roll is up.
local TELL_AGAIN, TELL_TRIES = 3, 10
local function tell(roll, mine)
	local P = ns.Party
	if not mine or roll.told or roll.telling or not (P and P.SendRoll) then return end
	local sent = P.SendRoll(roll.link, mine)
	if sent then roll.told = true end
	roll.tries = (roll.tries or 0) + 1
	if sent ~= false or roll.tries >= TELL_TRIES or not C_Timer then return end
	roll.telling = true
	ns.After(TELL_AGAIN, function()
		roll.telling = nil
		if not roll.over then tell(roll, mine) end
	end)
end

local function rollLines(roll)
	local needs = needsOn and PL.LinesFor(roll.link) or {}
	if not adviceOn then return needs end
	local advice, mine = PL.AdviceFor(roll.link, roll.canNeed)
	tell(roll, mine)
	local lines = { advice }
	for _, line in ipairs(PL.PartnerLines(roll.link, mine)) do
		-- Set in under the item's line; with none of your own, the item leads.
		if not lines[1] then lines[1] = nameOf(roll.link) end
		lines[#lines + 1] = "      " .. line
	end
	for _, line in ipairs(needs) do lines[#lines + 1] = line end
	return lines
end

local function over(rollID)
	local link = rolls[rollID].link
	rolls[rollID].over = true
	rolls[rollID] = nil
	-- Two of the same item up at once share what the party said of it.
	local again = false
	for _, roll in pairs(rolls) do again = again or roll.link == link end
	if not again and ns.Party and ns.Party.ForgetRoll then ns.Party.ForgetRoll(link) end
	paint()
end

local function onRoll(_, rollID, rollTime)
	if not rollID then return end
	local link = GetLootRollItemLink and GetLootRollItemLink(rollID)
	if type(link) ~= "string" then return end
	-- Whether the game offers Need on it; nil when it does not say.
	local canNeed
	if GetLootRollItemInfo then
		local _, name, _, _, _, need = GetLootRollItemInfo(rollID)
		if name then canNeed = need and true or false end
	end
	local roll = { link = link, canNeed = canNeed }
	roll.lines = rollLines(roll)
	rolls[rollID] = roll
	paint()
	-- The roll ends by itself when its time runs out (milliseconds).
	if C_Timer then
		ns.After((tonumber(rollTime) or 60000) / 1000 + 1, function()
			if rolls[rollID] == roll then over(rollID) end
		end)
	end
end

-- Item data or a score arrived, or gear changed: say each roll again.
local function rescore()
	if not next(rolls) then return end
	for _, roll in pairs(rolls) do roll.lines = rollLines(roll) end
	paint()
end

local function onRollGone(_, rollID)
	if rollID and rolls[rollID] then over(rollID) end
end

local function want(event, on, fn)
	if on then ns.RegisterEvent(event, fn) else ns.UnregisterEvent(event, fn) end
end

-- The party's needs: only while party sync listens and the setting is on.
-- Need or Greed: whenever gear.rollAdvice is on.
function PL.Sync()
	local P = ns.Party
	local G = ns.Gear
	needsOn = P and P.IsLive and P.IsLive() and ns.Get("party.show") and ns.Get("party.lootNeeds") and true or false
	adviceOn = G and G.RollAdviceOn and G.RollAdviceOn() or false
	local onRolls = needsOn or adviceOn
	want("LOOT_OPENED", needsOn, onLoot)
	want("LOOT_CLOSED", needsOn, onLootClosed)
	want("START_LOOT_ROLL", onRolls, onRoll)
	want("CANCEL_LOOT_ROLL", onRolls, onRollGone)
	if not needsOn then looted = {} end
	if not onRolls then rolls = {} end
	for _, roll in pairs(rolls) do roll.lines = rollLines(roll) end
	paint()
end

ns.On("PARTY_LIVE", PL.Sync)
ns.On("GEAR_UPDATED", rescore)
ns.On("PARTY_ROLL", rescore)
ns.OnLogin(PL.Sync)
local WATCHED = { [""] = true, party = true, ["party.lootNeeds"] = true, ["party.show"] = true,
	gear = true, ["gear.enabled"] = true, ["gear.rollAdvice"] = true, ui = true, ["ui.mode"] = true }
ns.On("SETTING_CHANGED", function(path)
	if path == nil or WATCHED[path] then PL.Sync() end
end)
