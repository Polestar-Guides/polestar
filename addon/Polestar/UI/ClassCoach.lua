-- Read-only leveling coach.
local _, ns = ...
local UI, W, L = ns.UI, ns.Widgets, ns.L
local Coach = {}
UI.ClassCoach = Coach
local key = "ClassCoach"
local title = L["Class Coach"]
local root, shell, summary
local chains = {
	WARLOCK = {{172,"Corruption"},{689,"Drain Life"},{1454,"Life Tap"},{980,"Bane of Agony"},{1120,"Drain Soul"}},
	HUNTER = {{1978,"Serpent Sting"},{3044,"Arcane Shot"},{136,"Mend Pet"}},
}
local function ranks(class, level)
	local S = ns.QoL and ns.QoL.Spells
	local C = ns.Compat
	local data = chains[class] and S and S.Data and S.Data(class)
	local out = {}
	for _, entry in ipairs(chains[class] or {}) do
		local rows, id = {}, entry[1]
		for _, row in pairs(data and data.byId or {}) do
			local p, hops = row, 0
			while p and p.id ~= id and p.prev ~= 0 and hops < 30 do
				p, hops = data.byId[p.prev], hops + 1
			end
			if p and p.id == id then rows[#rows+1] = row end
		end
		table.sort(rows, function(a,b) return a.rank < b.rank end)
		local learned, nextRank = 0
		for _, row in ipairs(rows) do
			if C.IsSpellKnown(row.id) then learned = math.max(learned, row.rank) end
		end
		for _, row in ipairs(rows) do
			if row.rank > learned then nextRank = row; break end
		end
		local name = C.SpellName(id) or L[entry[2]]
		if nextRank then
			local state = nextRank.level <= level and L["Check trainer"] or string.format(L["Level %d"], nextRank.level)
			out[#out+1] = string.format(L["%s: rank %d (%s)"], name, nextRank.rank, state)
		end
	end
	return out
end

local function ammo()
	local C, Q = ns.Compat, ns.QoL
	local client = Q and Q.Client
	local restock = Q and Q.Restock
	if not (client and restock and client.RANGED_SLOT) then return nil end
	local id = client.WornID(client.RANGED_SLOT)
	local class, sub
	if id then class, sub = client.ItemKind(id) end
	local shoots = class == 2 and ((sub == 3 and 3) or ((sub == 2 or sub == 18) and 2))
	if not shoots then return nil end
	local count = 0
	for bag = 0, client.NumBags() do
		for slot = 1, client.NumSlots(bag) do
			local info = client.SlotInfo(bag, slot)
			local item = info and C.Readable(info.itemID)
			if item and restock.KindOf(item, shoots) == "ammo" then
				count = count + (tonumber(C.Readable(info.stackCount)) or 0)
			end
		end
	end
	return count
end

function Coach.Read()
	local C, G = ns.Compat, ns.Gear
	local p = G and G.GetPlayer and G.GetPlayer() or {}
	local class, level = p.class, p.level or 1
	local result = {class=class, level=level, lines={}}
	local out = result.lines
	if class == "WARLOCK" then
		out[#out+1] = L["Affliction · Solo leveling"]
		if C.IsSpellKnown(172) or C.KnowsSpellNamed(L["Corruption"]) then
			out[#out+1] = L["Send your demon first. Apply Corruption; add Bane of Agony if it will have time to tick. Finish weak targets with your wand, or use Drain Life when you need healing. Don't refresh damage-over-time spells on a nearly dead target."]
		else
			out[#out+1] = L["Until you learn Corruption, open with your trained damage spells. Use your demon if summoned, and use your wand if you have one."]
		end
		if C.IsSpellKnown(1454) then out[#out+1] = L["Life Tap between pulls when you have health to spare."] end
		if C.IsSpellKnown(1120) or C.KnowsSpellNamed(L["Drain Soul"]) then
			local shards = C.GetItemCount(6265, false)
			if type(shards) == "number" then
				out[#out+1] = string.format(L["Soul Shards in bags: %d."], shards)
				if shards < 3 then out[#out+1] = L["Low on shards. End an XP-granting fight while channeling Drain Soul to replenish them."] end
			end
		end
	elseif class == "HUNTER" then
		out[#out+1] = L["Hunter · Ammo and pet"]
		local count = ammo()
		if count then
			out[#out+1] = string.format(L["Compatible ammo in bags: %d."], count)
			if count <= 100 then out[#out+1] = L["Low ammo. Restock before a long run."] end
		else
			out[#out+1] = L["No equipped bow, gun, or crossbow detected. Check your ranged slot to track compatible ammo."]
		end
		if level < 10 then out[#out+1] = L["At level 10, look for your class pet-training quests."]
		else out[#out+1] = L["Check Beast Training for ranks your pet family can learn. A new rank may require taming a beast that teaches it, then spending training points."] end
	else
		out[#out+1] = L["Class Coach currently has Affliction Warlock and Hunter leveling advice."]
	end
	local upcoming = ranks(class, level)
	if #upcoming > 0 then
		out[#out+1] = L["Priority spell ranks"]
		for _, entry in ipairs(upcoming) do out[#out+1] = entry end
	end
	return result
end

local function draw()
	if not root then return end
	local state = Coach.Read()
	Coach.Current = state
	W.ShellTitle(shell,title,string.format(L["Level %d · read-only advice"],state.level))
	summary:SetText(table.concat(state.lines, "\n\n"))
end

local function build(parent, win)
	root, shell = parent, win
	local pad = W.SHELL.pad
	local scroll = W.Scroll(parent)
	scroll:SetPoint("TOPLEFT",parent,"TOPLEFT",pad,-14)
	scroll:SetPoint("BOTTOMRIGHT",parent,"BOTTOMRIGHT",-pad,-14)
	summary = W.Text(scroll.Child,"body","text")
	summary:SetPoint("TOPLEFT",scroll.Child,"TOPLEFT",0,0)
	summary:SetPoint("TOPRIGHT",scroll.Child,"TOPRIGHT",-12,0)
	summary:SetJustifyH("LEFT")
	summary:SetJustifyV("TOP")
	summary:SetWordWrap(true)
	parent:HookScript("OnSizeChanged", function()
		scroll.Child:SetWidth(math.max(1,root:GetWidth()-pad*2))
		W.SetScrollContent(scroll,math.max(450,summary:GetStringHeight()+24))
	end)
	Coach.Layout=function()
		scroll.Child:SetWidth(math.max(1,root:GetWidth()-pad*2))
		W.SetScrollContent(scroll,math.max(450,summary:GetStringHeight()+24))
	end
end

local queued
local function refresh()
	if queued or not root or not root:IsVisible() then return end
	queued=true
	C_Timer.After(0,function()
		queued=nil
		if root:IsVisible() then draw();Coach.Layout() end
	end)
end
for _, event in ipairs({"PLAYER_LEVEL_UP","SPELLS_CHANGED","LEARNED_SPELL_IN_TAB","BAG_UPDATE_DELAYED","PLAYER_EQUIPMENT_CHANGED"}) do
	ns.RegisterEvent(event,refresh)
end
function Coach.Show()
	if UI.ShowPicker then UI.ShowPicker() end
	if UI.Picker and UI.Picker.ShowSection then UI.Picker.ShowSection(key) end
end
ns.RegisterCommand("coach",Coach.Show,title)
UI.RegisterSection({key=key,label=title,order=47,icon="icon-skill",build=build,render=function() draw();Coach.Layout() end})
