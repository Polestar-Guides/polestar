-- Russian (ruRU): the guide forever/professions/tailoring-enchanting (forever/professions/tailoring-enchanting.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Tailoring
	-- {skill:197} Tailoring
	["Learn {skill:197}"] = "Изучите: {skill:197}",
	["No character level needed."] = "Уровень персонажа не важен.",

	-- Step 2: Learn Enchanting
	-- {skill:333} Enchanting
	["Learn {skill:333}"] = "Изучите: {skill:333}",

	-- Step 3: Buy 28 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 28 {item:2320}"] = "Купите: {item:2320} × 28",
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["For 28 Linen Belts."] = "На 28 льняных поясов.",

	-- Step 4: Get 60 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 60 {item:2589}"] = "Соберите: {item:2589} × 60",
	["For 30 Bolts of Linen Cloth."] = "На 30 рулонов льняной ткани.",

	-- Step 5: Craft 30 Bolts of Linen Cloth · keep them for the belts
	["Craft 30 Bolts of Linen Cloth · keep them for the belts"] = "Сделайте 30 рулонов льняной ткани и сохраните их для поясов",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 30."] = "Так вы поднимете навык «{skill:197}» примерно до 30.",

	-- Step 7: Get 56 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 56 {item:2589}"] = "Соберите: {item:2589} × 56",
	["For 28 Bolts of Linen Cloth, if yours are gone."] = "На 28 рулонов льняной ткани, если у вас их не осталось.",

	-- Step 8: Craft 28 Bolts of Linen Cloth
	["Craft 28 Bolts of Linen Cloth"] = "Сделайте 28 рулонов льняной ткани",
	["Only if the ones made earlier are gone."] = "Только если у вас не осталось ничего из сделанного ранее.",

	-- Step 9: Learn Linen Belt
	-- {spell:8776} Linen Belt
	["Learn {spell:8776}"] = "Изучите рецепт «{spell:8776}»",

	-- Step 10: Craft 28 Linen Belts until 55
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["Craft 28 Linen Belts until 55"] = "Сшейте 28 льняных поясов, чтобы поднять навык до 55",

	-- Step 11: Buy 1 Copper Rod
	-- {item:6217} Copper Rod
	["Buy 1 {item:6217}"] = "Купите: {item:6217} × 1",
	-- {item:6218} Runed Copper Rod
	["For 1 {item:6218}."] = "Из него получится 1 {item:6218}.",

	-- Step 12: Buy 19 Motes of Magic
	["Buy 19 Motes of Magic"] = "Купите 19 частиц магии",
	["For the crafts to 70."] = "Для повышения навыка до 70.",

	-- Step 13: Craft 1 Runed Copper Rod
	-- {item:6218} Runed Copper Rod
	["Craft 1 {item:6218}"] = "Изготовьте: {item:6218} × 1",
	["A tool: it stays in your bags; every enchant needs it."] = "Оставьте жезл в сумках: он нужен для наложения любых чар.",

	-- Step 14: Disenchant green items until 20 · Disenchant: Professions tab (K by default)
	["Disenchant green items until 20 · Disenchant: Professions tab (K by default)"] = "Распыляйте зелёные предметы до навыка 20 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	["Nearly every item gives a point below 20."] = "Пока навык ниже 20, почти каждый предмет даёт очко навыка.",
	["from quests and mobs"] = "за задания и с противников",
	["Disenchant greens you have"] = "Распылите зелёные предметы, которые у вас есть",
	["Auction House · item level 5-15"] = "Аукцион · Уровень предмета: 5–15",
	["Buy cheap greens"] = "Купите дешёвые зелёные предметы",
	["They get you to 20"] = "На них вы поднимете навык до 20",
	["Skip to the bracer enchants"] = "Перейдите сразу к чарам для наручей",

	-- Step 15: Buy 18 Motes of Magic
	["Buy 18 Motes of Magic"] = "Купите 18 частиц магии",
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["For 18 {spell:7418}."] = "Чтобы 18 раз наложить «{spell:7418}».",

	-- Step 16: Craft 18 Enchant Bracer - Inferior Stamina until 20
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["Craft 18 {spell:7418} until 20"] = "Наложите «{spell:7418}» 18 раз, чтобы поднять навык до 20",
	["Only if disenchanting didn't get you to 20."] = "Только если распылением не удалось поднять навык до 20.",

	-- Step 17: Get 50 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 50 {item:10940} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:10940} × 50 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["For 50 {spell:7420}."] = "Чтобы 50 раз наложить «{spell:7420}».",

	-- Step 18: Learn Enchant Chest - Inferior Stamina
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Learn {spell:7420}"] = "Изучите «{spell:7420}»",

	-- Step 19: Craft 50 Enchant Chest - Inferior Stamina until 70
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 50 {spell:7420} until 70"] = "Наложите «{spell:7420}» 50 раз, чтобы поднять навык до 70",
	["Any chest piece you wear or carry takes them all."] = "Все чары можно по очереди наложить на один нагрудник — надетый или из сумки.",

	-- Step 20: Buy 82 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 82 {item:2321}"] = "Купите: {item:2321} × 82",
	["For the crafts to 140."] = "Для изделий, на которых вы поднимете портняжное дело до 140.",

	-- Step 21: Buy 10 Blue Dye
	-- {item:6260} Blue Dye
	["Buy 10 {item:6260}"] = "Купите: {item:6260} × 10",
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["For 5 Azure Silk Hoods."] = "Для 5 лазурных шелковых капюшонов.",

	-- Step 22: Get 111 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 111 {item:2592}"] = "Запаситесь материалом: {item:2592} × 111",
	["For 37 Bolts of Woolen Cloth."] = "Для 37 рулонов шерсти.",

	-- Step 23: Train Journeyman Tailoring
	-- {skill:197} Tailoring
	["Train Journeyman {skill:197}"] = "Освойте ранг «Подмастерье» в профессии «{skill:197}»",

	-- Step 24: Train Journeyman Enchanting
	-- {skill:333} Enchanting
	["Train Journeyman {skill:333}"] = "Освойте ступень «Подмастерье» в профессии «{skill:333}»",

	-- Step 25: Learn Bolt of Woolen Cloth
	-- {spell:2964} Bolt of Woolen Cloth
	["Learn {spell:2964}"] = "Изучите рецепт «{spell:2964}»",

	-- Step 26: Learn Woolen Cape
	-- {spell:2402} Woolen Cape
	["Learn {spell:2402}"] = "Изучите рецепт «{spell:2402}»",
	["For 80-95: taught now, saving a trip."] = "Для навыка 80–95. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 27: Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders
	["Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders"] = "Изготовьте 37 рулонов шерсти и сохраните их для накидок и наплечников",
	["No points past 75 until Journeyman."] = "Без ранга «Подмастерье» навык не поднимется выше 75.",

	-- Step 28: Buy 32 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 32 {item:2321}"] = "Купите: {item:2321} × 32",
	["For the crafts to 100."] = "Для изготовления предметов до навыка 100.",

	-- Step 29: Get 66 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 66 {item:2592}"] = "Запаситесь материалом: {item:2592} × 66",
	["For 22 Bolts of Woolen Cloth, if yours are gone."] = "Для 22 рулонов шерсти, если прежние закончились.",

	-- Step 30: Learn Bolt of Woolen Cloth
	["Taught at 55, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 55.",

	-- Step 31: Craft 22 Bolts of Woolen Cloth
	["Craft 22 Bolts of Woolen Cloth"] = "Изготовьте 22 рулона шерсти",

	-- Step 33: Craft 22 Woolen Capes until 95
	-- plural, as words: Woolen Capes = {spell:2402} Woolen Cape
	["Craft 22 Woolen Capes until 95"] = "Сшейте 22 шерстяные накидки, чтобы поднять навык до 95",
	["These carry on from wherever the bolts left you."] = "Переходите к накидкам независимо от того, до какого значения вы подняли навык на рулонах.",

	-- Step 34: Get 45 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 45 {item:2592}"] = "Запаситесь материалом: {item:2592} × 45",
	["For 15 Bolts of Woolen Cloth, if yours are gone."] = "Для 15 рулонов шерсти, если прежние закончились.",

	-- Step 36: Craft 15 Bolts of Woolen Cloth
	["Craft 15 Bolts of Woolen Cloth"] = "Изготовьте 15 рулонов шерсти",

	-- Step 37: Learn Double-stitched Woolen Shoulders
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Learn {spell:3848}"] = "Изучите рецепт «{spell:3848}»",

	-- Step 38: Craft 5 Double-stitched Woolen Shoulders until 100
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Craft 5 {spell:3848} until 100"] = "Сшейте 5 пар по рецепту «{spell:3848}», чтобы поднять навык до 100",

	-- Step 39: Get 220 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 220 {item:4306}"] = "Запаситесь материалом: {item:4306} × 220",
	["For 55 Bolts of Silk Cloth."] = "Для 55 рулонов шелка.",

	-- Step 40: Learn Bolt of Silk Cloth
	-- {spell:3839} Bolt of Silk Cloth
	["Learn {spell:3839}"] = "Изучите рецепт «{spell:3839}»",

	-- Step 41: Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs
	["Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs"] = "Изготовьте 55 рулонов шелка и сохраните их для капюшонов и сумок",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 120."] = "На рулонах вы поднимете навык «{skill:197}» примерно до 120.",

	-- Step 42: Buy 5 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 5 {item:2321}"] = "Купите: {item:2321} × 5",

	-- Step 44: Get 40 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 40 {item:4306}"] = "Запаситесь материалом: {item:4306} × 40",
	["For 10 Bolts of Silk Cloth, if yours are gone."] = "Для 10 рулонов шелка, если прежние закончились.",

	-- Step 45: Learn Bolt of Silk Cloth
	["Taught at 100, earlier in the guide."] = "Этот рецепт изучают раньше по гайду, при навыке 100.",

	-- Step 46: Craft 10 Bolts of Silk Cloth
	["Craft 10 Bolts of Silk Cloth"] = "Изготовьте 10 рулонов шелка",

	-- Step 47: Learn Azure Silk Hood
	-- {spell:8760} Azure Silk Hood
	["Learn {spell:8760}"] = "Изучите рецепт «{spell:8760}»",

	-- Step 48: Craft 5 Azure Silk Hoods until 125
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["Craft 5 Azure Silk Hoods until 125"] = "Сшейте 5 лазурных шелковых капюшонов, чтобы поднять навык до 125",

	-- Step 49: Buy 45 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 45 {item:2321}"] = "Купите: {item:2321} × 45",
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["For 15 Small Silk Packs."] = "Для 15 маленьких шелковых сумок.",

	-- Step 50: Get 30 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 30 {item:4234}"] = "Запаситесь материалом: {item:4234} × 30",

	-- Step 51: Get 180 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 180 {item:4306}"] = "Запаситесь материалом: {item:4306} × 180",
	["For 45 Bolts of Silk Cloth, if yours are gone."] = "Для 45 рулонов шелка, если прежние закончились.",

	-- Step 53: Craft 45 Bolts of Silk Cloth
	["Craft 45 Bolts of Silk Cloth"] = "Изготовьте 45 рулонов шелка",

	-- Step 54: Learn Small Silk Pack
	-- {spell:3813} Small Silk Pack
	["Learn {spell:3813}"] = "Изучите рецепт «{spell:3813}»",

	-- Step 55: Craft 15 Small Silk Packs until 140
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["Craft 15 Small Silk Packs until 140"] = "Сшейте 15 маленьких шелковых сумок, чтобы поднять навык до 140",

	-- Step 56: Buy 40 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 40 {item:2321}"] = "Купите: {item:2321} × 40",
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["For 20 Crimson Silk Vests."] = "Для 20 багровых шелковых жилетов.",

	-- Step 57: Buy 74 Red Dye
	-- {item:2604} Red Dye
	["Buy 74 {item:2604}"] = "Купите: {item:2604} × 74",
	["For the crafts to 200."] = "Для изготовления предметов до навыка 200.",

	-- Step 58: Buy 100 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 100 {item:4291}"] = "Купите: {item:4291} × 100",

	-- Step 59: Get 115 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 115 {item:4338}"] = "Запаситесь материалом: {item:4338} × 115",
	["For 23 Bolts of Mageweave."] = "Для 23 рулонов магической ткани.",

	-- Step 60: Train Expert Tailoring
	-- {skill:197} Tailoring
	["Train Expert {skill:197}"] = "Освойте ранг «Умелец» в профессии «{skill:197}»",

	-- Step 61: Learn Bolt of Mageweave
	-- {spell:3865} Bolt of Mageweave
	["Learn {spell:3865}"] = "Изучите рецепт «{spell:3865}»",

	-- Step 62: Craft 23 Bolts of Mageweave · keep them for the leggings at 185
	["Craft 23 Bolts of Mageweave · keep them for the leggings at 185"] = "Изготовьте 23 рулона магической ткани и сохраните их для поножей на навыке 185",
	-- {item:4338} Mageweave Cloth
	["Each extra bolt for skill takes 5 more {item:4338}."] = "На каждый дополнительный рулон для повышения навыка нужен материал: {item:4338} × 5.",

	-- Step 63: Get 69 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 69 {item:10940} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:10940} × 69 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	["For the crafts to 109. Your greens give about 60."] = "Для повышения навыка до 109. Распылив свои зеленые предметы, вы получите около 60 ед. пыли.",

	-- Step 64: Learn Enchant Bracer - Minor Stamina
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Learn {spell:7457}"] = "Изучите «{spell:7457}»",
	["For 85-100: taught now, saving a trip."] = "Для навыка 85–100. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 65: Learn Enchant Cloak - Minor Protection
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Learn {spell:7771}"] = "Изучите «{spell:7771}»",
	["For 100-109: taught now, saving a trip."] = "Для навыка 100–109. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 66: Learn Enchant Chest - Inferior Stamina
	["Taught at 20, earlier in the guide."] = "По гайду вы уже изучили эти чары при навыке 20.",

	-- Step 67: Craft 21 Enchant Chest - Inferior Stamina until 85
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 21 {spell:7420} until 85"] = "Наложите «{spell:7420}» 21 раз, чтобы поднять навык до 85",

	-- Step 68: Craft 15 Enchant Bracer - Minor Stamina until 100
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Craft 15 {spell:7457} until 100"] = "Наложите «{spell:7457}» 15 раз, чтобы поднять навык до 100",

	-- Step 69: Craft 9 Enchant Cloak - Minor Protection until 109
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 9 {spell:7771} until 109"] = "Наложите «{spell:7771}» 9 раз, чтобы поднять навык до 109",
	["Any cloak you wear or carry takes them all."] = "Все чары можно по очереди наложить на один плащ — надетый или из сумки.",

	-- Step 70: Get 1 Shadowgem
	-- {item:1210} Shadowgem
	["Get 1 {item:1210}"] = "Добудьте: {item:1210} × 1",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}."] = "Понадобится, чтобы изготовить 1 {item:6339}.",

	-- Step 71: Get 1 Silver Rod
	-- {item:6338} Silver Rod
	["Get 1 {item:6338}"] = "Добудьте: {item:6338} × 1",

	-- Step 72: Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Lesser Magic Essences = {item:10938} Lesser Magic Essence
	["Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)"] = "Добудьте 4 простые магические субстанции · «Распыление» — на вкладке «Профессии» (по умолчанию K)",

	-- Step 73: Get 3 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 3 {item:10940} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:10940} × 3 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}. Your greens give about 3."] = "Для изготовления: {item:6339} × 1. Распылив свои зеленые предметы, вы получите около 3 ед. пыли.",

	-- Step 74: Learn Runed Silver Rod
	-- {spell:7795} Runed Silver Rod
	["Learn {spell:7795}"] = "Изучите рецепт «{spell:7795}»",

	-- Step 75: Craft 1 Runed Silver Rod
	-- {item:6339} Runed Silver Rod
	["Craft 1 {item:6339}"] = "Изготовьте: {item:6339} × 1",
	["A tool: the enchants from 130 need it in your bags."] = "Оставьте жезл в сумках: он понадобится для чар начиная с навыка 130.",

	-- Step 76: Get 138 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 138 {item:10940} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:10940} × 138 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	["For the crafts to 150. Your greens give about 60."] = "Для повышения навыка до 150. Распылив свои зеленые предметы, вы получите около 60 ед. пыли.",

	-- Step 77: Learn Enchant Cloak - Minor Protection
	["Taught at 70, earlier in the guide."] = "По гайду вы уже изучили эти чары при навыке 70.",

	-- Step 78: Craft 29 Enchant Cloak - Minor Protection until 130
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 29 {spell:7771} until 130"] = "Наложите «{spell:7771}» 29 раз, чтобы поднять навык до 130",
	["Short of 130? The boots next carry on from there."] = "Не хватило до 130? Продолжайте повышать навык чарами для обуви на следующем шаге.",

	-- Step 79: Learn Enchant Boots - Minor Stamina
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Learn {spell:7863}"] = "Изучите «{spell:7863}»",

	-- Step 80: Craft 20 Enchant Boots - Minor Stamina until 150
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Craft 20 {spell:7863} until 150"] = "Наложите «{spell:7863}» 20 раз, чтобы поднять навык до 150",
	["Any boots you wear or carry take them all."] = "Все чары можно по очереди наложить на одну пару сапог — надетую или из сумки.",

	-- Step 82: Buy 40 Red Dye
	-- {item:2604} Red Dye
	["Buy 40 {item:2604}"] = "Купите: {item:2604} × 40",

	-- Step 83: Get 320 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 320 {item:4306}"] = "Запаситесь материалом: {item:4306} × 320",
	["For 80 Bolts of Silk Cloth."] = "Для 80 рулонов шелка.",

	-- Step 85: Craft 80 Bolts of Silk Cloth
	["Craft 80 Bolts of Silk Cloth"] = "Изготовьте 80 рулонов шелка",
	["Parts for the vests; no skill points from these."] = "Рулоны нужны для жилетов. Их изготовление не повышает навык.",

	-- Step 86: Learn Crimson Silk Vest
	-- {spell:8791} Crimson Silk Vest
	["Learn {spell:8791}"] = "Изучите рецепт «{spell:8791}»",

	-- Step 87: Craft 20 Crimson Silk Vests until 170
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["Craft 20 Crimson Silk Vests until 170"] = "Сшейте 20 багровых шелковых жилетов, чтобы поднять навык до 170",

	-- Step 88: Buy 34 Red Dye
	-- {item:2604} Red Dye
	["Buy 34 {item:2604}"] = "Купите: {item:2604} — 34 шт.",
	-- {item:7062} Crimson Silk Pantaloons
	["For 17 {item:7062}."] = "На изготовление: {item:7062} — 17 шт.",

	-- Step 89: Buy 34 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 34 {item:4291}"] = "Купите: {item:4291} — 34 шт.",

	-- Step 90: Get 272 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 272 {item:4306}"] = "Добудьте: {item:4306} — 272 шт.",
	["For 68 Bolts of Silk Cloth."] = "На 68 рулонов шелка.",

	-- Step 92: Craft 68 Bolts of Silk Cloth
	["Craft 68 Bolts of Silk Cloth"] = "Изготовьте 68 рулонов шелка",
	["Parts for the pantaloons; no skill points from these."] = "Рулоны нужны для кюлотов. Их изготовление не повышает навык.",

	-- Step 93: Learn Crimson Silk Pantaloons
	-- {spell:8799} Crimson Silk Pantaloons
	["Learn {spell:8799}"] = "Изучите рецепт «{spell:8799}»",

	-- Step 94: Learn Black Mageweave Leggings
	-- {spell:12049} Black Mageweave Leggings
	["Learn {spell:12049}"] = "Изучите рецепт «{spell:12049}»",
	["For 185-200: taught now, saving a trip."] = "Рецепт нужен для навыка 185–200. Изучите его сейчас, чтобы не возвращаться.",

	-- Step 95: Craft 17 Crimson Silk Pantaloons until 185
	-- {item:7062} Crimson Silk Pantaloons
	["Craft 17 {item:7062} until 185"] = "Сшейте: {item:7062} — 17 шт., чтобы поднять навык до 185",

	-- Step 96: Buy 66 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 66 {item:4291}"] = "Купите: {item:4291} — 66 шт.",
	-- {item:9999} Black Mageweave Leggings
	["For 22 {item:9999}."] = "На изготовление: {item:9999} — 22 шт.",

	-- Step 97: Get 105 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 105 {item:4338}"] = "Добудьте: {item:4338} — 105 шт.",
	["For 21 Bolts of Mageweave."] = "На 21 рулон магической ткани.",

	-- Step 98: Learn Bolt of Mageweave
	["Taught at 140, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 140.",

	-- Step 99: Craft 21 Bolts of Mageweave
	["Craft 21 Bolts of Mageweave"] = "Изготовьте 21 рулон магической ткани",
	["Parts for the leggings; no skill points from these."] = "Рулоны нужны для поножей. Их изготовление не повышает навык.",

	-- Step 100: Learn Black Mageweave Leggings
	["Taught at 170, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 170.",

	-- Step 101: Craft 22 Black Mageweave Leggings until 200
	-- {item:9999} Black Mageweave Leggings
	["Craft 22 {item:9999} until 200"] = "Сшейте: {item:9999} — 22 шт., чтобы поднять навык до 200",
	["Yellow all the way: short of 200? A few more do it."] = "Рецепт всё время жёлтый. Если не достигли 200, сшейте ещё несколько пар.",

	-- Step 102: Buy 44 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 44 {item:8343}"] = "Купите: {item:8343} — 44 шт.",
	["For the crafts to 280."] = "Для изготовления вещей до навыка 280.",

	-- Step 103: Buy 34 Red Dye
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["For 17 Red Mageweave Bags."] = "На 17 красных сумок из магической ткани.",

	-- Step 104: Buy 74 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 74 {item:14341}"] = "Купите: {item:14341} — 74 шт.",

	-- Step 105: Get 75 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 75 {item:4338}"] = "Добудьте: {item:4338} — 75 шт.",
	["For 15 Bolts of Mageweave."] = "На 15 рулонов магической ткани.",

	-- Step 106: Train Artisan Tailoring
	-- {skill:197} Tailoring
	["Train Artisan {skill:197}"] = "Освойте уровень «Искусник» в профессии «{skill:197}»",

	-- Step 107: Train Expert Enchanting
	-- {skill:333} Enchanting
	["Train Expert {skill:333}"] = "Освойте профессию «{skill:333}» на уровне умельца",

	-- Step 108: Learn Black Mageweave Shoulders
	-- {spell:12074} Black Mageweave Shoulders
	["Learn {spell:12074}"] = "Изучите рецепт «{spell:12074}»",
	["For 200-205: taught now, saving a trip."] = "Рецепт нужен для навыка 200–205. Изучите его сейчас, чтобы не возвращаться.",

	-- Step 109: Learn Red Mageweave Bag
	-- {spell:12079} Red Mageweave Bag
	["Learn {spell:12079}"] = "Изучите рецепт «{spell:12079}»",
	["For 215-225: taught now, saving a trip."] = "Рецепт нужен для навыка 215–225. Изучите его сейчас, чтобы не возвращаться.",

	-- Step 111: Craft 15 Bolts of Mageweave
	["Craft 15 Bolts of Mageweave"] = "Изготовьте 15 рулонов магической ткани",
	["Parts for the shoulders; no skill points from these."] = "Рулоны нужны для наплечников. Их изготовление не повышает навык.",

	-- Step 112: Craft 5 Black Mageweave Shoulders until 205
	-- {item:10027} Black Mageweave Shoulders
	["Craft 5 {item:10027} until 205"] = "Сшейте: {item:10027} — 5 шт., чтобы поднять навык до 205",

	-- Step 113: Get 115 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 115 Runecloths"] = "Добудьте 115 кусков рунной ткани",
	["For 23 Bolts of Runecloth."] = "На 23 рулона рунной ткани.",

	-- Step 114: Learn Bolt of Runecloth
	-- {spell:18401} Bolt of Runecloth
	["Learn {spell:18401}"] = "Изучите рецепт «{spell:18401}»",

	-- Step 115: Craft 23 Bolts of Runecloth · keep them for the belts at 225
	["Craft 23 Bolts of Runecloth · keep them for the belts at 225"] = "Изготовьте 23 рулона рунной ткани и сохраните их для поясов на навыке 225",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 215."] = "На этих рулонах вы поднимете навык «{skill:197}» примерно до 215.",

	-- Step 117: Buy 34 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 34 {item:8343}"] = "Купите: {item:8343} — 34 шт.",

	-- Step 118: Get 340 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 340 {item:4338}"] = "Добудьте: {item:4338} — 340 шт.",
	["For 68 Bolts of Mageweave."] = "На 68 рулонов магической ткани.",

	-- Step 120: Craft 68 Bolts of Mageweave
	["Craft 68 Bolts of Mageweave"] = "Изготовьте 68 рулонов магической ткани",
	["Parts for the bags; no skill points from these."] = "Рулоны нужны для сумок. Их изготовление не повышает навык.",

	-- Step 121: Learn Red Mageweave Bag
	["Taught at 200, earlier in the guide."] = "Учат на навыке 200 — см. выше в гайде.",

	-- Step 122: Craft 17 Red Mageweave Bags until 225
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["Craft 17 Red Mageweave Bags until 225"] = "Сшейте 17 красных сумок из магической ткани, чтобы поднять навык до 225",
	["Yellow all the way; the belts next carry on."] = "Рецепт всё время жёлтый. Дальше повышайте навык на поясах.",

	-- Step 123: Buy 41 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 41 Leaded Vials"] = "Купите 41 освинцованную колбу",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil · Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 16 Minor Mana Oils and 25 Lesser Wizard Oils."] = "Для 16 флаконов слабого масла маны и 25 флаконов малого волшебного масла.",

	-- Step 124: Buy 32 Maple Seeds
	-- plural, as words: Maple Seeds = {item:17034} Maple Seed
	["Buy 32 Maple Seeds"] = "Купите 32 кленовых семечка",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils."] = "Для 16 флаконов слабого масла маны.",

	-- Step 125: Buy 50 Stranglethorn Seeds
	-- plural, as words: Stranglethorn Seeds = {item:17035} Stranglethorn Seed
	["Buy 50 Stranglethorn Seeds"] = "Купите 50 семян из Тернистой долины",
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils."] = "Для 25 флаконов малого волшебного масла.",

	-- Step 126: Get 1 Iridescent Pearl
	-- {item:5500} Iridescent Pearl
	["Get 1 {item:5500}"] = "Добудьте: {item:5500} × 1",
	-- {item:11130} Runed Golden Rod
	["For 1 {item:11130}."] = "Для изготовления: {item:11130} × 1.",

	-- Step 127: Get 1 Greater Astral Essence · Disenchant: Professions tab (K by default)
	-- {item:11082} Greater Astral Essence
	["Get 1 {item:11082} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11082} × 1 · «Распыление» на вкладке «Профессии» (по умолчанию K)",

	-- Step 128: Get 1 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 1 {item:11083} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11083} × 1 · «Распыление» на вкладке «Профессии» (по умолчанию K)",

	-- Step 129: Get 1 Golden Rod
	-- {item:11128} Golden Rod
	["Get 1 {item:11128}"] = "Добудьте: {item:11128} × 1",

	-- Step 130: Learn Runed Golden Rod
	-- {spell:13628} Runed Golden Rod
	["Learn {spell:13628}"] = "Изучите рецепт «{spell:13628}»",

	-- Step 131: Craft 1 Runed Golden Rod
	-- {item:11130} Runed Golden Rod
	["Craft 1 {item:11130}"] = "Изготовьте: {item:11130} × 1",
	["A tool: the enchants from 160 need it in your bags."] = "Держите жезл в сумках: он понадобится для наложения чар начиная с навыка 160.",

	-- Step 132: Buy 16 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 16 Leaded Vials"] = "Купите 16 освинцованных колб",

	-- Step 134: Get 60 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 60 {item:11083} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11083} × 60 · «Распыление» на вкладке «Профессии» (по умолчанию K)",

	-- Step 135: Buy Formula: Minor Mana Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "Купите формулу «{item:20752}» · Торговцы: {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} или {npc:257020}",

	-- Step 136: Buy Formula: Minor Mana Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "Купите формулу «{item:20752}» · Торговцы: {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} или {npc:257020}",

	-- Step 137: Use Formula: Minor Mana Oil
	-- {item:20752} Formula: Minor Mana Oil
	["Use {item:20752}"] = "Используйте формулу «{item:20752}»",
	-- {item:20745} Minor Mana Oil
	["It teaches {item:20745}."] = "Вы научитесь изготавливать масло «{item:20745}».",

	-- Step 138: Craft 16 Minor Mana Oils until 165
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["Craft 16 Minor Mana Oils until 165"] = "Изготовьте 16 флаконов слабого масла маны, чтобы поднять навык до 165",

	-- Step 139: Learn Enchant Boots - Lesser Agility
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Learn {spell:13637}"] = "Изучите «{spell:13637}»",

	-- Step 140: Craft 44 Enchant Boots - Lesser Agility until 200
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Craft 44 {spell:13637} until 200"] = "Наложите «{spell:13637}» 44 раза, чтобы поднять навык до 200",
	["Yellow from 180: short of 200? A few more do it."] = "С навыка 180 рецепт становится жёлтым. Если не достигнете 200, наложите чары ещё несколько раз.",

	-- Step 141: Get 1 Black Pearl
	-- {item:7971} Black Pearl
	["Get 1 {item:7971}"] = "Добудьте: {item:7971} × 1",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}."] = "Для изготовления: {item:11145} × 1.",

	-- Step 142: Get 1 Greater Mystic Essence · Disenchant: Professions tab (K by default)
	-- {item:11135} Greater Mystic Essence
	["Get 1 {item:11135} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11135} × 1 · «Распыление» на вкладке «Профессии» (по умолчанию K)",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}. Your greens give about 1."] = "На изготовление: {item:11145} — 1 шт. При распылении ваших зелёных вещей получится около 1 субстанции.",

	-- Step 143: Get 1 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 1 {item:11137} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11137} × 1 · «Распыление» на вкладке «Профессии» (по умолчанию K)",

	-- Step 144: Get 1 Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get 1 {item:11144}"] = "Добудьте: {item:11144} × 1",

	-- Step 145: Learn Runed Truesilver Rod
	-- {spell:13702} Runed Truesilver Rod
	["Learn {spell:13702}"] = "Изучите рецепт «{spell:13702}»",

	-- Step 146: Craft 1 Runed Truesilver Rod
	-- {item:11145} Runed Truesilver Rod
	["Craft 1 {item:11145}"] = "Изготовьте: {item:11145} × 1",
	["A tool: the enchants from 205 need it in your bags."] = "Держите жезл в сумках: он понадобится для наложения чар начиная с навыка 205.",

	-- Step 147: Buy 25 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 25 Leaded Vials"] = "Купите 25 освинцованных колб",

	-- Step 149: Get 30 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 30 {item:11137} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11137} × 30 · «Распыление» на вкладке «Профессии» (по умолчанию K)",
	["For the crafts to 225. Your greens give about 30."] = "Для повышения навыка до 225. При распылении ваших зелёных вещей получится около 30 ед. пыли.",

	-- Step 150: Buy Formula: Lesser Wizard Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "Купите формулу «{item:20753}» · Торговцы: {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} или {npc:257020}",

	-- Step 151: Buy Formula: Lesser Wizard Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "Купите формулу «{item:20753}» · Торговцы: {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} или {npc:257020}",

	-- Step 152: Use Formula: Lesser Wizard Oil
	-- {item:20753} Formula: Lesser Wizard Oil
	["Use {item:20753}"] = "Используйте формулу «{item:20753}»",
	-- {item:20746} Lesser Wizard Oil
	["It teaches {item:20746}."] = "Вы научитесь изготавливать масло «{item:20746}».",

	-- Step 153: Craft 25 Lesser Wizard Oils until 220
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["Craft 25 Lesser Wizard Oils until 220"] = "Изготовьте 25 флаконов малого волшебного масла, чтобы поднять навык до 220",

	-- Step 154: Learn Enchant Cloak - Greater Defense
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Learn {spell:13746}"] = "Изучите «{spell:13746}»",

	-- Step 155: Craft 5 Enchant Cloak - Greater Defense until 225
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Craft 5 {spell:13746} until 225"] = "Наложите «{spell:13746}» 5 раз, чтобы поднять навык до 225",

	-- Step 156: Buy 24 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 24 {item:14341}"] = "Купите: {item:14341} — 24 шт.",
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["For 24 Runecloth Belts."] = "На 24 пояса из рунной ткани.",

	-- Step 157: Get 245 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 245 Runecloths"] = "Добудьте 245 кусков рунной ткани",
	["For 49 Bolts of Runecloth."] = "На 49 рулонов рунной ткани.",

	-- Step 158: Learn Bolt of Runecloth
	["Taught at 205, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 205.",

	-- Step 159: Craft 49 Bolts of Runecloth
	["Craft 49 Bolts of Runecloth"] = "Изготовьте 49 рулонов рунной ткани",
	["Parts for the belts; no skill points from these."] = "Рулоны нужны для поясов. Их изготовление не повышает навык.",

	-- Step 160: Learn Runecloth Belt
	-- {spell:18402} Runecloth Belt
	["Learn {spell:18402}"] = "Изучите рецепт «{spell:18402}»",

	-- Step 161: Craft 24 Runecloth Belts until 240
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["Craft 24 Runecloth Belts until 240"] = "Сшейте 24 пояса из рунной ткани, чтобы поднять навык до 240",
	["No points past 225 until Artisan is trained."] = "Навык не поднимется выше 225, пока вы не станете искусником.",

	-- Step 162: Buy 11 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 11 {item:14341}"] = "Купите: {item:14341} × 11",
	-- {item:13863} Runecloth Gloves
	["For 11 {item:13863}."] = "Для изготовления: {item:13863} × 11.",

	-- Step 163: Get 220 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 220 Runecloths"] = "Соберите 220 кусков рунной ткани",
	["For 44 Bolts of Runecloth."] = "На 44 рулона рунной ткани.",

	-- Step 164: Get 44 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 44 {item:8170}"] = "Соберите: {item:8170} × 44",

	-- Step 166: Craft 44 Bolts of Runecloth
	["Craft 44 Bolts of Runecloth"] = "Изготовьте 44 рулона рунной ткани",
	["Parts for the gloves; no skill points from these."] = "Рулоны нужны для перчаток. Их изготовление не повышает навык.",

	-- Step 167: Buy Pattern: Runecloth Gloves · Qia
	-- {item:14481} Pattern: Runecloth Gloves · {npc:11189} Qia
	["Buy {item:14481} · {npc:11189}"] = "Купите: {item:14481} · Торговец: {npc:11189}",
	-- {area:2255} Everlook · {zone:1452} Winterspring
	["In the {area:2255} bank building, {zone:1452}."] = "В здании банка. Город: {area:2255}, зона: {zone:1452}.",

	-- Step 168: Use Pattern: Runecloth Gloves
	-- {item:14481} Pattern: Runecloth Gloves
	["Use {item:14481}"] = "Используйте предмет «{item:14481}»",
	-- {item:13863} Runecloth Gloves
	["It teaches {item:13863}."] = "Вы научитесь шить предмет «{item:13863}».",

	-- Step 169: Craft 11 Runecloth Gloves until 250
	-- {item:13863} Runecloth Gloves
	["Craft 11 {item:13863} until 250"] = "Изготовьте 11 шт. «{item:13863}», чтобы поднять навык до 250",

	-- Step 170: Buy 39 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 39 {item:14341}"] = "Купите: {item:14341} × 39",
	-- {item:254123} Runecloth Cuffs
	["For 39 {item:254123}."] = "Для изготовления: {item:254123} × 39.",

	-- Step 171: Get 975 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 975 Runecloths"] = "Соберите 975 кусков рунной ткани",
	["For 195 Bolts of Runecloth."] = "На 195 рулонов рунной ткани.",

	-- Step 172: Get 39 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 39 {item:14227}"] = "Соберите: {item:14227} × 39",

	-- Step 174: Craft 195 Bolts of Runecloth
	["Craft 195 Bolts of Runecloth"] = "Изготовьте 195 рулонов рунной ткани",
	["Parts for the cuffs; no skill points from these."] = "Рулоны нужны для манжет. Их изготовление не повышает навык.",

	-- Step 175: Buy Pattern: Runecloth Cuffs · Pexmit
	-- {item:254124} Pattern: Runecloth Cuffs · {npc:266901} Pexmit
	["Buy {item:254124} · {npc:266901}"] = "Купите: {item:254124} · Торговец: {npc:266901}",
	-- {npc:266901} Pexmit · {zone:2482} Mount Hyjal
	["{npc:266901} roams {zone:2482}. It binds when picked up."] = "{npc:266901} бродит по зоне «{zone:2482}». Выкройка становится персональной при получении.",

	-- Step 176: Use Pattern: Runecloth Cuffs
	-- {item:254124} Pattern: Runecloth Cuffs
	["Use {item:254124}"] = "Используйте предмет «{item:254124}»",
	-- {item:254123} Runecloth Cuffs
	["It teaches {item:254123}."] = "Вы научитесь шить предмет «{item:254123}».",

	-- Step 177: Craft 39 Runecloth Cuffs until 280
	-- {item:254123} Runecloth Cuffs
	["Craft 39 {item:254123} until 280"] = "Изготовьте 39 шт. «{item:254123}», чтобы поднять навык до 280",

	-- Step 178: Buy Pattern: Runecloth Shoulders at the Auction House
	-- {item:14504} Pattern: Runecloth Shoulders
	["Buy {item:14504} at the Auction House"] = "Купите на аукционе: {item:14504}",
	["A world drop: with it, the shoulders reach 300."] = "Выкройка выпадает по всему миру. На этих наплечниках можно поднять навык до 300.",
	["None listed, or too dear"] = "Нет в продаже или слишком дорого",

	-- Step 179: Buy Pattern: Wizardweave Turban at the Auction House
	-- {item:14505} Pattern: Wizardweave Turban
	["Buy {item:14505} at the Auction House"] = "Купите на аукционе: {item:14505}",
	["A rarer world drop: with it, the turbans reach 300."] = "Эта выкройка тоже выпадает по всему миру, но реже. На этих тюрбанах можно поднять навык до 300.",

	-- Step 180: Use Pattern: Runecloth Shoulders
	-- {item:14504} Pattern: Runecloth Shoulders
	["Use {item:14504}"] = "Используйте предмет «{item:14504}»",
	-- {item:13867} Runecloth Shoulders
	["It teaches {item:13867}."] = "Вы научитесь шить предмет «{item:13867}».",

	-- Step 181: Use Pattern: Wizardweave Turban
	-- {item:14505} Pattern: Wizardweave Turban
	["Use {item:14505}"] = "Используйте предмет «{item:14505}»",
	-- {item:14130} Wizardweave Turban
	["It teaches {item:14130}."] = "Вы научитесь шить предмет «{item:14130}».",

	-- Step 182: Buy 52 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 52 Crystal Vials"] = "Купите 52 хрустальные колбы",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil · Wizard Oils = {item:20750} Wizard Oil
	["For 26 Lesser Mana Oils and 26 Wizard Oils."] = "Для 26 флаконов малого масла маны и 26 флаконов волшебного масла.",

	-- Step 183: Get 34 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 34 {item:11137} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11137} × 34 · «Распыление» на вкладке «Профессии» (по умолчанию K)",
	-- {spell:13815} Enchant Gloves - Agility
	["For 34 {spell:13815}."] = "Чтобы наложить «{spell:13815}» 34 раза.",

	-- Step 184: Go to Uldaman
	-- {area:1517} Uldaman
	["Go to {area:1517}"] = "Отправляйтесь в {area:1517}",
	-- {npc:11073} Annora
	["Needs level 35. Only {npc:11073} trains Artisan."] = "Требуется 35-й уровень. Только {npc:11073} обучает до уровня искусника.",

	-- Step 185: Train Artisan Enchanting · Annora
	-- {skill:333} Enchanting · {npc:11073} Annora
	["Train Artisan {skill:333} · {npc:11073}"] = "Освойте профессию «{skill:333}» на уровне искусника · Учитель: {npc:11073}",
	["She appears once her room is cleared: a group helps."] = "Она появится, когда вы зачистите её комнату. С группой будет проще.",

	-- Step 186: Learn Enchant Gloves - Agility
	-- {spell:13815} Enchant Gloves - Agility
	["Learn {spell:13815}"] = "Изучите «{spell:13815}»",

	-- Step 187: Craft 34 Enchant Gloves - Agility until 250
	-- {spell:13815} Enchant Gloves - Agility
	["Craft 34 {spell:13815} until 250"] = "Наложите «{spell:13815}» 34 раза, чтобы поднять навык до 250",
	["Yellow from 230: short of 250? A few more do it."] = "С навыка 230 рецепт становится жёлтым. Если не достигнете 250, наложите чары ещё несколько раз.",

	-- Step 188: Buy 26 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 26 Crystal Vials"] = "Купите 26 хрустальных колб",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils."] = "Для 26 флаконов малого масла маны.",

	-- Step 189: Get 26 Purple Lotus
	-- {item:8831} Purple Lotus
	["Get 26 {item:8831}"] = "Запаситесь: {item:8831} × 26",

	-- Step 190: Get 26 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 26 {item:11176} · Disenchant: Professions tab (K by default)"] = "Запаситесь: {item:11176} × 26 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils. Your greens give about 26."] = "На 26 порций простого масла маны. Распыление ваших зелёных предметов даст около 26 ед. пыли.",

	-- Step 191: Buy Formula: Lesser Mana Oil · Kania
	-- {item:20754} Formula: Lesser Mana Oil · {npc:15419} Kania
	["Buy {item:20754} · {npc:15419}"] = "Купите: {item:20754} · Торговец: {npc:15419}",

	-- Step 192: Use Formula: Lesser Mana Oil
	-- {item:20754} Formula: Lesser Mana Oil
	["Use {item:20754}"] = "Используйте формулу: {item:20754}",
	-- {item:20747} Lesser Mana Oil
	["It teaches {item:20747}."] = "Вы изучите рецепт «{item:20747}».",

	-- Step 193: Craft 26 Lesser Mana Oils until 270
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["Craft 26 Lesser Mana Oils until 270"] = "Изготовьте 26 флаконов малого масла маны, чтобы поднять навык до 270",

	-- Step 194: Get 30 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 30 {item:11176} · Disenchant: Professions tab (K by default)"] = "Запаситесь: {item:11176} × 30 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 5 {spell:20017}."] = "Чтобы 5 раз наложить чары «{spell:20017}».",

	-- Step 195: Buy Formula: Enchant Shield - Greater Stamina · Mythrin'dir
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4229} Mythrin'dir
	["Buy {item:16217} · {npc:4229}"] = "Купите: {item:16217} · Торговец: {npc:4229}",

	-- Step 196: Buy Formula: Enchant Shield - Greater Stamina · Daniel Bartlett
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4561} Daniel Bartlett
	["Buy {item:16217} · {npc:4561}"] = "Купите: {item:16217} · Торговец: {npc:4561}",

	-- Step 197: Use Formula: Enchant Shield - Greater Stamina
	-- {item:16217} Formula: Enchant Shield - Greater Stamina
	["Use {item:16217}"] = "Используйте формулу: {item:16217}",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["It teaches {spell:20017}."] = "Вы изучите чары «{spell:20017}».",

	-- Step 198: Craft 5 Enchant Shield - Greater Stamina until 275
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 5 {spell:20017} until 275"] = "Наложите чары «{spell:20017}» 5 раз, чтобы поднять навык до 275",
	["Any shield takes them all; they come back at 295."] = "Все 5 раз можно зачаровать один и тот же щит — подойдёт любой. На навыке 295 эти чары снова пригодятся.",

	-- Step 199: Buy 26 Crystal Vials
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils."] = "Для 26 флаконов волшебного масла.",

	-- Step 200: Get 52 Firebloom
	-- {object:2866} Firebloom
	["Get 52 {object:2866}"] = "Запаситесь: {object:2866} × 52",

	-- Step 201: Get 78 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 78 {item:16204} · Disenchant: Professions tab (K by default)"] = "Запаситесь: {item:16204} × 78 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils. Your greens give about 44."] = "На 26 порций волшебного масла. Распыление ваших зелёных предметов даст около 44 ед. пыли.",

	-- Step 202: Buy Formula: Wizard Oil · Kania
	-- {item:20755} Formula: Wizard Oil · {npc:15419} Kania
	["Buy {item:20755} · {npc:15419}"] = "Купите: {item:20755} · Торговец: {npc:15419}",

	-- Step 203: Use Formula: Wizard Oil
	-- {item:20755} Formula: Wizard Oil
	["Use {item:20755}"] = "Используйте формулу: {item:20755}",
	-- {item:20750} Wizard Oil
	["It teaches {item:20750}."] = "Вы изучите рецепт «{item:20750}».",

	-- Step 204: Craft 26 Wizard Oils until 295
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["Craft 26 Wizard Oils until 295"] = "Изготовьте 26 флаконов волшебного масла, чтобы поднять навык до 295",

	-- Step 205: Get 48 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 48 {item:11176} · Disenchant: Professions tab (K by default)"] = "Запаситесь: {item:11176} × 48 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 8 {spell:20017}."] = "Чтобы 8 раз наложить чары «{spell:20017}».",

	-- Step 208: Use Formula: Enchant Shield - Greater Stamina
	["Taught at 270, earlier in the guide."] = "По гайду вы уже изучили эти чары на навыке 270.",

	-- Step 209: Craft 8 Enchant Shield - Greater Stamina until 299
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 8 {spell:20017} until 299"] = "Наложите чары «{spell:20017}» 8 раз, чтобы поднять навык до 299",
	["No use for the rod yet? One more shield does it."] = "Жезл пока не нужен? Зачаруйте щит ещё раз.",

	-- Step 210: Get 1 Golden Pearl
	-- {item:13926} Golden Pearl
	["Get 1 {item:13926}"] = "Запаситесь: {item:13926} × 1",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}."] = "Для изготовления: {item:16207} × 1.",

	-- Step 211: Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Small Brilliant Shards = {item:14343} Small Brilliant Shard
	["Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)"] = "Добудьте 4 малых сверкающих осколка · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 2."] = "Для изготовления: {item:16207} × 1. Распыление ваших зелёных предметов даст около 2 осколков.",

	-- Step 212: Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)"] = "Добудьте 2 больших сверкающих осколка · «Распыление» — на вкладке «Профессии» (по умолчанию K)",

	-- Step 213: Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Greater Eternal Essences = {item:16203} Greater Eternal Essence
	["Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)"] = "Добудьте 4 великие вечные субстанции · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 4."] = "Для изготовления: {item:16207} × 1. Распыление ваших зелёных предметов даст около 4 субстанций.",

	-- Step 214: Get 10 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 10 {item:16204} · Disenchant: Professions tab (K by default)"] = "Запаситесь: {item:16204} × 10 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 10."] = "Для изготовления: {item:16207} × 1. Распыление ваших зелёных предметов даст около 10 ед. пыли.",

	-- Step 215: Get 1 Arcanite Rod
	-- {item:16206} Arcanite Rod
	["Get 1 {item:16206}"] = "Запаситесь: {item:16206} × 1",

	-- Step 216: Buy Formula: Runed Arcanite Rod · Lorelae Wintersong
	-- {item:16243} Formula: Runed Arcanite Rod · {npc:12022} Lorelae Wintersong
	["Buy {item:16243} · {npc:12022}"] = "Купите: {item:16243} · Торговец: {npc:12022}",

	-- Step 217: Use Formula: Runed Arcanite Rod
	-- {item:16243} Formula: Runed Arcanite Rod
	["Use {item:16243}"] = "Используйте формулу: {item:16243}",
	-- {item:16207} Runed Arcanite Rod
	["It teaches {item:16207}."] = "Вы изучите рецепт «{item:16207}».",

	-- Step 218: Craft 1 Runed Arcanite Rod until 300
	-- {item:16207} Runed Arcanite Rod
	["Craft 1 {item:16207} until 300"] = "Изготовьте: {item:16207} × 1, чтобы поднять навык до 300",
	["A tool: many enchants at 300 need this rod."] = "Этот жезл — инструмент для многих чар на навыке 300.",

	-- Step 219: Buy 58 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 58 {item:14341}"] = "Купите: {item:14341} × 58",
	-- {item:13867} Runecloth Shoulders
	["For 58 {item:13867}."] = "Для изготовления: {item:13867} × 58.",

	-- Step 220: Get 2030 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 2030 Runecloths"] = "Соберите 2030 кусков рунной ткани",
	["For 406 Bolts of Runecloth."] = "На 406 рулонов рунной ткани.",

	-- Step 221: Get 232 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 232 {item:8170}"] = "Соберите: {item:8170} × 232",

	-- Step 222: Get 116 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 116 {item:14227}"] = "Соберите: {item:14227} × 116",

	-- Step 224: Craft 406 Bolts of Runecloth
	["Craft 406 Bolts of Runecloth"] = "Изготовьте 406 рулонов рунной ткани",

	-- Step 225: Craft 58 Runecloth Shoulders until 300
	-- {item:13867} Runecloth Shoulders
	["Craft 58 {item:13867} until 300"] = "Изготовьте 58 шт. «{item:13867}», чтобы поднять навык до 300",

	-- Step 226: Buy 58 Rune Thread
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["For 58 Wizardweave Turbans."] = "На 58 тюрбанов из чародейской ткани.",

	-- Step 227: Get 1740 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 1740 Runecloths"] = "Соберите 1740 кусков рунной ткани",
	["For 348 Bolts of Runecloth."] = "На 348 рулонов рунной ткани.",

	-- Step 228: Get 58 Star Ruby
	-- {item:7910} Star Ruby
	["Get 58 {item:7910}"] = "Соберите: {item:7910} × 58",

	-- Step 229: Get 232 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 232 {item:11176} · Disenchant: Professions tab (K by default)"] = "Добудьте: {item:11176} × 232 · «Распыление» — на вкладке «Профессии» (по умолчанию K)",

	-- Step 231: Craft 348 Bolts of Runecloth
	["Craft 348 Bolts of Runecloth"] = "Изготовьте 348 рулонов рунной ткани",
	["Parts for the turbans; no skill points from these."] = "Рулоны нужны для тюрбанов. Их изготовление не повышает навык.",

	-- Step 232: Craft 58 Wizardweave Turbans until 300
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["Craft 58 Wizardweave Turbans until 300"] = "Изготовьте 58 тюрбанов из чародейской ткани, чтобы поднять навык до 300",

	-- Step 233: Buy 31 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 31 {item:14341}"] = "Купите: {item:14341} × 31",
	-- {item:254123} Runecloth Cuffs
	["For 31 {item:254123}."] = "Для изготовления: {item:254123} × 31.",

	-- Step 234: Get 775 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 775 Runecloths"] = "Добудьте 775 ед. рунной ткани",
	["For 155 Bolts of Runecloth."] = "Для 155 рулонов рунной ткани.",

	-- Step 235: Get 31 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 31 {item:14227}"] = "Добудьте: {item:14227} × 31",

	-- Step 237: Craft 155 Bolts of Runecloth
	["Craft 155 Bolts of Runecloth"] = "Изготовьте 155 рулонов рунной ткани",
	["Parts for the last cuffs; no skill points from these."] = "Рулоны нужны для последних манжет. Изготовление рулонов не повышает навык.",

	-- Step 239: Use Pattern: Runecloth Cuffs
	["Taught at 250, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 250.",

	-- Step 240: Craft 31 Runecloth Cuffs until 290
	-- {item:254123} Runecloth Cuffs
	["Craft 31 {item:254123} until 290"] = "Изготовьте: {item:254123} × 31, чтобы поднять навык до 290",
	["Then only the two Auction House patterns reach 300."] = "Дальше поднять навык до 300 можно только по двум выкройкам с аукциона.",
}
