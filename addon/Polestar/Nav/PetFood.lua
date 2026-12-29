local ADDON, ns = ...
local Nearby = ns.Nav.nearby

-- Foods in ShadowClasse's Forever merchant catalog, grouped by the pet diet
-- recorded in its FoodDB. Item levels come from the client. Merchant
-- availability and price come from Polestar's item and vendor records.
local foods = {
	meat = { 117, 2287, 3770, 3771, 4599, 8952 },
	fish = { 787, 4592, 4593, 4594, 4603, 6289, 6303, 6308, 6362, 6887, 8957, 8959, 21552 },
	cheese = { 414, 422, 1707, 2070, 3927, 8932 },
	bread = { 4540, 4541, 4542, 4544, 4601, 8950, 16169 },
	fungus = { 4604, 4605, 4606, 4607, 4608, 8948 },
	fruit = { 4536, 4537, 4538, 4539, 4602, 8953, 16168, 21030, 21031, 21033, 22324 },
}

local dietNames = {
	meat = "meat", viande = "meat", viandes = "meat",
	fish = "fish", poisson = "fish", poissons = "fish",
	cheese = "cheese", fromage = "cheese", fromages = "cheese",
	bread = "bread", pain = "bread", pains = "bread",
	fungus = "fungus", mushrooms = "fungus", champignon = "fungus", champignons = "fungus",
	fruit = "fruit", fruits = "fruit",
}

local function addDiet(diets, depth, ...)
	for i = 1, select("#", ...) do
		local value = select(i, ...)
		if type(value) == "table" and depth < 3 then
			for k, v in pairs(value) do
				addDiet(diets, depth + 1, v == true and k or v)
			end
		elseif type(value) == "string" then
			for text in value:lower():gmatch("[^,;/]+") do
				local diet = dietNames[text:match("^%s*(.-)[%s%.]*$")]
				if diet then diets[diet] = true end
			end
		end
	end
end

-- Estimate food strength from the Classic Feed Pet level bands. The
-- player's level and the item's required player level are unrelated.
local function strength(petLevel, itemLevel)
	local difference = petLevel - itemLevel
	if difference <= 5 then return 3 end
	if difference <= 10 then return 2 end
	if difference <= 14 then return 1 end
end

local function sold(id)
	local item = ns.Codex and ns.Codex.Item(id)
	if not item or item.status == "retired" then return false end
	for _, source in ipairs(item.sources or {}) do
		if source.type == "vendor" and source.npc then return true end
	end
	return false
end

-- Returns viable foods and their estimated strength. Route preferences are
-- applied to the individual offers by the caller. Prices belong to specific
-- offers and must not be inferred from the item's sell-to-vendor value.
-- A third result reports uncached item data so another click can retry.
function Nearby.PetFoodChoices()
	local getDiet = C_PetInfo and C_PetInfo.GetPetFoodTypes or GetPetFoodTypes
	if not UnitExists("pet") then return nil, "pet" end
	if not getDiet then return nil, "diet" end
	local petLevel = UnitLevel("pet")
	if type(petLevel) ~= "number" or petLevel < 1 then return nil, "pet" end
	local diets = {}
	local ok, a, b, c, d, e, f = pcall(getDiet)
	if not ok then return nil, "diet" end
	addDiet(diets, 0, a, b, c, d, e, f)
	if not next(diets) then return nil, "diet" end

	local choices, pending = {}, false
	local itemInfo = C_Item and C_Item.GetItemInfo or GetItemInfo
	if not itemInfo then return nil, "none" end
	for diet in pairs(diets) do
		for _, id in ipairs(foods[diet]) do
			if sold(id) then
				local _, _, _, level = itemInfo(id)
				if type(level) ~= "number" or level <= 0 then
					pending = true
				else
					local benefit = strength(petLevel, level)
					if benefit then choices[id] = { benefit = benefit } end
				end
			end
		end
	end
	if not next(choices) then return nil, "none", pending end
	return choices, nil, pending
end
