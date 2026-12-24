-- The card of a loot roll (UI/PartyLoot.lua stacks one per roll; #7345): the
-- item's icon and name, what to press as a chip, and one short line of why.
-- In Polestar's own parts (docs/DESIGN.md, "The Loot Roll Card"): Need in the
-- gain's green, Greed in the accent, a level to wait for in the warning's.
-- When more than one of you gains, a bar each, the biggest gain on top.
--
--   LC.New(parent) -> card
--   LC.Set(card, d, width) -> its height
--       d = { link, pick = "need" | "greed" | "later" | nil, detail, why
--             , rows = { { name, unit, you, gain (percent | "e") }, ... }
--           }

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L

local LC = {}
UI.LootCard = LC

local floor, max = math.floor, math.max
local ICON, GAP = 32, 8
local BAR_H, NAME_W, GAIN_LEAST = 6, 64, 36

local CHIP = {
	need = { "success", function() return NEED or L["Need"] end },
	greed = { "accent", function() return GREED or L["Greed"] end },
	later = { "warning", function(detail) return detail end },
}

-- The item's quality colour from its link, r, g, b (0-1) | nil.
local function quality(link)
	local r, g, b = link:match("|c%x%x(%x%x)(%x%x)(%x%x)|Hitem:")
	if not r then return nil end
	return tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255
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
	c.rows = {}
	return c
end

local function row(c, i)
	local r = c.rows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, c)
	r.Name = W.Text(r, "small", "text")
	r.Name:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.Name:SetWidth(NAME_W)
	r.Gain = W.Text(r, "number", "text")
	r.Gain:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Gain:SetJustifyH("RIGHT")
	r.Bar = W.ProgressLine(r, BAR_H)
	r.Bar:SetPoint("LEFT", r.Name, "RIGHT", GAP, 0)
	c.rows[i] = r
	return r
end

-- A member's name in their class's colour; yours in the text's.
function LC.NameOf(e)
	if e.you then return L["You"] end
	local file = e.unit and UnitClass and ns.Compat.Readable((select(2, UnitClass(e.unit))))
	local r, g, b
	if file then r, g, b = Theme.ClassColor(file) end
	if not r then return e.name end
	return ("|cff%02x%02x%02x%s|r"):format(floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5), e.name)
end

-- A gain in a few characters: "+40%", or "new slot" where nothing is worn.
function LC.GainOf(gain)
	return gain == "e" and L["new slot"] or (ns.Gear.GainText(gain))
end

local function fillRows(c, rows, width)
	-- The bars line up with the item's name, in what the widest gain leaves.
	local left = ICON + GAP
	width = width - left
	local top, gainW = 0, GAIN_LEAST
	for i, e in ipairs(rows) do
		local r = row(c, i)
		r.Name:SetText(LC.NameOf(e))
		r.Gain:SetText(LC.GainOf(e.gain))
		top = max(top, e.gain == "e" and 0 or e.gain)
		gainW = max(gainW, floor(r.Gain:GetStringWidth() + 1.5))
	end
	local barW = max(20, width - NAME_W - gainW - GAP * 2)
	local y = ICON + GAP
	for i, e in ipairs(rows) do
		local r = c.rows[i]
		r.Bar:SetWidth(barW)
		local h = max(16, floor(r.Name:GetStringHeight() + 4.5))
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", c, "TOPLEFT", left, -y)
		r:SetSize(width, h)
		-- The one it helps most in the gain's green, the rest quiet.
		W.Color(r.Gain, i == 1 and "success" or "textDim")
		W.Color(r.Bar.Fill, i == 1 and "success" or "textMuted")
		W.SetProgress(r.Bar, e.gain == "e" and 1 or (top > 0 and e.gain / top or 0), barW)
		r:Show()
		y = y + h
	end
	return y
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
		room = room - W.SetChip(c.Chip, chip[2](d.detail), chip[1]) - GAP
	else
		c.Chip:Hide()
	end
	-- The name on the icon's middle, or above the line of why.
	c.Name:ClearAllPoints()
	c.Why:ClearAllPoints()
	c.Name:SetWidth(room)
	c.Why:SetWidth(room)
	c.Why:SetText(d.why or "")
	c.Why:SetShown(d.why ~= nil)
	if d.why then
		c.Name:SetPoint("TOPLEFT", c.Edge, "TOPRIGHT", GAP, 0)
		c.Why:SetPoint("BOTTOMLEFT", c.Edge, "BOTTOMRIGHT", GAP, 0)
	else
		c.Name:SetPoint("LEFT", c.Edge, "RIGHT", GAP, 0)
	end

	local h = ICON
	local rows = d.rows or {}
	if #rows > 0 then h = fillRows(c, rows, width) end
	for i = #rows + 1, #c.rows do c.rows[i]:Hide() end
	c:SetSize(width, h)
	c:Show()
	return h
end
