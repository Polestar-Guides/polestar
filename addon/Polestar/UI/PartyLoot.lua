-- Loot a party member still needs: on a loot window or a loot roll holding
-- a quest item a member's counts are short of while you need none
-- (Quests/Party.lua, Party.ItemNeeds), a short line under it: "Boar Ribs:
-- For Ana: she still needs 2". Only words on screen: nothing is passed,
-- rolled or said in chat for you. Those listen only while party sync does
-- (PARTY_LIVE) and party.lootNeeds is on.
--
-- On a loot roll for gear, a card above those (UI/LootCard.lua): whether to
-- press Need or Greed (Gear/Roll.lua, gear.rollAdvice, #7345), with or
-- without party sync.
-- With party sync, the card also says whom the item helps most, by each
-- member's own Polestar (Party.SendRoll, Party.RollGains).

-- What the others chose stands on that card too, and once a roll is decided a
-- card says who won it (UI/LootResults.lua, party.rollResults).

local ADDON, ns = ...
local UI, W = ns.UI, ns.Widgets
local L = ns.L

local PL = {}
UI.PartyLoot = PL

local max, min = math.max, math.min
local PAD = 8
local DOT = "  \194\183  "
local WIDTH, CARD_GAP = 280, 12
local MOST = 4 -- rolls on screen together, as many as the game shows
local MOST_ALL = 6 -- and with the results under them
local MOST_OTHERS = 4 -- choices named on a roll

local F
local looted = {} -- the open loot window's lines
local rolls = {} -- roll id -> { link, canNeed, card, needs }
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

-- A member's name in their class's colour, readable on every look's ground.
local function memberName(e)
	local file = e.unit and UnitClass and ns.Compat.Readable((select(2, UnitClass(e.unit))))
	local r, g, b
	if file then r, g, b = ns.Theme.ClassColor(file) end
	if not r then return e.name end
	r, g, b = ns.Theme.Legible(r, g, b)
	local function byte(v) return math.floor(v * 255 + 0.5) end
	return ("|cff%02x%02x%02x%s|r"):format(byte(r), byte(g), byte(b), e.name)
end

-- What the card of a roll on gear says (LC.Set's d), or nil with nothing to
-- say; and your gain on it (Gear.RollAdvice). One answer, with the gain of the
-- one it is about: when it helps a member more than you, Greed, so that they
-- win it. Gains within CLOSE points are as good as the same.
local CLOSE = 5
function PL.CardFor(link, canNeed)
	local G, P = ns.Gear, ns.Party
	if not (G and G.RollAdvice) then return nil end
	local pick, why, mine = G.RollAdvice(link, canNeed)
	local best = P and P.RollGains and P.RollGains(link)[1]
	local gain = mine
	if best then
		local ahead = mine and P.RollSize(best.gain) - P.RollSize(mine)
		if not (pick == "need" and ahead) or ahead > CLOSE then
			-- With no answer of your own (no score), theirs is no reason to press anything.
			if pick then pick = "greed" end
			why, gain = (L["Best for %s"]):format(memberName(best)), best.gain
		else
			why = ahead >= -CLOSE and (L["Also good for %s"]):format(memberName(best)) or L["Best for you"]
		end
	end
	if not (pick or best) then return nil end
	return { link = link, pick = pick, why = why, gain = gain }, mine
end

-- The open rolls, in the order they came up.
local function open()
	local ids, out = {}, {}
	for id in pairs(rolls) do ids[#ids + 1] = id end
	table.sort(ids)
	for i, id in ipairs(ids) do out[i] = rolls[id] end
	return out
end

-- "Ana: Need", "Ben: Pass", and how many more chose.
local function choices(others)
	local LR, out = UI.LootResults, {}
	for i = 1, min(#others, MOST_OTHERS) do
		local p = others[i]
		out[i] = (L["%s: %s"]):format(LR.Name(p), LR.Choice(p))
	end
	if #others > MOST_OTHERS then out[#out + 1] = "+" .. #others - MOST_OTHERS end
	return out
end

-- The cards shown now, one per roll with something to say.
function PL.Cards()
	local out = {}
	local LR = UI.LootResults
	for _, roll in ipairs(open()) do
		local card = roll.card
		local others = LR and LR.Choices(roll.link)
		if others then
			card = card or { link = roll.link }
			card.others = choices(others)
		elseif card then
			card.others = nil
		end
		if #out < MOST then out[#out + 1] = card end
	end
	-- The newest results where not all fit.
	local results = LR and LR.Cards() or {}
	for i = max(1, #results - (MOST_ALL - #out) + 1), #results do out[#out + 1] = results[i] end
	return out
end

-- Every line shown now under them: the loot window's, then each roll's.
function PL.Lines()
	local out = {}
	for _, line in ipairs(looted) do out[#out + 1] = line end
	for _, roll in ipairs(open()) do
		for _, line in ipairs(roll.needs) do out[#out + 1] = line end
	end
	return out
end

local function anchor()
	local loot = LootFrame and LootFrame.IsShown and LootFrame:IsShown() and LootFrame
	local roll = GroupLootContainer and GroupLootContainer.IsShown and GroupLootContainer:IsShown() and GroupLootContainer
	local at = (#looted > 0 and loot) or (next(rolls) and roll) or loot or roll
	-- A result comes after the roll window closed: it stays where that was.
	if not at and GroupLootContainer and GroupLootContainer.GetLeft and GroupLootContainer:GetLeft() then at = GroupLootContainer end
	F:ClearAllPoints()
	if at then
		F:SetPoint("TOPLEFT", at, "BOTTOMLEFT", 0, -4)
	else
		F:SetPoint("TOP", UIParent, "TOP", 0, -160)
	end
end

local function build()
	F = CreateFrame("Frame", "PolestarLootNeeds", ns.UIParent)
	F:SetFrameStrata("HIGH")
	F:SetClampedToScreen(true)
	if ns.Theme and ns.Theme.Skin then ns.Theme.Skin(F, "panel") end
	F.Text = W.Text(F, "small", "text")
	F.Text:SetJustifyH("LEFT")
	F.cards, F.rules = {}, {}
end

local function paint()
	local cards, lines = PL.Cards(), PL.Lines()
	if #cards == 0 and #lines == 0 then
		if F then F:Hide() end
		return
	end
	if not F then build() end
	local pad = #cards > 0 and (ns.Theme.House("sidePad") or 10) or PAD
	local y, width = pad, 0
	for i, d in ipairs(cards) do
		local c = F.cards[i]
		if not c then
			c = UI.LootCard.New(F)
			F.cards[i] = c
			F.rules[i] = W.Divider(F)
		end
		width = WIDTH - pad * 2
		-- A hairline between two rolls.
		F.rules[i]:SetShown(i > 1)
		if i > 1 then
			y = y + CARD_GAP
			F.rules[i]:ClearAllPoints()
			F.rules[i]:SetPoint("TOPLEFT", F, "TOPLEFT", pad, -(y - CARD_GAP / 2))
			F.rules[i]:SetPoint("RIGHT", F, "RIGHT", -pad, 0)
		end
		c:ClearAllPoints()
		c:SetPoint("TOPLEFT", F, "TOPLEFT", pad, -y)
		y = y + UI.LootCard.Set(c, d, width)
		if d.result then UI.LootResults.Keep(d, function() return c:IsShown() and c:IsMouseOver() end) end
	end
	for i = #cards + 1, #F.cards do
		F.cards[i]:Hide()
		F.rules[i]:Hide()
	end
	F.Text:SetText(table.concat(lines, "\n"))
	F.Text:SetShown(#lines > 0)
	if #lines > 0 then
		if #cards > 0 then y = y + CARD_GAP end
		F.Text:ClearAllPoints()
		F.Text:SetPoint("TOPLEFT", F, "TOPLEFT", pad, -y)
		width = math.max(width, F.Text:GetStringWidth())
		y = y + F.Text:GetStringHeight()
	end
	F:SetSize(math.floor(width + pad * 2 + 0.5), math.floor(y + pad + 0.5))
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

local function work(roll)
	roll.needs = needsOn and PL.LinesFor(roll.link) or {}
	roll.card = nil
	if not adviceOn then return end
	local mine
	roll.card, mine = PL.CardFor(roll.link, roll.canNeed)
	tell(roll, mine)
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
	-- In an instance the client may give secret values: nothing is said then.
	local readable = ns.Compat.Readable
	local link = GetLootRollItemLink and readable((GetLootRollItemLink(rollID)))
	if type(link) ~= "string" then return end
	-- Whether the game offers Need on it; nil when it does not say.
	local canNeed
	if GetLootRollItemInfo then
		local _, name, _, _, _, need = GetLootRollItemInfo(rollID)
		if readable(name) and not ns.Compat.IsSecret(need) then canNeed = need and true or false end
	end
	local roll = { link = link, canNeed = canNeed }
	work(roll)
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
	for _, roll in pairs(rolls) do work(roll) end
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
	local LR = UI.LootResults
	local onRolls = needsOn or adviceOn or (LR and LR.On()) or false
	want("LOOT_OPENED", needsOn, onLoot)
	want("LOOT_CLOSED", needsOn, onLootClosed)
	want("START_LOOT_ROLL", onRolls, onRoll)
	want("CANCEL_LOOT_ROLL", onRolls, onRollGone)
	if not needsOn then looted = {} end
	if not onRolls then rolls = {} end
	for _, roll in pairs(rolls) do work(roll) end
	paint()
end

ns.On("PARTY_LIVE", PL.Sync)
ns.On("GEAR_UPDATED", rescore)
ns.On("PARTY_ROLL", rescore)
ns.On("LOOT_RESULTS", paint)
ns.OnLogin(PL.Sync)
local WATCHED = { [""] = true, party = true, ["party.lootNeeds"] = true, ["party.show"] = true, ["party.rollResults"] = true,
	gear = true, ["gear.enabled"] = true, ["gear.rollAdvice"] = true, ui = true, ["ui.mode"] = true }
ns.On("SETTING_CHANGED", function(path)
	if path == nil or WATCHED[path] then PL.Sync() end
end)
