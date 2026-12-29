local ADDON, ns = ...
local N = ns.Nav.nearby

ns.RegisterDefaults("nav", { ammoNearest = false, ammoAlterac = false, petFoodMode = "balanced" })

-- Pick one suitable product per merchant. Vendor cost is the catalogue
-- price, not a quote with this character's discounts. Never infer a zero price.
local function better(a, b)
	if not b or a.benefit ~= b.benefit then return not b or a.benefit > b.benefit end
	if a.price ~= b.price then return a.price < b.price end
	return a.id < b.id
end

function N.SupplyPlaces(key, places, preference)
	local choices, why, pending, mode
	if key == "petfood" then
		mode = ns.Get("nav.petFoodMode")
		choices, why, pending = N.PetFoodChoices()
	else
		mode = preference or (ns.Get("nav.ammoNearest") and "nearest" or "best")
		choices, why = N.AmmoChoices(ns.Get("nav.ammoAlterac"))
	end
	if not choices then return nil, pending and "loading" or why end
	local offers = {}
	for id, choice in pairs(choices) do
		local item = ns.Codex.Item(id)
		for _, src in ipairs(item and item.status ~= "retired" and item.sources or {}) do
			if src.type == "vendor" and src.npc and not src.limited then
				local price = type(src.cost) == "number" and src.cost > 0 and src.cost or math.huge
				local offer = { id = id, name = item.name, benefit = choice.benefit, price = price }
				if better(offer, offers[src.npc]) then offers[src.npc] = offer end
			end
		end
	end
	local out, highest = {}, 0
	for _, place in ipairs(places) do
		local offer = offers[place.id]
		if offer and (mode ~= "best" or offer.benefit >= highest) then
			if mode == "best" and offer.benefit > highest then out, highest = {}, offer.benefit end
			-- Never put the current pet, weapon or level into the shared place cache.
			local p = {}
			for k, v in pairs(place) do p[k] = v end
			p.product, p.balanced = offer, mode == "balanced"
			out[#out + 1] = p
		end
	end
	if #out == 0 then return nil, pending and "loading" or "none" end
	return out
end

-- Compare against the fastest route, not the previous candidate. This caps
-- the entire detour at 20 seconds even when several food tiers are nearby.
function N.BalancedFood(times, fastest, seconds)
	local best, travel = fastest, seconds
	for p, t in pairs(times) do
		if t <= seconds + 20 then
			local a, b = p.product, best.product
			if a.benefit > b.benefit or (a.benefit == b.benefit and
				(t < travel or (t == travel and (a.price < b.price or (a.price == b.price and p.id < best.id))))) then
				best, travel = p, t
			end
		end
	end
	return best, travel
end
