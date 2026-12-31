-- What the others chose on a loot roll, and who won it (#7345), from the
-- game's own loot history (C_LootHistory), so nobody else needs Polestar.
-- UI/PartyLoot.lua draws both: the choices on the roll's card while it is up,
-- and a card with the result for LR.SHOWN seconds once it is decided. Your
-- roll window closes as you press, so a result does not hang on it. Only
-- reads: the game's chat lines stay as they are.
--
--   LR.On() -> bool: party.rollResults, not in Lite mode
--   LR.Choices(link) -> { person, ... } | nil: the others who chose, while the
--       item is undecided; nil with none, or with two of the same item up
--       (which is whose cannot be told)
--   LR.Cards() -> { { link, result }, ... }: the results to show now, oldest
--       first; result = { winner = person | nil (all passed), you = person | nil,
--       all = { person, ... } }
--   LR.Keep(card): it stays while the player reads it (hovered)
--   LR.Name(person, tip), LR.Choice(person, tip) -> their name in their class's colour;
--       "Need 87" in the choice's
--       person = { name, class, you, pick = "need" | "greed" | "pass" |
--       "transmog" | nil (not chosen), roll, won }
--
-- Fires LOOT_RESULTS when any of it changed.

local ADDON, ns = ...
local UI, Theme = ns.UI, ns.Theme
local L = ns.L

local LR = { SHOWN = 6 }
UI.LootResults = LR

local type, pairs, ipairs = type, pairs, ipairs
local MOST = 5 -- results on screen together
local LATE = 30 -- seconds past a roll's own time: older history (a reload) is no news

local drops = {} -- "<encounter>:<drop>" -> { link, key, decided, all, at }
local count = 0

local function readable(v) return ns.Compat.Readable(v) end

function LR.On()
	if ns.LiteMode and ns.LiteMode() then return false end
	return ns.Get("party.rollResults") and true or false
end

-- Enum.EncounterLootDropRollState, by number where the client lacks the name.
local function pickOf(state)
	local E = Enum and Enum.EncounterLootDropRollState or {}
	if state == (E.NeedMainSpec or 0) or state == (E.NeedOffSpec or 1) then return "need" end
	if state == (E.Transmog or 2) then return "transmog" end
	if state == (E.Greed or 3) then return "greed" end
	if state == (E.Pass or 5) then return "pass" end
	return nil
end

-- One player's roll, or nil when the client keeps the name secret.
local function person(r)
	if type(r) ~= "table" then return nil end
	local name = readable(r.playerName)
	if type(name) ~= "string" or name == "" then return nil end
	local roll = readable(r.roll)
	return { name = name:match("^[^%-]+") or name, class = readable(r.playerClass), you = readable(r.isSelf) == true,
		pick = pickOf(readable(r.state)), roll = type(roll) == "number" and roll or nil, won = readable(r.isWinner) == true }
end

-- News, not a roll long over that the client tells again.
local function fresh(info)
	local now = C_LootHistory.GetLootHistoryTime and readable(C_LootHistory.GetLootHistoryTime())
	local start, length = readable(info.startTime), readable(info.duration)
	if not (type(now) == "number" and type(start) == "number" and type(length) == "number") or start <= 0 then return true end
	return now - start <= length + LATE
end


-- Off the screen once its time is up, or later while it is read.
local function expire(key, d)
	ns.After(LR.SHOWN, function()
		if drops[key] ~= d or not d.decided then return end
		if d.kept and d.kept() then return expire(key, d) end
		d.gone, d.all = true, nil
		ns.Fire("LOOT_RESULTS")
	end)
end

local function onDrop(_, encounter, drop)
	encounter, drop = readable(encounter), readable(drop)
	local get = C_LootHistory and C_LootHistory.GetSortedInfoForDrop
	if not (encounter and drop and get) then return end
	local key = encounter .. ":" .. drop
	local d = drops[key]
	-- Told again after it was decided: nothing new.
	if d and (d.decided or d.old) then return end
	local info = get(encounter, drop)
	if type(info) ~= "table" then return end
	local link = readable(info.itemHyperlink)
	if type(link) ~= "string" then return end
	if not d then
		count = count + 1
		d = { order = count }
		drops[key] = d
	end
	if not fresh(info) then
		d.old = true
		return
	end
	d.link, d.all = link, {}
	for _, r in ipairs(type(info.rollInfos) == "table" and info.rollInfos or {}) do
		d.all[#d.all + 1] = person(r)
	end
	local winner = person(info.winner)
	if winner then
		-- The list may mark them too; the drop's own word counts.
		for _, p in ipairs(d.all) do p.won = p.name == winner.name and p.you == winner.you end
		winner.won = true
		d.winner = winner
	end
	if winner or readable(info.allPassed) == true then
		d.decided = true
		if C_Timer then expire(key, d) end
	end
	ns.Fire("LOOT_RESULTS")
end

local function onClear()
	drops = {}
	ns.Fire("LOOT_RESULTS")
end

-- An item by its ID and random suffix (Party.RollItem).
local function itemKey(link)
	return ns.Party and ns.Party.RollItem and ns.Party.RollItem(link) or link
end

function LR.Choices(link)
	local found
	for _, d in pairs(drops) do
		if d.link and not d.decided and not d.old and itemKey(d.link) == itemKey(link) then
			if found then return nil end
			found = d
		end
	end
	local out = {}
	for _, p in ipairs(found and found.all or {}) do
		if p.pick and not p.you then out[#out + 1] = p end
	end
	return #out > 0 and out or nil
end

function LR.Cards()
	local out = {}
	for _, d in pairs(drops) do
		if d.decided and not d.gone then
			local you
			for _, p in ipairs(d.all) do if p.you then you = p end end
			out[#out + 1] = { link = d.link, order = d.order, drop = d, result = { winner = d.winner, you = you, all = d.all } }
		end
	end
	table.sort(out, function(a, b) return a.order < b.order end)
	-- The newest when a boss leaves more than fit.
	while #out > MOST do table.remove(out, 1) end
	return out
end

function LR.Keep(card, hovered)
	if card and card.drop then card.drop.kept = hovered end
end

local WORD = {
	need = { "success", function() return NEED or L["Need"] end },
	greed = { "accent", function() return GREED or L["Greed"] end },
	transmog = { "textDim", function() return L["Transmog"] end },
	pass = { "textMuted", function() return PASS or L["Pass"] end },
}

-- `tip`: for the game's tooltip, which is dark in every look (Theme.TipColor).
local function hex(r, g, b)
	local function byte(v) return math.floor(v * 255 + 0.5) end
	return ("|cff%02x%02x%02x"):format(byte(r), byte(g), byte(b))
end

function LR.Name(p, tip)
	if p.you then return L["You"] end
	local r, g, b
	if type(p.class) == "string" then r, g, b = Theme.ClassColor(p.class) end
	if not r then return p.name end
	if not tip then r, g, b = Theme.Legible(r, g, b) end
	return hex(r, g, b) .. p.name .. "|r"
end

function LR.Choice(p, tip)
	local w = WORD[p.pick or ""]
	if not w then return L["No roll"] end
	local color = tip and hex(Theme.TipColor(w[1])) or "|c" .. Theme.Hex(w[1])
	return color .. w[2]() .. (p.roll and " " .. p.roll or "") .. "|r"
end

local function sync()
	local on = LR.On()
	local want = on and ns.RegisterEvent or ns.UnregisterEvent
	want("LOOT_HISTORY_UPDATE_DROP", onDrop)
	want("LOOT_HISTORY_CLEAR_HISTORY", onClear)
	if not on and next(drops) then onClear() end
end

ns.OnLogin(sync)
local WATCHED = { [""] = true, party = true, ["party.rollResults"] = true, ui = true, ["ui.mode"] = true }
ns.On("SETTING_CHANGED", function(path)
	if path == nil or WATCHED[path] then sync() end
end)
