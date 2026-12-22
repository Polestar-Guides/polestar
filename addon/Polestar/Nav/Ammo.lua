local ADDON, ns = ...
local Nearby, Compat = ns.Nav.nearby, ns.Compat

-- Stocked projectile tiers from the Forever merchant catalogue, ordered by power.
-- Entries hold the item id and minimum player level. The last tier is sold by
-- the Alterac Valley supply officers to Honored players (items 19316 and 19317).
local ARROWS = { { 2512, 1 }, { 2515, 10 }, { 3030, 25 }, { 11285, 40 }, { 19316, 51 } }
local BULLETS = { { 2516, 1 }, { 2519, 10 }, { 3033, 25 }, { 11284, 40 }, { 19317, 51 } }
local AMMO = { [2] = ARROWS, [3] = BULLETS, [18] = ARROWS } -- bow, gun, crossbow
local ALTERAC = { Alliance = 730, Horde = 729 } -- Stormpike Guard, Frostwolf Clan

-- All eligible tiers let the seller search fall back to a lower tier when
-- the best projectile has no matching merchant.
function Nearby.AmmoChoices(includeAlterac)
	local Client = ns.QoL and ns.QoL.Client
	if not Client then return nil, "weapon" end
	local classID, subclassID = Compat.ItemKind(Client.WornID(Client.RANGED_SLOT))
	local tiers = classID == 2 and AMMO[subclassID]
	if not tiers then return nil, "weapon" end

	local level = UnitLevel("player") or 0
	local last = #tiers - 1
	if includeAlterac and level >= tiers[#tiers][2] then
		local factionID = ALTERAC[UnitFactionGroup("player")]
		local standing = factionID and Compat.GetFactionStanding(factionID)
		if standing and standing >= 6 then last = #tiers end -- Honored
	end
	local choices = {}
	for rank = 1, last do
		local tier = tiers[rank]
		if level < tier[2] then break end
		choices[tier[1]] = { benefit = rank }
	end
	return choices
end
