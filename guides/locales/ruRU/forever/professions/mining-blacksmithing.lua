-- Russian (ruRU): the guide forever/professions/mining-blacksmithing (forever/professions/mining-blacksmithing.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Blacksmithing
	-- {skill:164} Blacksmithing
	["Learn {skill:164}"] = "Изучите: {skill:164}",
	["No character level needed."] = "Уровень персонажа не важен.",

	-- Step 2: Buy a Blacksmith Hammer
	-- {item:5956} Blacksmith Hammer
	["Buy a {item:5956}"] = "Купите {item:5956}",
	["A tool: it stays in your bags; most recipes need it."] = "Держите молот в сумке: он нужен для большинства рецептов и не расходуется.",

	-- Step 3: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "Изучите: {skill:186}",

	-- Step 4: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Купите инструмент «{item:2901}».",
	["A tool: it stays in your bags, and mining needs it."] = "Инструмент остаётся в сумке и необходим для добычи руды.",

	-- Step 5: Mine Chunk of Amber and Copper until Mining 50
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 50"] = "Добывайте куски янтаря и медь, пока навык «{skill:186}» не достигнет 50",
	["Part of what the next crafts need; the rest after."] = "Это часть материалов для следующих рецептов. Остальное соберёте позже.",

	-- Step 6: Mine Chunk of Amber and Copper until Mining 65
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 65"] = "Добывайте куски янтаря и медь, пока навык «{skill:186}» не достигнет 65",

	-- Step 7: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Освойте профессию «{skill:186}» на уровне подмастерья.",

	-- Step 8: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "Изучите рецепт «{spell:2659}»",

	-- Step 9: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "Изучите рецепт «{spell:3304}»",

	-- Step 10: Mine Copper and Tin until Mining 125
	-- {skill:186} Mining
	["Mine Copper and Tin until {skill:186} 125"] = "Добывайте медь и олово, пока навык «{skill:186}» не достигнет 125",

	-- Step 11: Mine 198 Rough Stone
	-- {item:2835} Rough Stone
	["Mine 198 {item:2835}"] = "Добудьте: {item:2835} — 198 шт.",
	["For the crafts to 75."] = "Для прокачки навыка до 75.",

	-- Step 12: Craft 30 Rough Sharpening Stones until 25
	-- plural, as words: Rough Sharpening Stones = {spell:2660} Rough Sharpening Stone
	["Craft 30 Rough Sharpening Stones until 25"] = "Сделайте 30 грубых точил, чтобы поднять навык до 25",

	-- Step 13: Learn Rough Grinding Stone
	-- {spell:3320} Rough Grinding Stone
	["Learn {spell:3320}"] = "Изучите рецепт «{spell:3320}»",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Освойте профессию «{skill:186}» на уровне умельца.",

	-- Step 15: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "Изучите рецепт «{spell:3307}»",

	-- Step 16: Craft 84 Rough Grinding Stones until 75
	-- plural, as words: Rough Grinding Stones = {spell:3320} Rough Grinding Stone
	["Craft 84 Rough Grinding Stones until 75"] = "Сделайте 84 грубых шлифовальных камня, чтобы поднять навык до 75",

	-- Step 17: Mine Tin, Silver and Iron until Mining 155
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 155"] = "Добывайте олово, серебро и железо, пока навык «{skill:186}» не достигнет 155",

	-- Step 18: Mine Tin, Silver and Iron until Mining 175
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 175"] = "Добывайте олово, серебро и железо, пока навык «{skill:186}» не достигнет 175",

	-- Step 19: Mine 120 Coarse Stone
	-- {item:2836} Coarse Stone
	["Mine 120 {item:2836}"] = "Добудьте: {item:2836} — 120 шт.",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 60 Coarse Grinding Stones."] = "На 60 зернистых шлифовальных камней.",

	-- Step 20: Train Journeyman Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Journeyman {skill:164}"] = "Изучите {skill:164} (подмастерье)",

	-- Step 21: Learn Smelt Gold
	-- {spell:3308} Smelt Gold
	["Learn {spell:3308}"] = "Изучите рецепт «{spell:3308}»",

	-- Step 22: Learn Coarse Grinding Stone
	-- {spell:3326} Coarse Grinding Stone
	["Learn {spell:3326}"] = "Изучите рецепт «{spell:3326}»",

	-- Step 23: Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets"] = "Сделайте 60 зернистых шлифовальных камней и сохраните их для наручей и рукавиц",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 84."] = "На этих камнях навык «{skill:164}» поднимется примерно до 84.",

	-- Step 24: Mine 46 Copper Ore and 46 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 46 {item:2770} and 46 {item:2771}"] = "Добудьте: {item:2770} — 46 шт. и {item:2771} — 46 шт.",
	["For the crafts to 100."] = "Для изготовления предметов до навыка 100.",

	-- Step 25: Learn Smelt Tin
	-- {skill:186} Mining
	["Taught at {skill:186} 65, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 65 — этот шаг уже был ранее в гайде.",

	-- Step 27: Go to a forge
	["Go to a forge"] = "Подойдите к горну",
	["Smelting needs a forge."] = "Для выплавки нужен горн.",
	["Forge"] = "Горн",

	-- Step 28: Smelt 46 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 46 Copper Bars · Professions tab (K by default)"] = "Выплавьте 46 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 29: Smelt 46 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 46 Tin Bars · Professions tab (K by default)"] = "Выплавьте 46 оловянных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 30: Smelt 46 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 46 Bronze Bars · Professions tab (K by default)"] = "Выплавьте 46 бронзовых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 31: Learn Rough Bronze Leggings
	-- {spell:2668} Rough Bronze Leggings
	["Learn {spell:2668}"] = "Изучите рецепт «{spell:2668}»",

	-- Step 32: Go to an anvil
	["Go to an anvil"] = "Подойдите к наковальне",
	["Anvil"] = "Наковальня",

	-- Step 33: Craft 11 Rough Bronze Leggings until 95
	-- {spell:2668} Rough Bronze Leggings
	["Craft 11 {spell:2668} until 95"] = "Сделайте 11 пар по рецепту «{spell:2668}», чтобы поднять навык до 95",
	["These carry on from wherever the stones left you."] = "Переходите к поножам независимо от того, до какого навыка вы дошли на камнях.",

	-- Step 34: Get 20 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 20 {item:2836}"] = "Запаситесь материалом: {item:2836} × 20",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 10 Coarse Grinding Stones, if yours are gone."] = "На 10 зернистых шлифовальных камней, если ваши закончились.",

	-- Step 35: Learn Coarse Grinding Stone
	["Taught at 75, earlier in the guide."] = "Этот рецепт изучается при навыке 75, на одном из предыдущих шагов гайда.",

	-- Step 36: Craft 10 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 10 Coarse Grinding Stones"] = "Сделайте 10 зернистых шлифовальных камней",
	["Only if the ones made earlier are gone."] = "Только если у вас не осталось ничего из сделанного ранее.",

	-- Step 37: Learn Patterned Bronze Bracers
	-- {spell:2672} Patterned Bronze Bracers
	["Learn {spell:2672}"] = "Изучите рецепт «{spell:2672}»",

	-- Step 39: Craft 5 Patterned Bronze Bracers until 100
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 5 {spell:2672} until 100"] = "Сделайте 5 пар по рецепту «{spell:2672}», чтобы поднять навык до 100",

	-- Step 40: Mine 90 Heavy Stone
	-- {item:2838} Heavy Stone
	["Mine 90 {item:2838}"] = "Добудьте: {item:2838} × 90",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 30 Heavy Grinding Stones."] = "На 30 тяжёлых шлифовальных камней.",

	-- Step 41: Learn Heavy Grinding Stone
	-- {spell:3337} Heavy Grinding Stone
	["Learn {spell:3337}"] = "Изучите рецепт «{spell:3337}»",

	-- Step 42: Craft 30 Heavy Grinding Stones · keep them for the bracers at 185
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 30 Heavy Grinding Stones · keep them for the bracers at 185"] = "Сделайте 30 тяжёлых шлифовальных камней и сохраните их для наручей на навыке 185",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 115."] = "На этих камнях навык «{skill:164}» поднимется примерно до 115.",

	-- Step 43: Mine 25 Copper Ore and 25 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 25 {item:2770} and 25 {item:2771}"] = "Добудьте: {item:2770} × 25 и {item:2771} × 25",
	-- {spell:2672} Patterned Bronze Bracers
	["For 10 {spell:2672}."] = "Материалы для рецепта «{spell:2672}» на 10 изготовлений.",

	-- Step 47: Smelt 25 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 25 Copper Bars · Professions tab (K by default)"] = "Выплавьте 25 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 48: Smelt 25 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 25 Tin Bars · Professions tab (K by default)"] = "Выплавьте 25 оловянных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 49: Smelt 25 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 25 Bronze Bars · Professions tab (K by default)"] = "Выплавьте 25 бронзовых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 50: Get 40 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 40 {item:2836}"] = "Запаситесь материалом: {item:2836} × 40",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 20 Coarse Grinding Stones, if yours are gone."] = "На 20 зернистых шлифовальных камней, если ваши закончились.",

	-- Step 52: Craft 20 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 20 Coarse Grinding Stones"] = "Сделайте 20 зернистых шлифовальных камней",

	-- Step 53: Learn Patterned Bronze Bracers
	["Taught at 95, earlier in the guide."] = "Этот рецепт изучается при навыке 95, на одном из предыдущих шагов гайда.",

	-- Step 55: Craft 10 Patterned Bronze Bracers until 125
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 10 {spell:2672} until 125"] = "Сделайте 10 пар по рецепту «{spell:2672}», чтобы поднять навык до 125",

	-- Step 56: Mine 60 Copper Ore and 60 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 60 {item:2770} and 60 {item:2771}"] = "Добудьте: {item:2770} × 60 и {item:2771} × 60",
	-- {spell:3333} Silvered Bronze Gauntlets
	["For 15 {spell:3333}."] = "На 15 пар по рецепту «{spell:3333}».",

	-- Step 60: Smelt 60 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 60 Copper Bars · Professions tab (K by default)"] = "Выплавьте 60 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 61: Smelt 60 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 60 Tin Bars · Professions tab (K by default)"] = "Выплавьте 60 оловянных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 62: Smelt 60 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 60 Bronze Bars · Professions tab (K by default)"] = "Выплавьте 60 бронзовых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 63: Get 15 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 15 Silver Bars"] = "Запасите 15 серебряных слитков",

	-- Step 64: Get 60 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 60 {item:2836}"] = "Запаситесь материалом: {item:2836} × 60",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 30 Coarse Grinding Stones, if yours are gone."] = "На 30 зернистых шлифовальных камней, если ваши закончились.",

	-- Step 66: Craft 30 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 30 Coarse Grinding Stones"] = "Сделайте 30 зернистых шлифовальных камней",

	-- Step 67: Learn Silvered Bronze Gauntlets
	-- {spell:3333} Silvered Bronze Gauntlets
	["Learn {spell:3333}"] = "Изучите рецепт «{spell:3333}»",

	-- Step 69: Craft 15 Silvered Bronze Gauntlets until 140
	-- {spell:3333} Silvered Bronze Gauntlets
	["Craft 15 {spell:3333} until 140"] = "Сделайте 15 пар по рецепту «{spell:3333}», чтобы поднять навык до 140",
	-- {item:2842} Silver Bar
	-- plural, as words: Bronze Warhammers = {item:7956} Bronze Warhammer
	["{item:2842} dear? 15 Bronze Warhammers reach 140 too."] = "{item:2842} дорого стоит? На 15 бронзовых боевых молотах тоже можно поднять навык до 140.",

	-- Step 70: Buy 40 Green Dye
	-- {item:2605} Green Dye
	["Buy 40 {item:2605}"] = "Купите материал: {item:2605} × 40",
	-- {spell:3501} Green Iron Bracers
	["For 40 {spell:3501}."] = "На 40 пар по рецепту «{spell:3501}».",

	-- Step 71: Mine Iron, Gold and Mithril until Mining 200
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 200"] = "Добывайте железо, золото и мифрил, пока не поднимете навык «{skill:186}» до 200",

	-- Step 72: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Освойте ранг «Искусник» в профессии «{skill:186}»",

	-- Step 73: Mine Iron, Gold and Mithril until Mining 230
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 230"] = "Добывайте железо, золото и мифрил, пока не поднимете навык «{skill:186}» до 230",

	-- Step 74: Mine 240 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 240 {item:2772}"] = "Добудьте: {item:2772} × 240",

	-- Step 75: Learn Smelt Iron
	-- {skill:186} Mining
	["Taught at {skill:186} 125, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 125 (см. выше в гайде).",

	-- Step 77: Smelt 240 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 240 Iron Bars · Professions tab (K by default)"] = "Выплавьте 240 железных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 78: Train Expert Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Expert {skill:164}"] = "Изучите {skill:164} (умелец)",

	-- Step 79: Learn Green Iron Bracers
	-- {spell:3501} Green Iron Bracers
	["Learn {spell:3501}"] = "Изучите рецепт «{spell:3501}»",

	-- Step 81: Craft 40 Green Iron Bracers until 175
	-- {spell:3501} Green Iron Bracers
	["Craft 40 {spell:3501} until 175"] = "Изготовьте по рецепту «{spell:3501}» 40 пар наручей, чтобы поднять навык до 175",

	-- Step 82: Mine 60 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 60 {item:7912}"] = "Добудьте: {item:7912} × 60",
	["For the crafts to 185."] = "Для изготовления предметов до навыка 185.",

	-- Step 83: Learn Solid Grinding Stone
	-- {spell:9920} Solid Grinding Stone
	["Learn {spell:9920}"] = "Изучите рецепт «{spell:9920}»",

	-- Step 84: Learn Solid Sharpening Stone
	-- {spell:9918} Solid Sharpening Stone
	["Learn {spell:9918}"] = "Изучите рецепт «{spell:9918}»",
	["For 180-185: taught now, saving a trip."] = "Рецепт пригодится на 180–185. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 85: Learn Golden Scale Bracers
	-- {spell:7223} Golden Scale Bracers
	["Learn {spell:7223}"] = "Изучите рецепт «{spell:7223}»",
	["For 185-195: taught now, saving a trip."] = "Рецепт пригодится на 185–195. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 86: Craft 8 Solid Grinding Stones · keep them for 210
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 8 Solid Grinding Stones · keep them for 210"] = "Изготовьте 8 твердых шлифованных камней и сохраните их до навыка 210",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 180."] = "Так вы поднимете навык «{skill:164}» примерно до 180.",

	-- Step 87: Craft 28 Solid Sharpening Stones until 185
	-- plural, as words: Solid Sharpening Stones = {item:7964} Solid Sharpening Stone
	["Craft 28 Solid Sharpening Stones until 185"] = "Изготовьте 28 твердых точил, чтобы поднять навык до 185",
	["Green from 180: short of 185? A few more do it."] = "С 180 рецепт зеленый. Если навык еще не достиг 185, изготовьте еще несколько точил.",

	-- Step 88: Buy 75 Coal
	["Buy 75 Coal"] = "Купите 75 ед. угля",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "Для выплавки требуется 1 ед. угля на слиток: {item:3859}.",

	-- Step 89: Learn Smelt Steel
	-- {spell:3569} Smelt Steel
	["Learn {spell:3569}"] = "Изучите умение «{spell:3569}»",
	["The bars next are smelted from what you mine."] = "На следующих шагах вы выплавите слитки из добытой руды.",

	-- Step 90: Mine 75 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 75 {item:2772}"] = "Добудьте: {item:2772} × 75",
	-- {item:6040} Golden Scale Bracers
	["For 15 {item:6040}."] = "Из этого вы изготовите: {item:6040} × 15.",

	-- Step 92: Learn Smelt Steel
	-- {skill:186} Mining
	["Taught at {skill:186} 165, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 165 (см. выше в гайде).",

	-- Step 94: Smelt 75 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 75 Iron Bars · Professions tab (K by default)"] = "Выплавьте 75 железных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 95: Smelt 75 Steel Bars · Professions tab (K by default)
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Smelt 75 Steel Bars · Professions tab (K by default)"] = "Выплавьте 75 стальных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 96: Get 90 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 90 {item:2838}"] = "Запаситесь материалом: {item:2838} × 90",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 30 Heavy Grinding Stones, if yours are gone."] = "Для 30 тяжелых шлифованных камней, если ваши уже закончились.",

	-- Step 97: Learn Heavy Grinding Stone
	["Taught at 100, earlier in the guide."] = "Этот рецепт изучают раньше по гайду, при навыке 100.",

	-- Step 98: Craft 30 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 30 Heavy Grinding Stones"] = "Изготовьте 30 тяжелых шлифованных камней",

	-- Step 99: Learn Golden Scale Bracers
	["Taught at 175, earlier in the guide."] = "Этот рецепт изучают раньше по гайду, при навыке 175.",

	-- Step 101: Craft 15 Golden Scale Bracers until 195
	-- {item:6040} Golden Scale Bracers
	["Craft 15 {item:6040} until 195"] = "Изготовьте до навыка 195: {item:6040} × 15",
	["The Alliance Armorsmithing quest asks for 6 of these."] = "Для задания Альянса на специализацию бронника нужны 6 пар таких наручей.",

	-- Step 102: Learn Smelt Mithril
	-- {spell:10097} Smelt Mithril
	["Learn {spell:10097}"] = "Изучите умение «{spell:10097}»",

	-- Step 103: Mine Gold, Mithril and Truesilver until Mining 245
	-- {skill:186} Mining
	["Mine Gold, Mithril and Truesilver until {skill:186} 245"] = "Добывайте золото, мифрил и истинное серебро, пока не поднимете навык «{skill:186}» до 245",

	-- Step 104: Mine Mithril, Truesilver and Small Thorium until Mining 275
	-- {skill:186} Mining
	["Mine Mithril, Truesilver and Small Thorium until {skill:186} 275"] = "Добывайте мифрил, истинное серебро и торий из малых ториевых жил, пока не поднимете навык «{skill:186}» до 275",

	-- Step 105: Mine 204 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 204 {item:3858}"] = "Добудьте: {item:3858} × 204",
	-- {item:7920} Mithril Plate Pants
	["For 17 {item:7920}."] = "Из этого вы изготовите: {item:7920} × 17.",

	-- Step 106: Learn Smelt Mithril
	-- {skill:186} Mining
	["Taught at {skill:186} 175, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 175 (см. выше в гайде).",

	-- Step 108: Smelt 204 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 204 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 204 мифриловых слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 109: Learn Mithril Plate Pants
	-- {spell:9931} Mithril Plate Pants
	["Learn {spell:9931}"] = "Изучите рецепт «{spell:9931}»",

	-- Step 111: Craft 17 Mithril Plate Pants until 210
	-- {item:7920} Mithril Plate Pants
	["Craft 17 {item:7920} until 210"] = "Изготовьте до навыка 210: {item:7920} × 17",

	-- Step 112: Choose your specialisation
	["Choose your specialisation"] = "Выберите специализацию",
	["Plate armour, best for tanks"] = "Латные доспехи — лучший выбор для танков",
	["Weapon recipes, then a master"] = "Рецепты оружия, затем выбор мастера",
	["Not now"] = "Не сейчас",
	-- {skill:164} Blacksmithing
	["Final once you finish its quest. Unlearning {skill:164} resets it."] = "Выбор окончателен после выполнения задания. Забыв {skill:164}, вы сбросите его.",

	-- Step 113: Reach level 40
	["Reach level 40"] = "Достигните 40-го уровня",
	["The quests ask for level 40."] = "Для этих заданий нужен 40-й уровень.",

	-- Step 114: Accept The Art of the Armorsmith
	-- {quest:5283} The Art of the Armorsmith
	["Accept {quest:5283}"] = "Примите задание «{quest:5283}»",

	-- Step 115: Accept The Origins of Smithing
	-- {quest:2758} The Origins of Smithing
	["Accept {quest:2758}"] = "Примите задание «{quest:2758}»",

	-- Step 116: Get 30 Coal
	["Get 30 Coal"] = "Запасите 30 ед. угля",

	-- Step 117: Get 30 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 30 Steel Bars"] = "Запасите 30 стальных слитков",
	-- {item:6040} Golden Scale Bracers
	["For 6 {item:6040}."] = "Из них предстоит изготовить: {item:6040} × 6.",

	-- Step 118: Get 36 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 36 {item:2838}"] = "Запаситесь материалом: {item:2838} × 36",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 12 Heavy Grinding Stones."] = "Для 12 тяжелых шлифованных камней.",

	-- Step 120: Craft 12 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 12 Heavy Grinding Stones"] = "Изготовьте 12 тяжелых шлифованных камней",

	-- Step 123: Craft 6 Golden Scale Bracers
	-- {item:6040} Golden Scale Bracers
	["Craft 6 {item:6040}"] = "Изготовьте: {item:6040} × 6",

	-- Step 124: Hand in The Origins of Smithing
	-- {quest:2758} The Origins of Smithing
	["Hand in {quest:2758}"] = "Сдайте задание «{quest:2758}»",

	-- Step 125: Accept In Search of Galvan
	-- {quest:2759} In Search of Galvan
	["Accept {quest:2759}"] = "Примите задание «{quest:2759}»",

	-- Step 126: Hand in In Search of Galvan
	-- {quest:2759} In Search of Galvan
	["Hand in {quest:2759}"] = "Сдайте задание «{quest:2759}»",

	-- Step 127: Accept The Art of the Armorsmith
	-- {quest:5301} The Art of the Armorsmith
	["Accept {quest:5301}"] = "Примите задание «{quest:5301}»",

	-- Step 128: Accept The Old Ways
	-- {quest:2756} The Old Ways
	["Accept {quest:2756}"] = "Примите задание «{quest:2756}»",

	-- Step 129: Get 120 Coal
	["Get 120 Coal"] = "Запасите 120 ед. угля",

	-- Step 130: Get 120 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 120 Steel Bars"] = "Запасите 120 стальных слитков",
	-- plural, as words: Steel Breastplates = {item:7963} Steel Breastplate
	["For 4 Steel Breastplates."] = "Для 4 стальных кирас.",

	-- Step 132: Get 16 Solid Stone
	-- {item:7912} Solid Stone
	["Get 16 {item:7912}"] = "Запаситесь материалом: {item:7912} × 16",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 4 Solid Grinding Stones."] = "Для 4 твердых шлифованных камней.",

	-- Step 136: Craft 4 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 4 Solid Grinding Stones"] = "Изготовьте 4 твердых шлифованных камня",

	-- Step 137: Learn Steel Breastplate
	-- {spell:9916} Steel Breastplate
	["Learn {spell:9916}"] = "Изучите рецепт «{spell:9916}»",

	-- Step 139: Craft 4 Steel Breastplates
	-- plural, as words: Steel Breastplates = {item:7963} Steel Breastplate
	["Craft 4 Steel Breastplates"] = "Изготовьте 4 стальные кирасы",

	-- Step 140: Learn Steel Plate Helm
	-- {spell:9935} Steel Plate Helm
	["Learn {spell:9935}"] = "Изучите рецепт «{spell:9935}»",

	-- Step 142: Craft 4 Steel Plate Helms
	-- plural, as words: Steel Plate Helms = {item:7922} Steel Plate Helm
	["Craft 4 Steel Plate Helms"] = "Выкуйте 4 стальных латных шлема",

	-- Step 143: Hand in The Old Ways
	-- {quest:2756} The Old Ways
	["Hand in {quest:2756}"] = "Сдайте задание «{quest:2756}»",

	-- Step 144: Accept Booty Bay or Bust!
	-- {quest:2757} Booty Bay or Bust!
	["Accept {quest:2757}"] = "Примите задание «{quest:2757}»",

	-- Step 145: Hand in Booty Bay or Bust!
	-- {quest:2757} Booty Bay or Bust!
	["Hand in {quest:2757}"] = "Сдайте задание «{quest:2757}»",

	-- Step 146: Accept The Mithril Order
	-- {quest:2760} The Mithril Order
	["Accept {quest:2760}"] = "Примите задание «{quest:2760}»",

	-- Step 147: Hand in The Mithril Order
	-- {quest:2760} The Mithril Order
	["Hand in {quest:2760}"] = "Сдайте задание «{quest:2760}»",

	-- Step 148: Accept Smelt On, Smelt Off
	-- {quest:2761} Smelt On, Smelt Off
	["Accept {quest:2761}"] = "Примите задание «{quest:2761}»",

	-- Step 149: Accept The Great Silver Deceiver
	-- {quest:2762} The Great Silver Deceiver
	["Accept {quest:2762}"] = "Примите задание «{quest:2762}»",

	-- Step 150: Accept The Art of the Imbue
	-- {quest:2763} The Art of the Imbue
	["Accept {quest:2763}"] = "Примите задание «{quest:2763}»",

	-- Step 151: Get 40 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 40 Iron Bars"] = "Добудьте 40 железных слитков",
	-- {quest:2761} Smelt On, Smelt Off
	["For {quest:2761}."] = "Для задания «{quest:2761}».",

	-- Step 152: Get 120 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 120 Mithril Bars"] = "Добудьте 120 мифриловых слитков",

	-- Step 153: Get 5 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 5 Truesilver Bars"] = "Добудьте 5 слитков истинного серебра",
	-- {quest:2762} The Great Silver Deceiver
	["For {quest:2762}."] = "Для задания «{quest:2762}».",

	-- Step 154: Get 4 Citrine
	-- {item:3864} Citrine
	["Get 4 {item:3864}"] = "Добудьте: {item:3864} — 4 шт.",
	-- {quest:2763} The Art of the Imbue
	["For {quest:2763}."] = "Для задания «{quest:2763}».",

	-- Step 155: Hand in Smelt On, Smelt Off
	-- {quest:2761} Smelt On, Smelt Off
	["Hand in {quest:2761}"] = "Сдайте задание «{quest:2761}»",

	-- Step 156: Hand in The Great Silver Deceiver
	-- {quest:2762} The Great Silver Deceiver
	["Hand in {quest:2762}"] = "Сдайте задание «{quest:2762}»",

	-- Step 157: Hand in The Art of the Imbue
	-- {quest:2763} The Art of the Imbue
	["Hand in {quest:2763}"] = "Сдайте задание «{quest:2763}»",

	-- Step 158: Accept Galvan's Finest Pupil
	-- {quest:2764} Galvan's Finest Pupil
	["Accept {quest:2764}"] = "Примите задание «{quest:2764}»",

	-- Step 159: Hand in Galvan's Finest Pupil
	-- {quest:2764} Galvan's Finest Pupil
	["Hand in {quest:2764}"] = "Сдайте задание «{quest:2764}»",

	-- Step 160: Accept A Good Head On Your Shoulders
	-- {quest:2771} A Good Head On Your Shoulders
	["Accept {quest:2771}"] = "Примите задание «{quest:2771}»",

	-- Step 161: Accept The World At Your Feet
	-- {quest:2772} The World At Your Feet
	["Accept {quest:2772}"] = "Примите задание «{quest:2772}»",

	-- Step 162: Accept The Mithril Kid
	-- {quest:2773} The Mithril Kid
	["Accept {quest:2773}"] = "Примите задание «{quest:2773}»",

	-- Step 164: Accept The Way of the Weaponsmith
	-- {quest:5284} The Way of the Weaponsmith
	["Accept {quest:5284}"] = "Примите задание «{quest:5284}»",

	-- Step 165: Accept The Way of the Weaponsmith
	-- {quest:5302} The Way of the Weaponsmith
	["Accept {quest:5302}"] = "Примите задание «{quest:5302}»",

	-- Step 166: Get 32 Coal
	["Get 32 Coal"] = "Добудьте 32 куска угля",

	-- Step 167: Get 32 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 32 Steel Bars"] = "Добудьте 32 стальных слитка",
	-- plural, as words: Moonsteel Broadswords = {spell:3496} Moonsteel Broadsword
	["For 4 Moonsteel Broadswords."] = "Для 4 палашей лунной стали.",

	-- Step 168: Get 48 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 48 {item:2838}"] = "Добудьте: {item:2838} — 48 шт.",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 16 Heavy Grinding Stones."] = "Для 16 тяжелых шлифовальных камней.",

	-- Step 169: Get 12 Lesser Moonstone
	-- {item:1705} Lesser Moonstone
	["Get 12 {item:1705}"] = "Добудьте: {item:1705} — 12 шт.",

	-- Step 170: Get 28 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 28 {item:4234}"] = "Добудьте: {item:4234} — 28 шт.",

	-- Step 171: Get 56 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 56 Iron Bars"] = "Добудьте 56 железных слитков",
	-- plural, as words: Massive Iron Axes = {spell:3498} Massive Iron Axe
	["For 4 Massive Iron Axes."] = "Для 4 массивных железных топоров.",

	-- Step 172: Get 16 Gold Bars
	-- plural, as words: Gold Bars = {item:3577} Gold Bar
	["Get 16 Gold Bars"] = "Добудьте 16 золотых слитков",

	-- Step 173: Get 56 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 56 Mithril Bars"] = "Добудьте 56 мифриловых слитков",
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["For 2 Heavy Mithril Axes."] = "Для 2 тяжелых мифриловых топоров.",

	-- Step 176: Get 2 Black Pearls
	-- plural, as words: Black Pearls = {item:7971} Black Pearl
	["Get 2 Black Pearls"] = "Добудьте 2 черные жемчужины",
	-- plural, as words: Big Black Maces = {item:7945} Big Black Mace
	["For 2 Big Black Maces."] = "Для 2 больших черных палиц.",

	-- Step 177: Get 8 Shadowgem
	-- {item:1210} Shadowgem
	["Get 8 {item:1210}"] = "Добудьте: {item:1210} — 8 шт.",

	-- Step 178: Get 4 Thick Leather
	-- {item:4304} Thick Leather
	["Get 4 {item:4304}"] = "Добудьте: {item:4304} — 4 шт.",

	-- Step 179: Get 16 Strong Flux
	-- {item:3466} Strong Flux
	["Get 16 {item:3466}"] = "Добудьте: {item:3466} — 16 шт.",

	-- Step 181: Craft 16 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 16 Heavy Grinding Stones"] = "Изготовьте 16 тяжелых шлифовальных камней",

	-- Step 184: Buy Plans: Moonsteel Broadsword · Zarena Cromwind
	-- {item:12163} Plans: Moonsteel Broadsword · {npc:2482} Zarena Cromwind
	["Buy {item:12163} · {npc:2482}"] = "Купите {item:12163} · Торговец: {npc:2482}",

	-- Step 185: Use Plans: Moonsteel Broadsword
	-- {item:12163} Plans: Moonsteel Broadsword
	["Use {item:12163}"] = "Используйте {item:12163}",

	-- Step 187: Craft 4 Moonsteel Broadswords
	-- plural, as words: Moonsteel Broadswords = {spell:3496} Moonsteel Broadsword
	["Craft 4 Moonsteel Broadswords"] = "Выкуйте 4 палаша лунной стали",

	-- Step 188: Buy Plans: Massive Iron Axe · Jaquilina Dramet
	-- {item:12164} Plans: Massive Iron Axe · {npc:2483} Jaquilina Dramet
	["Buy {item:12164} · {npc:2483}"] = "Купите {item:12164} · Торговец: {npc:2483}",

	-- Step 189: Buy Plans: Massive Iron Axe · Vharr or Jaquilina Dramet
	-- {item:12164} Plans: Massive Iron Axe · {npc:1146} Vharr · {npc:2483} Jaquilina Dramet
	["Buy {item:12164} · {npc:1146} or {npc:2483}"] = "Купите {item:12164} · Торговец: {npc:1146} или {npc:2483}",

	-- Step 190: Use Plans: Massive Iron Axe
	-- {item:12164} Plans: Massive Iron Axe
	["Use {item:12164}"] = "Используйте {item:12164}",

	-- Step 192: Craft 4 Massive Iron Axes
	-- plural, as words: Massive Iron Axes = {spell:3498} Massive Iron Axe
	["Craft 4 Massive Iron Axes"] = "Выкуйте 4 массивных железных топора",

	-- Step 193: Learn Heavy Mithril Axe
	-- {spell:9993} Heavy Mithril Axe
	["Learn {spell:9993}"] = "Изучите рецепт «{spell:9993}»",

	-- Step 195: Craft 2 Heavy Mithril Axes
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["Craft 2 Heavy Mithril Axes"] = "Выкуйте 2 тяжелых мифриловых топора",

	-- Step 196: Learn Big Black Mace
	-- {spell:10001} Big Black Mace
	["Learn {spell:10001}"] = "Изучите рецепт «{spell:10001}»",

	-- Step 198: Craft 2 Big Black Maces
	-- plural, as words: Big Black Maces = {item:7945} Big Black Mace
	["Craft 2 Big Black Maces"] = "Выкуйте 2 большие черные палицы",

	-- Step 199: Hand in The Way of the Weaponsmith
	-- {quest:5284} The Way of the Weaponsmith
	["Hand in {quest:5284}"] = "Сдайте задание «{quest:5284}»",

	-- Step 200: Hand in The Way of the Weaponsmith
	-- {quest:5302} The Way of the Weaponsmith
	["Hand in {quest:5302}"] = "Сдайте задание «{quest:5302}»",

	-- Step 201: Train Artisan Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Artisan {skill:164}"] = "Освойте ранг «Искусник» в профессии «{skill:164}»",

	-- Step 202: Buy Plans: Mithril Spurs at the Auction House
	-- {item:7989} Plans: Mithril Spurs
	["Buy {item:7989} at the Auction House"] = "Купите на аукционе {item:7989}",
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Saves about 130 Thorium and 150 Mithril Bars."] = "Так вы сэкономите около 130 ториевых и 150 мифриловых слитков.",
	["None listed, or too dear"] = "Нет в продаже или слишком дорого",

	-- Step 203: Use Plans: Mithril Spurs
	-- {item:7989} Plans: Mithril Spurs
	["Use {item:7989}"] = "Используйте {item:7989}",
	-- {item:7969} Mithril Spurs
	["It teaches {item:7969}."] = "Вы научитесь изготавливать {item:7969}.",

	-- Step 204: Mine 148 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 148 {item:7912}"] = "Добудьте: {item:7912} × 148",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 37 Solid Grinding Stones."] = "Для 37 твердых шлифовальных камней.",

	-- Step 205: Mine 264 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 264 {item:3858}"] = "Добудьте: {item:3858} × 264",
	-- {item:7969} Mithril Spurs
	["For 15 {item:7969}."] = "Из этого вы изготовите: {item:7969} × 15.",

	-- Step 208: Smelt 60 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 60 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 60 мифриловых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 210: Craft 37 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 37 Solid Grinding Stones"] = "Изготовьте 37 твердых шлифовальных камней",
	["Parts for the spurs; no skill points from these."] = "Камни нужны для изготовления шпор. За сами камни очков навыка не получите.",

	-- Step 212: Craft 15 Mithril Spurs until 225
	-- {item:7969} Mithril Spurs
	["Craft 15 {item:7969} until 225"] = "Изготовьте {item:7969} × 15, чтобы поднять навык до 225",

	-- Step 213: Mine 16 Dense Stone
	-- {item:12365} Dense Stone
	["Mine 16 {item:12365}"] = "Добудьте: {item:12365} × 16",
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["For 16 Dense Sharpening Stones."] = "Для 16 массивных точил.",

	-- Step 214: Learn Dense Sharpening Stone
	-- {spell:16641} Dense Sharpening Stone
	["Learn {spell:16641}"] = "Изучите рецепт «{spell:16641}»",

	-- Step 215: Craft 16 Dense Sharpening Stones until 235
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["Craft 16 Dense Sharpening Stones until 235"] = "Изготовьте 16 массивных точил, чтобы поднять навык до 235",

	-- Step 216: Mine 336 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 336 {item:7912}"] = "Добудьте: {item:7912} × 336",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 84 Solid Grinding Stones."] = "Для 84 твердых шлифовальных камней.",

	-- Step 217: Mine 112 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 112 {item:3858}"] = "Добудьте: {item:3858} × 112",
	-- {item:7969} Mithril Spurs
	["For 28 {item:7969}."] = "Из этого вы изготовите: {item:7969} × 28.",

	-- Step 220: Smelt 112 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 112 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 112 мифриловых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 222: Craft 84 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 84 Solid Grinding Stones"] = "Изготовьте 84 твердых шлифовальных камня",

	-- Step 224: Craft 28 Mithril Spurs until 245
	-- {item:7969} Mithril Spurs
	["Craft 28 {item:7969} until 245"] = "Изготовьте {item:7969} × 28, чтобы поднять навык до 245",

	-- Step 225: Mine 276 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 276 {item:3858}"] = "Добудьте: {item:3858} × 276",
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["For 6 Heavy Mithril Axes."] = "Для 6 тяжелых мифриловых топоров.",

	-- Step 228: Smelt 72 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 72 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 72 мифриловых слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 229: Get 12 Citrine
	-- {item:3864} Citrine
	["Get 12 {item:3864}"] = "Запаситесь материалом: {item:3864} × 12",

	-- Step 230: Get 24 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 24 {item:4234}"] = "Запаситесь материалом: {item:4234} × 24",

	-- Step 231: Get 24 Solid Stone
	-- {item:7912} Solid Stone
	["Get 24 {item:7912}"] = "Запаситесь материалом: {item:7912} × 24",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 6 Solid Grinding Stones, if yours are gone."] = "Для 6 твердых шлифовальных камней, если ваши закончились.",

	-- Step 233: Craft 6 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 6 Solid Grinding Stones"] = "Изготовьте 6 твердых шлифовальных камней",

	-- Step 236: Craft 6 Heavy Mithril Axes until 215
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["Craft 6 Heavy Mithril Axes until 215"] = "Изготовьте 6 тяжелых мифриловых топоров, чтобы поднять навык до 215",
	["The Weaponsmithing quest asks for 2 of these."] = "Для задания на специализацию оружейника нужны 2 таких топора.",

	-- Step 237: Mine 100 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 100 {item:3858}"] = "Добудьте: {item:3858} × 100",
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["For 10 Mithril Coifs."] = "Для 10 мифриловых капюшонов.",

	-- Step 240: Smelt 100 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 100 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 100 мифриловых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 241: Get 60 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 60 {item:4338}"] = "Запаситесь материалом: {item:4338} × 60",

	-- Step 242: Learn Mithril Coif
	-- {spell:9961} Mithril Coif
	["Learn {spell:9961}"] = "Изучите рецепт «{spell:9961}»",

	-- Step 244: Craft 10 Mithril Coifs until 225
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["Craft 10 Mithril Coifs until 225"] = "Изготовьте 10 мифриловых капюшонов, чтобы поднять навык до 225",
	["The Armorsmithing quest asks for 2 of these."] = "Для задания на специализацию бронника нужны 2 таких капюшона.",

	-- Step 248: Mine 154 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 154 {item:3858}"] = "Добудьте: {item:3858} × 154",
	-- {item:7933} Heavy Mithril Boots
	["For 11 {item:7933}."] = "Для 11 пар сапог ({item:7933}).",

	-- Step 251: Smelt 154 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 154 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 154 мифриловых слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 252: Get 44 Thick Leather
	-- {item:4304} Thick Leather
	["Get 44 {item:4304}"] = "Запаситесь материалом: {item:4304} × 44",

	-- Step 253: Learn Heavy Mithril Boots
	-- {spell:9968} Heavy Mithril Boots
	["Learn {spell:9968}"] = "Изучите рецепт «{spell:9968}»",

	-- Step 255: Craft 11 Heavy Mithril Boots until 240
	-- {item:7933} Heavy Mithril Boots
	["Craft 11 {item:7933} until 240"] = "Изготовьте {item:7933} × 11, чтобы поднять навык до 240",

	-- Step 256: Get 5 Aquamarine
	-- {item:7909} Aquamarine
	["Get 5 {item:7909}"] = "Запаситесь материалом: {item:7909} × 5",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts."] = "Для 5 императорских латных поясов.",

	-- Step 257: Get 30 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 30 {item:8170}"] = "Запаситесь материалом: {item:8170} × 30",

	-- Step 258: Learn Smelt Thorium
	-- {spell:16153} Smelt Thorium
	["Learn {spell:16153}"] = "Изучите умение «{spell:16153}»",

	-- Step 259: Mine Truesilver, Small Thorium and Rich Thorium until Mining 300
	-- {skill:186} Mining
	["Mine Truesilver, Small Thorium and Rich Thorium until {skill:186} 300"] = "Добывайте истинное серебро, а также торий из малых и богатых ториевых жил, пока не поднимете навык «{skill:186}» до 300",

	-- Step 260: Mine 150 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 150 {item:10620}"] = "Добудьте: {item:10620} × 150",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts and the plans."] = "На чертеж и изготовление 5 императорских латных поясов.",

	-- Step 261: Learn Smelt Thorium
	-- {skill:186} Mining
	["Taught at {skill:186} 250, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 250 (см. выше в гайде).",

	-- Step 263: Smelt 150 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 150 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 150 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 264: Reach level 50
	["Reach level 50"] = "Достигните 50-го уровня",
	-- {quest:7652} A Blue Light Bargain
	["{quest:7652} asks for level 50."] = "Для задания «{quest:7652}» нужен 50-й уровень.",

	-- Step 265: Hand in A Blue Light Bargain
	-- {quest:7652} A Blue Light Bargain
	["Hand in {quest:7652}"] = "Сдайте задание «{quest:7652}»",

	-- Step 266: Hand in Imperial Plate Belt
	-- {quest:7653} Imperial Plate Belt
	["Hand in {quest:7653}"] = "Сдайте задание «{quest:7653}»",

	-- Step 267: Hand in Imperial Plate Bracer
	-- {quest:7655} Imperial Plate Bracer
	["Hand in {quest:7655}"] = "Сдайте задание «{quest:7655}»",

	-- Step 268: Use Plans: Imperial Plate Belt
	-- {item:12688} Plans: Imperial Plate Belt
	["Use {item:12688}"] = "Используйте {item:12688}",
	-- {quest:7653} Imperial Plate Belt
	["It teaches {quest:7653}."] = "Вы изучите рецепт «{quest:7653}».",

	-- Step 270: Craft 5 Imperial Plate Belts until 245
	-- plural, as words: Imperial Plate Belts = {item:12424} Imperial Plate Belt
	["Craft 5 Imperial Plate Belts until 245"] = "Выкуйте 5 императорских латных поясов, чтобы поднять навык до 245",

	-- Step 271: Get 114 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 114 Mithril Bars"] = "Соберите 114 мифриловых слитков",
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["For 2 Mithril Coifs."] = "Для 2 мифриловых капюшонов.",

	-- Step 272: Get 18 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 18 {item:4338}"] = "Соберите: {item:4338} × 18",

	-- Step 273: Get 14 Thick Leather
	-- {item:4304} Thick Leather
	["Get 14 {item:4304}"] = "Соберите: {item:4304} × 14",
	-- {item:7933} Heavy Mithril Boots
	["For 2 {item:7933}."] = "Для изготовления: {item:7933} × 2.",

	-- Step 274: Get 3 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 3 Truesilver Bars"] = "Соберите 3 слитка истинного серебра",
	-- {item:7928} Ornate Mithril Shoulders
	["For 1 {item:7928}."] = "Для изготовления: {item:7928} × 1.",

	-- Step 275: Get 1 Aquamarine
	-- {item:7909} Aquamarine
	["Get 1 {item:7909}"] = "Соберите: {item:7909} × 1",
	-- {item:7926} Ornate Mithril Pants
	["For 1 {item:7926}."] = "Для изготовления: {item:7926} × 1.",

	-- Step 276: Get 8 Solid Stone
	-- {item:7912} Solid Stone
	["Get 8 {item:7912}"] = "Соберите: {item:7912} × 8",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 2 Solid Grinding Stones."] = "Для 2 твердых шлифовальных камней.",

	-- Step 278: Craft 2 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 2 Solid Grinding Stones"] = "Изготовьте 2 твердых шлифовальных камня",

	-- Step 281: Craft 2 Mithril Coifs
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["Craft 2 Mithril Coifs"] = "Выкуйте 2 мифриловых капюшона",

	-- Step 284: Craft 2 Heavy Mithril Boots
	-- {item:7933} Heavy Mithril Boots
	["Craft 2 {item:7933}"] = "Выкуйте: {item:7933} × 2",

	-- Step 285: Learn Heavy Mithril Breastplate
	-- {spell:9959} Heavy Mithril Breastplate
	["Learn {spell:9959}"] = "Изучите рецепт «{spell:9959}»",

	-- Step 287: Craft 2 Heavy Mithril Breastplates
	-- plural, as words: Heavy Mithril Breastplates = {item:7930} Heavy Mithril Breastplate
	["Craft 2 Heavy Mithril Breastplates"] = "Выкуйте 2 тяжелые мифриловые кирасы",

	-- Step 288: Use Plans: Ornate Mithril Shoulders
	-- {item:7985} Plans: Ornate Mithril Shoulders
	["Use {item:7985}"] = "Используйте {item:7985}",

	-- Step 290: Craft 1 Ornate Mithril Shoulders
	-- {item:7928} Ornate Mithril Shoulders
	["Craft 1 {item:7928}"] = "Выкуйте: {item:7928} × 1",

	-- Step 291: Use Plans: Ornate Mithril Pants
	-- {item:7983} Plans: Ornate Mithril Pants
	["Use {item:7983}"] = "Используйте {item:7983}",

	-- Step 293: Craft 1 Ornate Mithril Pants
	-- {item:7926} Ornate Mithril Pants
	["Craft 1 {item:7926}"] = "Выкуйте: {item:7926} × 1",

	-- Step 294: Use Plans: Ornate Mithril Gloves
	-- {item:7984} Plans: Ornate Mithril Gloves
	["Use {item:7984}"] = "Используйте {item:7984}",

	-- Step 296: Craft 1 Ornate Mithril Gloves
	-- {item:7927} Ornate Mithril Gloves
	["Craft 1 {item:7927}"] = "Выкуйте: {item:7927} × 1",

	-- Step 297: Hand in A Good Head On Your Shoulders
	-- {quest:2771} A Good Head On Your Shoulders
	["Hand in {quest:2771}"] = "Сдайте задание «{quest:2771}»",

	-- Step 298: Hand in The World At Your Feet
	-- {quest:2772} The World At Your Feet
	["Hand in {quest:2772}"] = "Сдайте задание «{quest:2772}»",

	-- Step 299: Hand in The Mithril Kid
	-- {quest:2773} The Mithril Kid
	["Hand in {quest:2773}"] = "Сдайте задание «{quest:2773}»",

	-- Step 300: Get 108 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 108 Mithril Bars"] = "Соберите 108 мифриловых слитков",
	-- plural, as words: Ornate Mithril Helms = {item:7937} Ornate Mithril Helm
	["For 4 Ornate Mithril Helms."] = "Для 4 изысканных мифриловых шлемов.",

	-- Step 301: Get 18 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 18 Truesilver Bars"] = "Соберите 18 слитков истинного серебра",

	-- Step 302: Get 4 Black Pearls
	-- plural, as words: Black Pearls = {item:7971} Black Pearl
	["Get 4 Black Pearls"] = "Соберите 4 черных жемчужины",

	-- Step 303: Get 8 Thick Leather
	-- {item:4304} Thick Leather
	["Get 8 {item:4304}"] = "Соберите: {item:4304} × 8",
	-- {item:7936} Ornate Mithril Boots
	["For 2 {item:7936}."] = "Для изготовления: {item:7936} × 2.",

	-- Step 304: Get 2 Aquamarine
	-- {item:7909} Aquamarine
	["Get 2 {item:7909}"] = "Соберите: {item:7909} × 2",

	-- Step 305: Get 1 Heart of Fire
	-- {item:7077} Heart of Fire
	["Get 1 {item:7077}"] = "Соберите: {item:7077} × 1",
	-- {item:7935} Ornate Mithril Breastplate
	["For 1 {item:7935}."] = "Для изготовления: {item:7935} × 1.",

	-- Step 306: Get 28 Solid Stone
	-- {item:7912} Solid Stone
	["Get 28 {item:7912}"] = "Соберите: {item:7912} × 28",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 7 Solid Grinding Stones."] = "Для 7 твердых шлифовальных камней.",

	-- Step 308: Craft 7 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 7 Solid Grinding Stones"] = "Изготовьте 7 твердых шлифовальных камней",

	-- Step 310: Craft 4 Ornate Mithril Helms
	-- plural, as words: Ornate Mithril Helms = {item:7937} Ornate Mithril Helm
	["Craft 4 Ornate Mithril Helms"] = "Выкуйте 4 изысканных мифриловых шлема",

	-- Step 311: Craft 2 Ornate Mithril Boots
	-- {item:7936} Ornate Mithril Boots
	["Craft 2 {item:7936}"] = "Выкуйте: {item:7936} × 2",

	-- Step 312: Craft 1 Ornate Mithril Breastplate
	-- {item:7935} Ornate Mithril Breastplate
	["Craft 1 {item:7935}"] = "Выкуйте: {item:7935} × 1",

	-- Step 313: Hand in The Art of the Armorsmith
	-- {quest:5283} The Art of the Armorsmith
	["Hand in {quest:5283}"] = "Сдайте задание «{quest:5283}»",

	-- Step 314: Hand in The Art of the Armorsmith
	-- {quest:5301} The Art of the Armorsmith
	["Hand in {quest:5301}"] = "Сдайте задание «{quest:5301}»",

	-- Step 315: Get 27 Star Ruby
	-- {item:7910} Star Ruby
	["Get 27 {item:7910}"] = "Соберите: {item:7910} × 27",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425}."] = "Для изготовления: {item:12425} × 27.",

	-- Step 318: Mine 560 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 560 {item:10620}"] = "Добудьте: {item:10620} × 560",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425} and the plans."] = "На изготовление {item:12425} × 27 и покупку чертежа.",

	-- Step 321: Smelt 560 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 560 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 560 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 325: Use Plans: Imperial Plate Bracers
	-- {item:12690} Plans: Imperial Plate Bracers
	["Use {item:12690}"] = "Используйте {item:12690}",
	-- {item:12425} Imperial Plate Bracers
	["It teaches {item:12425}."] = "Вы изучите рецепт «{item:12425}».",

	-- Step 327: Craft 27 Imperial Plate Bracers until 270
	-- {item:12425} Imperial Plate Bracers
	["Craft 27 {item:12425} until 270"] = "Выкуйте: {item:12425} × 27, чтобы поднять навык до 270",

	-- Step 328: Choose your weapon mastery
	["Choose your weapon mastery"] = "Выберите специализацию оружейника",
	-- {area:1583} Blackrock Spire
	["Axes, after {area:1583}"] = "Топоры — после прохождения подземелья «{area:1583}»",
	-- {area:2279} Stratholme
	["Hammers, after {area:2279}"] = "Молоты — после прохождения подземелья «{area:2279}»",
	-- {area:2279} Stratholme
	["Swords, after {area:2279}"] = "Мечи — после прохождения подземелья «{area:2279}»",
	["Final once you finish its dungeon quest."] = "Выбор окончателен после задания в подземелье.",

	-- Step 329: Accept Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Accept {quest:5306}"] = "Примите задание «{quest:5306}»",

	-- Step 330: Complete Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Complete {quest:5306}"] = "Выполните задание «{quest:5306}»",
	["A boss in Lower Blackrock Spire; a group of five."] = "Босс в нижней части пика Черной горы. Нужна группа из пяти игроков.",

	-- Step 331: Hand in Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Hand in {quest:5306}"] = "Сдайте задание «{quest:5306}»",

	-- Step 332: Accept Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Accept {quest:5305}"] = "Примите задание «{quest:5305}»",

	-- Step 333: Complete Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Complete {quest:5305}"] = "Выполните задание «{quest:5305}»",
	-- {area:2279} Stratholme
	["A boss in {area:2279}; a group of five."] = "Босс в подземелье «{area:2279}». Нужна группа из пяти игроков.",

	-- Step 334: Hand in Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Hand in {quest:5305}"] = "Сдайте задание «{quest:5305}»",

	-- Step 335: Accept Corruption
	["Accept Corruption"] = "Примите задание «Порча»",

	-- Step 336: Complete Corruption
	["Complete Corruption"] = "Выполните задание «Порча»",

	-- Step 337: Hand in Corruption
	["Hand in Corruption"] = "Сдайте задание «Порча»",

	-- Step 338: Buy Plans: Radiant Boots at the Auction House
	-- {item:12697} Plans: Radiant Boots
	["Buy {item:12697} at the Auction House"] = "Купите на аукционе {item:12697}",
	["The cheapest way to 300 when both plans are listed."] = "Самый дешевый способ поднять навык до 300, если оба чертежа есть на аукционе.",

	-- Step 339: Buy Plans: Radiant Leggings at the Auction House
	-- {item:12713} Plans: Radiant Leggings
	["Buy {item:12713} at the Auction House"] = "Купите на аукционе {item:12713}",

	-- Step 340: Buy Plans: Thorium Leggings at the Auction House
	-- {item:12704} Plans: Thorium Leggings
	["Buy {item:12704} at the Auction House"] = "Купите на аукционе {item:12704}",
	["Next cheapest; the plans are learned at 275."] = "Следующий по дешевизне вариант. Чертеж можно изучить при навыке 275.",

	-- Step 341: Use Plans: Radiant Boots
	-- {item:12697} Plans: Radiant Boots
	["Use {item:12697}"] = "Используйте {item:12697}",
	-- {item:12419} Radiant Boots
	["It teaches {item:12419}."] = "Вы научитесь ковать {item:12419}.",

	-- Step 342: Get 88 Hearts of Fire
	["Get 88 Hearts of Fire"] = "Добудьте 88 сердец огня",
	-- {item:12419} Radiant Boots
	["For 22 {item:12419}."] = "Чтобы выковать {item:12419} 22 раза.",

	-- Step 343: Mine 868 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 868 {item:10620}"] = "Добудьте: {item:10620} × 868",

	-- Step 346: Smelt 308 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 308 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 308 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 348: Craft 22 Radiant Boots until 290
	-- {item:12419} Radiant Boots
	["Craft 22 {item:12419} until 290"] = "Выкуйте {item:12419} 22 раза, чтобы поднять навык до 290",

	-- Step 349: Get 40 Hearts of Fire
	["Get 40 Hearts of Fire"] = "Добудьте 40 сердец огня",
	-- {item:12420} Radiant Leggings
	["For 10 {item:12420}."] = "Чтобы выковать {item:12420} 10 раз.",

	-- Step 350: Mine 200 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 200 {item:10620}"] = "Добудьте: {item:10620} × 200",

	-- Step 353: Smelt 200 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 200 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 200 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 354: Use Plans: Radiant Leggings
	-- {item:12713} Plans: Radiant Leggings
	["Use {item:12713}"] = "Используйте {item:12713}",
	-- {item:12420} Radiant Leggings
	["It teaches {item:12420}."] = "Вы научитесь ковать {item:12420}.",

	-- Step 356: Craft 10 Radiant Leggings until 300
	-- {item:12420} Radiant Leggings
	["Craft 10 {item:12420} until 300"] = "Выкуйте {item:12420} 10 раз, чтобы поднять навык до 300",

	-- Step 364: Get 20 Star Ruby
	-- {item:7910} Star Ruby
	["Get 20 {item:7910}"] = "Добудьте {item:7910} (20 шт.)",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658}."] = "Чтобы выковать {quest:7658} 10 раз.",

	-- Step 365: Mine 500 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 500 {item:10620}"] = "Добудьте: {item:10620} × 500",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658} and the plans."] = "Чтобы получить чертеж и выковать {quest:7658} 10 раз.",

	-- Step 368: Smelt 500 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 500 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 500 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 369: Hand in Imperial Plate Leggings
	-- {quest:7658} Imperial Plate Leggings
	["Hand in {quest:7658}"] = "Сдайте задание «{quest:7658}»",

	-- Step 370: Use Plans: Imperial Plate Leggings
	-- {item:12715} Plans: Imperial Plate Leggings
	["Use {item:12715}"] = "Используйте {item:12715}",
	-- {quest:7658} Imperial Plate Leggings
	["It teaches {quest:7658}."] = "Вы научитесь ковать {quest:7658}.",

	-- Step 372: Craft 10 Imperial Plate Leggings until 300
	-- {item:12429} Imperial Plate Leggings
	["Craft 10 {item:12429} until 300"] = "Выкуйте {item:12429} 10 раз, чтобы поднять навык до 300",

	-- Step 373: Get 11 Star Ruby
	-- {item:7910} Star Ruby
	["Get 11 {item:7910}"] = "Добудьте {item:7910} (11 шт.)",
	-- {item:12425} Imperial Plate Bracers
	["For 11 {item:12425}."] = "Чтобы выковать {item:12425} 11 раз.",

	-- Step 374: Mine 780 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 780 {item:10620}"] = "Добудьте: {item:10620} × 780",

	-- Step 377: Smelt 220 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 220 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 220 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 378: Use Plans: Imperial Plate Bracers
	["Taught at 245, earlier in the guide."] = "Этот чертеж вы изучили раньше по гайду, при навыке 245.",

	-- Step 380: Craft 11 Imperial Plate Bracers until 275
	-- {item:12425} Imperial Plate Bracers
	["Craft 11 {item:12425} until 275"] = "Выкуйте {item:12425} 11 раз, чтобы поднять навык до 275",

	-- Step 381: Get 108 Red Power Crystals
	-- plural, as words: Red Power Crystals = {item:11186} Red Power Crystal
	["Get 108 Red Power Crystals"] = "Добудьте 108 красных кристаллов силы",
	-- {item:12414} Thorium Leggings
	["For 27 {item:12414}."] = "Чтобы выковать {item:12414} 27 раз.",

	-- Step 382: Mine 702 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 702 {item:10620}"] = "Добудьте: {item:10620} × 702",

	-- Step 385: Smelt 702 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 702 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 702 ториевых слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 386: Use Plans: Thorium Leggings
	-- {item:12704} Plans: Thorium Leggings
	["Use {item:12704}"] = "Используйте {item:12704}",
	-- {item:12414} Thorium Leggings
	["It teaches {item:12414}."] = "Вы научитесь ковать {item:12414}.",

	-- Step 388: Craft 27 Thorium Leggings until 300
	-- {item:12414} Thorium Leggings
	["Craft 27 {item:12414} until 300"] = "Выкуйте {item:12414} 27 раз, чтобы поднять навык до 300",

	-- Step 389: Get 20 Aquamarine
	-- {item:7909} Aquamarine
	["Get 20 {item:7909}"] = "Запаситесь материалом: {item:7909} — 20 шт.",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654}."] = "На 20 пар: {quest:7654}.",

	-- Step 391: Mine 1280 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 1280 {item:10620}"] = "Добудьте: {item:10620} × 1280",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654} and the plans."] = "На 20 пар и чертеж: {quest:7654}.",

	-- Step 394: Smelt 720 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 720 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 720 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 395: Hand in Imperial Plate Boots
	-- {quest:7654} Imperial Plate Boots
	["Hand in {quest:7654}"] = "Сдайте задание «{quest:7654}»",

	-- Step 396: Use Plans: Imperial Plate Boots
	-- {item:12700} Plans: Imperial Plate Boots
	["Use {item:12700}"] = "Используйте {item:12700}",
	-- {quest:7654} Imperial Plate Boots
	["It teaches {quest:7654}."] = "Вы научитесь ковать: {quest:7654}.",

	-- Step 398: Craft 20 Imperial Plate Boots until 290
	-- {item:12426} Imperial Plate Boots
	["Craft 20 {item:12426} until 290"] = "Выкуйте {item:12426} — 20 пар, чтобы поднять навык до 290",
}
