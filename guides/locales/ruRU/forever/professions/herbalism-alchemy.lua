-- Russian (ruRU): the guide forever/professions/herbalism-alchemy (forever/professions/herbalism-alchemy.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Alchemy
	-- {skill:171} Alchemy
	["Learn {skill:171}"] = "Изучите: {skill:171}",
	["No character level needed."] = "Уровень персонажа не важен.",

	-- Step 2: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "Изучите: {skill:182}",

	-- Step 3: Buy 54 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 54 Empty Vials"] = "Купите 54 пустые колбы",
	["For the crafts to 55."] = "Для повышения навыка до 55.",

	-- Step 4: Gather 9 Silverleaf
	-- {item:765} Silverleaf
	["Gather 9 {item:765}"] = "Соберите: {item:765} — 9 шт.",
	["For 9 Elixirs of Minor Force."] = "Для 9 слабых эликсиров силы.",

	-- Step 5: Craft 9 Elixirs of Minor Force until 10
	["Craft 9 Elixirs of Minor Force until 10"] = "Приготовьте 9 слабых эликсиров силы, чтобы поднять навык до 10",

	-- Step 6: Buy 45 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 45 Empty Vials"] = "Купите 45 пустых колб",
	["For 45 Elixirs of Minor Defense."] = "Для 45 слабых эликсиров защиты.",

	-- Step 7: Gather Peacebloom and Silverleaf until Herbalism 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {skill:182} Herbalism
	["Gather {item:2447} and {item:765} until {skill:182} 15"] = "До навыка «{skill:182}» 15 собирайте травы: {item:2447} и {item:765}",
	["Part of what the next crafts need; the rest after."] = "Это часть материалов для следующих рецептов. Остальное соберёте позже.",

	-- Step 8: Gather Peacebloom, Silverleaf and Earthroot until Herbalism 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {skill:182} Herbalism
	["Gather {item:2447}, {item:765} and {item:2449} until {skill:182} 50"] = "До навыка «{skill:182}» 50 собирайте травы: {item:2447}, {item:765} и {item:2449}",

	-- Step 9: Gather 45 Silverleaf
	-- {item:765} Silverleaf
	["Gather 45 {item:765}"] = "Соберите: {item:765} — 45 шт.",

	-- Step 10: Gather 45 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 45 {item:2447}"] = "Соберите: {item:2447} — 45 шт.",

	-- Step 11: Craft 45 Elixirs of Minor Defense until 55
	["Craft 45 Elixirs of Minor Defense until 55"] = "Приготовьте 45 слабых эликсиров защиты, чтобы поднять навык до 55",

	-- Step 12: Buy 98 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 98 Empty Vials"] = "Купите 98 пустых колб",
	["For the crafts to 150."] = "Для повышения навыка до 150.",

	-- Step 13: Gather 10 Mageroyal
	-- {item:785} Mageroyal
	["Gather 10 {item:785}"] = "Соберите: {item:785} — 10 шт.",
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["For 10 Minor Mana Potions."] = "Для 10 слабых зелий маны.",

	-- Step 14: Gather 10 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 10 {item:2447}"] = "Соберите: {item:2447} — 10 шт.",

	-- Step 15: Train Journeyman Alchemy
	-- {skill:171} Alchemy
	["Train Journeyman {skill:171}"] = "Освойте ранг «Подмастерье» в профессии «{skill:171}»",

	-- Step 16: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Изучите ранг «Подмастерье» в профессии «{skill:182}»",

	-- Step 17: Learn Minor Mana Potion
	-- {spell:2331} Minor Mana Potion
	["Learn {spell:2331}"] = "Изучите рецепт «{spell:2331}»",

	-- Step 18: Learn Elixir of Minor Fortitude
	-- {spell:2334} Elixir of Minor Fortitude
	["Learn {spell:2334}"] = "Изучите рецепт «{spell:2334}»",
	["For 65-90: taught now, saving a trip."] = "Рецепт понадобится с 65 до 90. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 19: Craft 10 Minor Mana Potions until 65
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["Craft 10 Minor Mana Potions until 65"] = "Приготовьте 10 слабых зелий маны, чтобы поднять навык до 65",

	-- Step 20: Buy 28 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 28 Empty Vials"] = "Купите 28 пустых колб",
	["For 28 Elixirs of Minor Fortitude."] = "Для 28 слабых эликсиров стойкости.",

	-- Step 21: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until Herbalism 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {skill:182} Herbalism
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until {skill:182} 70"] = "До навыка «{skill:182}» 70 собирайте травы: {item:2447}, {item:765}, {item:2449} и {item:785}",

	-- Step 22: Gather 28 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 28 {item:2447}"] = "Соберите: {item:2447} — 28 шт.",

	-- Step 23: Gather 56 Earthroot
	-- {item:2449} Earthroot
	["Gather 56 {item:2449}"] = "Соберите: {item:2449} — 56 шт.",

	-- Step 24: Learn Elixir of Minor Fortitude
	["Taught at 55, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 55.",

	-- Step 25: Craft 28 Elixirs of Minor Fortitude until 90
	["Craft 28 Elixirs of Minor Fortitude until 90"] = "Приготовьте 28 слабых эликсиров стойкости, чтобы поднять навык до 90",
	["No points past 75 until Journeyman is trained."] = "Без ранга «Подмастерье» навык не поднимется выше 75.",

	-- Step 26: Buy 30 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 30 Empty Vials"] = "Купите 30 пустых колб",
	["For 30 Elixirs of Wisdom."] = "Для 30 эликсиров мудрости.",

	-- Step 27: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until Herbalism 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {skill:182} Herbalism
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until {skill:182} 100"] = "До навыка «{skill:182}» 100 собирайте травы: {item:2447}, {item:765}, {item:2449} и {item:785}",

	-- Step 28: Gather Silverleaf, Earthroot, Mageroyal, Briarthorn, Stranglekelp and Bruiseweed until Herbalism 115
	-- {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {item:2450} Briarthorn · {item:2453} Bruiseweed · {skill:182} Herbalism
	["Gather {item:765}, {item:2449}, {item:785}, {item:2450}, Stranglekelp and {item:2453} until {skill:182} 115"] = "До навыка «{skill:182}» 115 собирайте травы: {item:765}, {item:2449}, {item:785}, {item:2450}, удавник и {item:2453}",

	-- Step 29: Gather 30 Mageroyal
	-- {item:785} Mageroyal
	["Gather 30 {item:785}"] = "Соберите: {item:785} — 30 шт.",

	-- Step 30: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed and Wild Steelbloom until Herbalism 125
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {skill:182} Herbalism
	["Gather {item:785}, {item:2450}, {object:2045}, {item:2453} and Wild Steelbloom until {skill:182} 125"] = "До навыка «{skill:182}» 125 собирайте травы: {item:785}, {item:2450}, {object:2045}, {item:2453} и дикий сталецвет",

	-- Step 31: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom and Kingsblood until Herbalism 150
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {item:3356} Kingsblood · {skill:182} Herbalism
	["Gather {item:785}, {item:2450}, {object:2045}, {item:2453}, Wild Steelbloom and {item:3356} until {skill:182} 150"] = "До навыка «{skill:182}» 150 собирайте травы: {item:785}, {item:2450}, {object:2045}, {item:2453}, дикий сталецвет и {item:3356}",

	-- Step 32: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Изучите ранг «Умелец» в профессии «{skill:182}»",

	-- Step 33: Gather Briarthorn, Bruiseweed, Wild Steelbloom, Kingsblood and Liferoot until Herbalism 160
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {skill:182} Herbalism
	["Gather {item:2450}, {item:2453}, {object:1623}, {item:3356} and {item:3357} until {skill:182} 160"] = "До навыка «{skill:182}» 160 собирайте травы: {item:2450}, {item:2453}, {object:1623}, {item:3356} и {item:3357}",

	-- Step 34: Gather Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot and Fadeleaf until Herbalism 170
	-- {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {skill:182} Herbalism
	["Gather {item:2450}, {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357} and {item:3818} until {skill:182} 170"] = "До навыка «{skill:182}» 170 собирайте травы: {item:2450}, {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357} и {item:3818}",

	-- Step 35: Gather 60 Briarthorn
	-- {item:2450} Briarthorn
	["Gather 60 {item:2450}"] = "Соберите: {item:2450} — 60 шт.",

	-- Step 36: Learn Elixir of Wisdom
	-- {spell:3171} Elixir of Wisdom
	["Learn {spell:3171}"] = "Изучите рецепт «{spell:3171}»",

	-- Step 37: Craft 30 Elixirs of Wisdom until 120
	["Craft 30 Elixirs of Wisdom until 120"] = "Приготовьте 30 эликсиров мудрости, чтобы поднять навык до 120",

	-- Step 38: Buy 10 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 10 Empty Vials"] = "Купите 10 пустых колб",
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["For 10 Lesser Mana Potions."] = "Для 10 малых зелий маны.",

	-- Step 40: Gather 10 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 10 {object:2045}"] = "Соберите: {object:2045} — 10 шт.",

	-- Step 41: Learn Lesser Mana Potion
	-- {spell:3173} Lesser Mana Potion
	["Learn {spell:3173}"] = "Изучите рецепт «{spell:3173}»",

	-- Step 42: Craft 10 Lesser Mana Potions until 130
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["Craft 10 Lesser Mana Potions until 130"] = "Приготовьте 10 малых зелий маны, чтобы поднять навык до 130",

	-- Step 43: Buy 20 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 20 Empty Vials"] = "Купите 20 пустых колб",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 20 Fire Oils."] = "Для приготовления 20 порций зажигательного масла.",

	-- Step 44: Get 40 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 40 {item:6359}"] = "Запаситесь реагентом: {item:6359} — 40 шт.",

	-- Step 45: Learn Fire Oil
	-- {spell:7837} Fire Oil
	["Learn {spell:7837}"] = "Изучите рецепт «{spell:7837}»",

	-- Step 46: Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power"] = "Приготовьте зажигательное масло 20 раз. Оставьте 30 порций для эликсиров силы огня",
	["Each craft makes 2 oils."] = "За раз получается 2 порции масла.",

	-- Step 47: Buy 87 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 87 Leaded Vials"] = "Купите 87 освинцованных колб",
	["For the crafts to 225."] = "Для повышения навыка до 225.",

	-- Step 48: Gather 15 Kingsblood
	-- {item:3356} Kingsblood
	["Gather 15 {item:3356}"] = "Соберите: {item:3356} — 15 шт.",
	["For 15 Elixirs of Fire Power."] = "Для 15 эликсиров силы огня.",

	-- Step 49: Train Expert Alchemy
	-- {skill:171} Alchemy
	["Train Expert {skill:171}"] = "Освойте ранг «Умелец» в профессии «{skill:171}»",

	-- Step 50: Learn Elixir of Fire Power
	-- {spell:7845} Elixir of Fire Power
	["Learn {spell:7845}"] = "Изучите рецепт «{spell:7845}»",

	-- Step 51: Get 30 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 30 {item:6359}"] = "Запаситесь реагентом: {item:6359} — 30 шт.",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 15 Fire Oils, if yours are gone."] = "Чтобы приготовить зажигательное масло 15 раз, если запас закончился.",

	-- Step 52: Buy 15 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 15 Empty Vials"] = "Купите 15 пустых колб",

	-- Step 53: Learn Fire Oil
	["Taught at 130, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 130.",

	-- Step 54: Craft 15 Fire Oils
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 15 Fire Oils"] = "Приготовьте зажигательное масло 15 раз",
	["Only if the ones made earlier are gone."] = "Только если у вас не осталось ничего из сделанного ранее.",

	-- Step 55: Craft 15 Elixirs of Fire Power until 165
	["Craft 15 Elixirs of Fire Power until 165"] = "Приготовьте 15 эликсиров силы огня, чтобы поднять навык до 165",

	-- Step 56: Buy 36 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 36 Leaded Vials"] = "Купите 36 освинцованных колб",
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["For 36 Mana Potions."] = "Для 36 зелий маны.",

	-- Step 57: Gather 36 Kingsblood
	-- {item:3356} Kingsblood
	["Gather 36 {item:3356}"] = "Соберите: {item:3356} — 36 шт.",
	-- {skill:182} Herbalism
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["For 36 Mana Potions. {skill:182} 170 to 176 on the way."] = "Для 36 зелий маны. Заодно поднимите навык «{skill:182}» со 170 до 176.",

	-- Step 58: Gather 36 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 36 {object:2045}"] = "Соберите: {object:2045} — 36 шт.",

	-- Step 59: Learn Mana Potion
	-- {spell:3452} Mana Potion
	["Learn {spell:3452}"] = "Изучите рецепт «{spell:3452}»",

	-- Step 60: Craft 36 Mana Potions until 195
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["Craft 36 Mana Potions until 195"] = "Приготовьте 36 зелий маны, чтобы поднять навык до 195",

	-- Step 61: Buy 36 Leaded Vials
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 36 Nature Protection Potions."] = "Для 36 зелий защиты от сил природы.",

	-- Step 62: Gather Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf and Goldthorn until Herbalism 185
	-- {object:2045} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} and {item:3821} until {skill:182} 185"] = "Поднимите навык «{skill:182}» до 185, собирая травы: {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} и {item:3821}.",

	-- Step 63: Gather Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until Herbalism 200
	-- {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until {skill:182} 200"] = "Поднимите навык «{skill:182}» до 200, собирая травы: {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} и кадгаров ус.",

	-- Step 64: Gather 36 Liferoot
	-- {item:3357} Liferoot
	["Gather 36 {item:3357}"] = "Соберите: {item:3357} — 36 шт.",

	-- Step 66: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Logannas
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8157} Logannas
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8157}"] = "Купите {item:6057} · Торговцы: {npc:5594}, {npc:2848} или {npc:8157}",
	["It binds when picked up."] = "Становится персональным при получении.",

	-- Step 67: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Bronk
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8158} Bronk
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8158}"] = "Купите {item:6057} · Торговцы: {npc:5594}, {npc:2848} или {npc:8158}",

	-- Step 68: Use Recipe: Nature Protection Potion
	-- {item:6057} Recipe: Nature Protection Potion
	["Use {item:6057}"] = "Используйте {item:6057}",
	-- {item:6052} Nature Protection Potion
	["It teaches {item:6052}."] = "Вы изучите рецепт «{item:6052}».",

	-- Step 69: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Освойте профессию «{skill:182}» на уровне мастера.",

	-- Step 70: Craft 36 Nature Protection Potions until 225
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 36 Nature Protection Potions until 225"] = "Приготовьте 36 зелий защиты от сил природы, чтобы поднять навык до 225",

	-- Step 71: Buy 73 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 73 Leaded Vials"] = "Купите 73 освинцованные колбы",
	["For the crafts to 300."] = "Для изготовления до 300.",

	-- Step 72: Buy 69 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 69 Crystal Vials"] = "Купите 69 хрустальных колб",

	-- Step 73: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until Herbalism 210
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until {skill:182} 210"] = "Поднимите навык «{skill:182}» до 210, собирая травы: {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} и кадгаров ус.",

	-- Step 74: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker and Purple Lotus until Herbalism 230
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {item:8831} Purple Lotus · {skill:182} Herbalism
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, Khadgar's Whisker and {item:8831} until {skill:182} 230"] = "Поднимите навык «{skill:182}» до 230, собирая травы: {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, кадгаров ус и {item:8831}.",

	-- Step 75: Gather 26 Liferoot
	-- {item:3357} Liferoot
	["Gather 26 {item:3357}"] = "Соберите: {item:3357} — 26 шт.",
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 26 Nature Protection Potions."] = "Для 26 зелий защиты от сил природы.",

	-- Step 76: Gather 26 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 26 {object:2045}"] = "Соберите: {object:2045} — 26 шт.",

	-- Step 77: Train Artisan Alchemy
	-- {skill:171} Alchemy
	["Train Artisan {skill:171}"] = "Изучите ранг «Искусник» в профессии «{skill:171}»",

	-- Step 80: Use Recipe: Nature Protection Potion
	["Taught at 195, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 195.",

	-- Step 81: Craft 26 Nature Protection Potions until 235
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 26 Nature Protection Potions until 235"] = "Приготовьте 26 зелий защиты от сил природы, чтобы поднять навык до 235",
	["Green for the last 5 points: a few extra may be needed."] = "На последних 5 очках рецепт уже зелёный, поэтому может понадобиться ещё несколько зелий.",

	-- Step 82: Buy 15 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 15 Crystal Vials"] = "Купите 15 хрустальных колб",
	["For 15 Elixirs of Greater Intellect."] = "Для 15 сильных эликсиров интеллекта.",

	-- Step 83: Gather 15 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Gather 15 {object:2043}"] = "Соберите: {object:2043} — 15 шт.",

	-- Step 84: Gather Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker, Purple Lotus and Sungrass until Herbalism 260
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {skill:182} Herbalism
	["Gather {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} and {item:8838} until {skill:182} 260"] = "Поднимите навык «{skill:182}» до 260, собирая травы: {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} и {item:8838}.",
	-- {skill:182} Herbalism
	["The next crafts need {skill:182} 260."] = "Для следующих рецептов нужен навык «{skill:182}» 260.",

	-- Step 85: Gather Goldthorn, Khadgar's Whisker, Purple Lotus, Sungrass and Golden Sansam until Herbalism 270
	-- {item:3821} Goldthorn · {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {skill:182} Herbalism
	["Gather {item:3821}, {object:2043}, {item:8831}, {item:8838} and {item:13464} until {skill:182} 270"] = "Поднимите навык «{skill:182}» до 270, собирая травы: {item:3821}, {object:2043}, {item:8831}, {item:8838} и {item:13464}.",

	-- Step 86: Gather Khadgar's Whisker, Purple Lotus, Sungrass, Golden Sansam and Dreamfoil until Herbalism 280
	-- {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {skill:182} Herbalism
	["Gather {object:2043}, {item:8831}, {item:8838}, {item:13464} and {item:13463} until {skill:182} 280"] = "Поднимите навык «{skill:182}» до 280, собирая травы: {object:2043}, {item:8831}, {item:8838}, {item:13464} и {item:13463}.",

	-- Step 87: Gather Khadgar's Whisker, Purple Lotus, Sungrass, Golden Sansam, Dreamfoil and Mountain Silversage until Herbalism 285
	-- {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {skill:182} Herbalism
	["Gather {object:2043}, {item:8831}, {item:8838}, {item:13464}, {item:13463} and {item:13465} until {skill:182} 285"] = "Поднимите навык «{skill:182}» до 285, собирая травы: {object:2043}, {item:8831}, {item:8838}, {item:13464}, {item:13463} и {item:13465}.",

	-- Step 88: Gather 15 Blindweed
	-- {item:8839} Blindweed
	["Gather 15 {item:8839}"] = "Соберите: {item:8839} — 15 шт.",

	-- Step 89: Learn Elixir of Greater Intellect
	-- {spell:11465} Elixir of Greater Intellect
	["Learn {spell:11465}"] = "Изучите рецепт «{spell:11465}»",

	-- Step 90: Craft 15 Elixirs of Greater Intellect until 250
	["Craft 15 Elixirs of Greater Intellect until 250"] = "Приготовьте 15 сильных эликсиров интеллекта, чтобы поднять навык до 250",

	-- Step 91: Buy 47 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 47 Leaded Vials"] = "Купите 47 освинцованных колб",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 47 Stonescale Oils."] = "Для 47 порций масла каменного угря.",

	-- Step 92: Get 47 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 47 {item:13422}"] = "Запаситесь реагентом: {item:13422} — 47 шт.",

	-- Step 93: Learn Stonescale Oil
	-- {spell:17551} Stonescale Oil
	["Learn {spell:17551}"] = "Изучите рецепт «{spell:17551}»",

	-- Step 94: Craft 47 Stonescale Oils · keep them all for the elixirs at 265
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 47 Stonescale Oils · keep them all for the elixirs at 265"] = "Приготовьте 47 порций масла каменного угря и сохраните всё масло для эликсиров на навыке 265",

	-- Step 95: Buy 10 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 10 Crystal Vials"] = "Купите 10 хрустальных колб",
	["For 10 Elixirs of Greater Intellect."] = "Для 10 сильных эликсиров интеллекта.",

	-- Step 96: Gather 10 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Gather 10 {object:2043}"] = "Соберите: {object:2043} — 10 шт.",

	-- Step 97: Gather 10 Blindweed
	-- {item:8839} Blindweed
	["Gather 10 {item:8839}"] = "Соберите: {item:8839} — 10 шт.",

	-- Step 98: Learn Elixir of Greater Intellect
	["Taught at 235, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 235.",

	-- Step 99: Craft 10 Elixirs of Greater Intellect until 265
	["Craft 10 Elixirs of Greater Intellect until 265"] = "Приготовьте 10 сильных эликсиров интеллекта, чтобы поднять навык до 265",

	-- Step 100: Buy 44 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 44 Crystal Vials"] = "Купите 44 хрустальные колбы",
	["For 44 Elixirs of Greater Defense."] = "Для 44 сильных эликсиров защиты.",

	-- Step 101: Gather 44 Sungrass
	-- {item:8838} Sungrass
	["Gather 44 {item:8838}"] = "Соберите: {item:8838} — 44 шт.",

	-- Step 102: Get 44 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 44 {item:13422}"] = "Запаситесь реагентом: {item:13422} — 44 шт.",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 44 Stonescale Oils, if yours are gone."] = "Для 44 порций масла каменного угря, если у вас не осталось масла.",

	-- Step 103: Buy 44 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 44 Leaded Vials"] = "Купите 44 освинцованные колбы",

	-- Step 104: Learn Stonescale Oil
	["Taught at 250, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 250.",

	-- Step 105: Craft 44 Stonescale Oils
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 44 Stonescale Oils"] = "Приготовьте 44 порции масла каменного угря",

	-- Step 106: Buy Recipe: Elixir of Superior Defense · Soolie Berryfizz
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:5178} Soolie Berryfizz
	["Buy {item:13478} · {npc:5178}"] = "Купите {item:13478} · Торговец: {npc:5178}",
	["Despite its name, it teaches Greater Defense."] = "Несмотря на название, по этому рецепту готовят сильный эликсир защиты.",

	-- Step 107: Buy Recipe: Elixir of Superior Defense · Kor'geld
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:3348} Kor'geld
	["Buy {item:13478} · {npc:3348}"] = "Купите {item:13478} · Торговец: {npc:3348}",

	-- Step 108: Use Recipe: Elixir of Superior Defense
	-- {item:13478} Recipe: Elixir of Superior Defense
	["Use {item:13478}"] = "Используйте {item:13478}",
	-- {item:13445} Elixir of Greater Defense
	["It teaches {item:13445}."] = "Вы изучите рецепт «{item:13445}».",

	-- Step 109: Gather Purple Lotus, Sungrass, Gromsblood, Golden Sansam, Dreamfoil, Mountain Silversage and Plaguebloom until Herbalism 300
	-- {item:8831} Purple Lotus · {item:8838} Sungrass · {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom · {skill:182} Herbalism
	["Gather {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} and {item:13466} until {skill:182} 300"] = "Поднимите навык «{skill:182}» до 300, собирая травы: {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} и {item:13466}.",
	-- {skill:182} Herbalism · {skill:171} Alchemy
	["{skill:182} 300 first: the guide ends with {skill:171}."] = "Сначала поднимите навык «{skill:182}» до 300. Последняя часть гайда посвящена профессии «{skill:171}».",

	-- Step 110: Craft 44 Elixirs of Greater Defense until 300
	["Craft 44 Elixirs of Greater Defense until 300"] = "Приготовьте 44 сильных эликсира защиты, чтобы поднять навык до 300",
	["Yellow from 280: short of 300? A few more do it."] = "С 280 рецепт жёлтый. Если не достигли 300, приготовьте ещё несколько эликсиров.",
}
