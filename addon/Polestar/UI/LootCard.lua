-- The card of a loot roll (UI/PartyLoot.lua stacks one per roll; #7345): the
-- item's icon and name, one chip with what to press, and a few words of why.
-- In Polestar's own parts (docs/DESIGN.md, "The Loot Roll Card").
--
--   LC.New(parent) -> card
--   LC.Set(card, d, width) -> its height
--       d = { link, pick = "need" | "greed" | nil, why, gain (percent | "e"),
--             others = "Ana: Need ..." | nil (what the others chose),
--             result (UI/LootResults.lua): who won, your own roll, and every
--                 roll on a hover }

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L

local LC = {}
UI.LootCard = LC

local floor, max, min = math.floor, math.max, math.min
local ICON, GAP = 32, 8

local CHIP = {
	need = { "success", function() return NEED or L["Need"] end },
	greed = { "accent", function() return GREED or L["Greed"] end },
}

-- The item's quality colour from its link, r, g, b (0-1) | nil.
local function quality(link)
	local r, g, b = link:match("|c%x%x(%x%x)(%x%x)(%x%x)|Hitem:")
	if not r then return nil end
	return tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255
end

-- Every roll of a decided item, on a hover.
local function tip(c)
	local d = c.psData
	if not (d and d.result) then return end
	local lines = {}
	for i, p in ipairs(d.result.all) do lines[i] = { left = UI.LootResults.Name(p), right = UI.LootResults.Choice(p) } end
	if #lines > 0 then W.Tooltip(c, "ANCHOR_RIGHT", d.link:match("%[(.-)%]") or "", lines) end
end

function LC.New(parent)
	local c = CreateFrame("Frame", nil, parent)
	c.Edge = c:CreateTexture(nil, "BORDER")
	c.Edge:SetTexture(Theme.Media("white"))
	c.Edge:SetSize(ICON, ICON)
	c.Edge:SetPoint("TOPLEFT", c, "TOPLEFT", 0, 0)
	c.Ground = W.Tex(c, "ARTWORK", nil, "panel")
	c.Ground:SetPoint("TOPLEFT", c.Edge, "TOPLEFT", 1, -1)
	c.Ground:SetPoint("BOTTOMRIGHT", c.Edge, "BOTTOMRIGHT", -1, 1)
	c.Icon = c:CreateTexture(nil, "ARTWORK", nil, 1)
	c.Chip = W.Chip(c)
	c.Name = W.Text(c, "label", "text")
	c.Why = W.Text(c, "small", "text")
	c.Others = W.Text(c, "small", "textDim")
	c:SetScript("OnEnter", tip)
	c:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	return c
end

function LC.Set(c, d, width)
	c.psData = d
	local id = ns.Gear.ItemID(d.link)
	local icon = id and ns.Compat.ItemIcon and ns.Compat.ItemIcon(id)
	-- A glyph stands in, smaller, for an item the client has no icon of yet.
	local inset = icon and 1 or 8
	c.Icon:SetTexture(icon or Theme.VerbIcon("collect"))
	c.Icon:ClearAllPoints()
	c.Icon:SetPoint("TOPLEFT", c.Edge, "TOPLEFT", inset, -inset)
	c.Icon:SetPoint("BOTTOMRIGHT", c.Edge, "BOTTOMRIGHT", -inset, inset)
	if icon then
		c.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		W.Uncolor(c.Icon)
		c.Icon:SetVertexColor(1, 1, 1, 1)
	else
		c.Icon:SetTexCoord(0, 1, 0, 1)
		W.Color(c.Icon, "textDim")
	end
	local r, g, b = quality(d.link)
	if r then
		W.Uncolor(c.Edge)
		c.Edge:SetVertexColor(r, g, b, 0.9)
		W.Uncolor(c.Name)
		c.Name:SetTextColor(Theme.Legible(r, g, b))
	else
		W.Color(c.Edge, "border")
		W.Color(c.Name, "text")
	end
	c.Name:SetText(d.link:match("%[(.-)%]") or "")

	local chip = CHIP[d.pick or ""]
	local room = width - ICON - GAP
	c.Chip:ClearAllPoints()
	c.Chip:SetPoint("TOPRIGHT", c, "TOPRIGHT", 0, -(ICON - W.CHIP_H) / 2)
	if chip then
		room = room - W.SetChip(c.Chip, chip[2](), chip[1]) - GAP
	else
		c.Chip:Hide()
	end
	-- The name on the icon's middle, or above the line of why.
	c.Name:ClearAllPoints()
	c.Why:ClearAllPoints()
	c.Name:SetWidth(room)
	c.Why:SetWidth(room)
	local why = d.why or ""
	if type(d.gain) == "number" then
		why = why .. "  |c" .. Theme.Hex("success") .. ("+%d%%"):format(max(1, min(floor(d.gain + 0.5), 999))) .. "|r"
	end
	local others = d.others
	if d.result then
		local LR, win, you = UI.LootResults, d.result.winner, d.result.you
		if not win then
			why = L["Everyone passed"]
		else
			why = (win.you and L["You won"] or (L["%s won"]):format(LR.Name(win))) .. "  " .. LR.Choice(win)
			if you and you.pick and not win.you then others = (L["%s: %s"]):format(LR.Name(you), LR.Choice(you)) end
		end
	end
	-- Only a result takes the mouse (its hover); a roll's card lets clicks through.
	c:EnableMouse(d.result ~= nil)
	c.Why:SetText(why)
	c.Why:SetShown(why ~= "")
	if why ~= "" then
		c.Name:SetPoint("TOPLEFT", c.Edge, "TOPRIGHT", GAP, 0)
		c.Why:SetPoint("BOTTOMLEFT", c.Edge, "BOTTOMRIGHT", GAP, 0)
	else
		c.Name:SetPoint("LEFT", c.Edge, "RIGHT", GAP, 0)
	end

	-- What the others chose, or your own roll beside the winner's.
	local h = ICON
	c.Others:SetShown(others ~= nil)
	if others then
		c.Others:SetText(others)
		c.Others:SetWidth(width - ICON - GAP)
		c.Others:ClearAllPoints()
		c.Others:SetPoint("TOPLEFT", c.Edge, "BOTTOMRIGHT", GAP, -4)
		h = h + 4 + floor(c.Others:GetStringHeight() + 0.5)
	end
	c:SetSize(width, h)
	c:Show()
	return h
end
