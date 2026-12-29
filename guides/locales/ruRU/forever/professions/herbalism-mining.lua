-- Russian (ruRU): the guide forever/professions/herbalism-mining (forever/professions/herbalism-mining.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "Изучите: {skill:182}",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "Требований к уровню нет. Профессию также можно изучить по книге в зоне «{zone:2521}».",

	-- Step 2: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "Изучите: {skill:186}",

	-- Step 3: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Купите инструмент «{item:2901}».",
	["A tool: it stays in your bags, and every vein needs it."] = "Держите кирку в сумке: без неё не добыть руду ни из одной жилы.",

	-- Step 4: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "Включите «{spell:2580}» на вкладке «Профессии» (по умолчанию — K).",
	["One kind at a time; the map marks both."] = "Одновременно можно отслеживать только один вид ресурсов, но на карте отмечены оба.",

	-- Step 5: Gather Peacebloom and Silverleaf and mine Copper until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} and mine Copper until 15"] = "Собирайте {item:2447} и {item:765} и добывайте медь, пока оба навыка не достигнут 15.",
	["Starting-area herbs and veins come back fast."] = "В стартовой зоне травы и жилы быстро появляются снова.",

	-- Step 6: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 50"] = "Собирайте {item:2447}, {item:765} и {item:2449} и добывайте медь, пока оба навыка не достигнут 50.",
	-- {item:2449} Earthroot
	["{item:2449} opens at 15, more points a sweep."] = "{item:2449} можно собирать с навыка 15. Так за круг вы получите больше очков навыка.",

	-- Step 7: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Изучите ранг «Подмастерье» в профессии «{skill:182}»",
	["Needs skill 50; starting-area trainers stop at 75."] = "Нужен навык 50. Учителя в стартовых зонах обучают только до 75.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Освойте профессию «{skill:186}» на уровне подмастерья.",
	-- {skill:182} Herbalism
	["Needs skill 50, as {skill:182} did."] = "Нужен навык 50, как и для профессии «{skill:182}».",

	-- Step 9: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 70"] = "Собирайте {item:2447}, {item:765} и {item:2449} и добывайте медь, пока оба навыка не достигнут 70.",
	["The next zones hold more herbs and veins."] = "В следующих зонах больше трав и рудных жил.",

	-- Step 10: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 85
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 85"] = "Собирайте {item:2447}, {item:765} и {item:2450} и добывайте медь и олово, пока оба навыка не достигнут 85.",
	-- {item:2450} Briarthorn
	["The next zones hold {item:2450} and Tin."] = "В следующих зонах встречаются {item:2450} и оловянные жилы.",

	-- Step 11: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 100"] = "Собирайте {item:2447}, {item:765} и {item:2450} и добывайте медь и олово, пока оба навыка не достигнут 100.",
	["Herbs outnumber veins: the veins set the pace."] = "Рудные жилы встречаются реже трав, поэтому именно от них зависит темп прокачки.",

	-- Step 12: Gather Briarthorn and Bruiseweed and mine Tin until 125
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed
	["Gather {item:2450} and {item:2453} and mine Tin until 125"] = "Собирайте {item:2450} и {item:2453} и добывайте олово, пока оба навыка не достигнут 125.",

	-- Step 13: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Изучите ранг «Умелец» в профессии «{skill:182}»",
	["Needs skill 125; no points past 150 without it."] = "Нужен навык 125. Без обучения вы не поднимете навык выше 150.",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Освойте профессию «{skill:186}» на уровне умельца.",
	-- {skill:182} Herbalism
	["Needs skill 125, as {skill:182} did."] = "Нужен навык 125, как и для профессии «{skill:182}».",

	-- Step 15: Gather Wild Steelbloom and Kingsblood and mine Iron until 150
	-- {item:3356} Kingsblood
	["Gather Wild Steelbloom and {item:3356} and mine Iron until 150"] = "Собирайте дикий сталецвет и {item:3356} и добывайте железо, пока оба навыка не достигнут 150.",
	-- {item:3356} Kingsblood
	["{item:3356} and Iron open at 125."] = "{item:3356} и железо доступны с навыка 125.",

	-- Step 16: Gather Wild Steelbloom, Kingsblood and Liferoot and mine Iron until 175
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {object:1623}, {item:3356} and {item:3357} and mine Iron until 175"] = "Собирайте {object:1623}, {item:3356} и {item:3357} и добывайте железо, пока оба навыка не достигнут 175.",
	["The areas get busier as both skills rise."] = "Чем выше оба навыка, тем оживлённее места сбора.",

	-- Step 17: Gather Liferoot, Fadeleaf and Goldthorn and mine Mithril until 185
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3818} and {item:3821} and mine Mithril until 185"] = "Собирайте {item:3357}, {item:3818} и {item:3821} и добывайте мифрил, пока оба навыка не достигнут 185.",
	["Mithril opens at 175."] = "Мифрил можно добывать с навыка 175.",

	-- Step 18: Gather Liferoot, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 200
	-- {item:3357} Liferoot · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 200"] = "Собирайте {item:3357}, {item:3821} и кадгаров ус и добывайте железо и мифрил, пока оба навыка не достигнут 200.",

	-- Step 19: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Освойте профессию «{skill:182}» на уровне мастера.",
	["Needs skill 200; no points past 225 without it."] = "Требуется навык 200. Без этого обучения навык не поднимется выше 225.",

	-- Step 20: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Освойте ранг «Искусник» в профессии «{skill:186}»",
	-- {skill:182} Herbalism
	["Needs skill 200, as {skill:182} did."] = "Требуется навык 200, как и для профессии «{skill:182}».",

	-- Step 21: Gather Fadeleaf, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 210
	-- {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3818}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 210"] = "До 210 добывайте железо и мифрил и собирайте травы: {item:3818}, {item:3821} и Кадгаров ус",
	["Higher zones: their creatures ask your level."] = "В этих зонах существа сильнее. Учитывайте уровень персонажа.",

	-- Step 22: Gather Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 230
	-- {item:3821} Goldthorn
	["Gather {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 230"] = "До 230 добывайте железо и мифрил и собирайте травы: {item:3821} и Кадгаров ус",

	-- Step 23: Gather Sungrass and mine Mithril and Truesilver until 245
	-- {item:8838} Sungrass
	["Gather {item:8838} and mine Mithril and Truesilver until 245"] = "До 245 собирайте {item:8838} и добывайте мифрил и истинное серебро",
	-- {item:8838} Sungrass
	["{item:8838} opens at 230."] = "{item:8838} можно собирать с навыка 230.",

	-- Step 24: Gather Purple Lotus and Sungrass and mine Mithril and Small Thorium until 260
	-- {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:8831} and {item:8838} and mine Mithril and Small Thorium until 260"] = "До 260 собирайте {item:8831} и {item:8838}, разрабатывайте мифриловые залежи и малые ториевые жилы",
	["Small Thorium opens at 245."] = "Малые ториевые жилы можно разрабатывать с навыка 245.",

	-- Step 25: Gather Sungrass and Golden Sansam and mine Mithril and Small Thorium until 275
	-- {item:8838} Sungrass · {item:13464} Golden Sansam
	["Gather {item:8838} and {item:13464} and mine Mithril and Small Thorium until 275"] = "До 275 собирайте {item:8838} и {item:13464}, разрабатывайте мифриловые залежи и малые ториевые жилы",

	-- Step 26: Gather Gromsblood, Golden Sansam and Dreamfoil and mine Small Thorium and Rich Thorium until 285
	-- {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil
	["Gather {item:8846}, {item:13464} and {item:13463} and mine Small Thorium and Rich Thorium until 285"] = "До 285 разрабатывайте малые и богатые ториевые жилы и собирайте травы: {item:8846}, {item:13464} и {item:13463}",
	["Rich Thorium opens at 275."] = "Богатые ториевые жилы можно разрабатывать с навыка 275.",

	-- Step 27: Gather Dreamfoil, Mountain Silversage and Plaguebloom and mine Small Thorium and Rich Thorium until 300
	-- {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:13463}, {item:13465} and {item:13466} and mine Small Thorium and Rich Thorium until 300"] = "До 300 разрабатывайте малые и богатые ториевые жилы и собирайте травы: {item:13463}, {item:13465} и {item:13466}",
}
