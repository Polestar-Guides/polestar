-- Russian (ruRU): the guide forever/professions/lockpicking (forever/professions/lockpicking.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Reach level 16
	["Reach level 16"] = "Достигните 16-го уровня",
	-- {spell:1804} Pick Lock
	["{spell:1804} needs level 16."] = "Для способности «{spell:1804}» нужен 16-й уровень.",

	-- Step 2: Learn Pick Lock
	-- {spell:1804} Pick Lock
	["Learn {spell:1804}"] = "Изучите способность «{spell:1804}»",
	-- {skill:633} Lockpicking
	["Any Rogue trainer teaches it; it starts {skill:633}."] = "Ей обучает любой учитель разбойников. Вместе с ней вы получите навык «{skill:633}».",

	-- Step 3: Buy Thieves' Tools
	-- {item:5060} Thieves' Tools
	["Buy {item:5060}"] = "Купите отмычки: {item:5060}",
	-- {spell:1804} Pick Lock
	["A tool: {spell:1804} needs it in your bags."] = "Чтобы использовать способность «{spell:1804}», держите инструмент в сумке.",

	-- Step 4: Pick the Buccaneer's Strongboxes until 80 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 80 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте пиратские сундучки до навыка 80 · Пиратский корабль у порта {area:392} · {spell:1804}: книга заклинаний (по умолчанию P)",
	["Back in seconds; the hold's Jewel spawns a deadly mob."] = "Сундучки появляются снова через несколько секунд. Осторожно: самоцвет в трюме вызывает смертельно опасного противника.",
	-- {area:392} Ratchet
	["the pirate ship near {area:392}"] = "Пиратский корабль у порта {area:392}",

	-- Step 5: Pick the Practice Lockboxes until 80 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 80 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте учебные сундучки до навыка 80 · Красногорье, к северу от озера ({area:68}) · {spell:1804}: книга заклинаний (по умолчанию P)",
	["They come back within seconds."] = "Сундучки появляются снова через несколько секунд.",
	-- {area:68} Lake Everstill
	["north of {area:68}, Redridge"] = "Красногорье, к северу от озера ({area:68})",

	-- Step 6: Reach level 17
	["Reach level 17"] = "Достигните 17-го уровня",
	["Needs level 17 to pass 80; 100 at level 20."] = "Чтобы поднять навык выше 80, нужен 17-й уровень. На 20-м уровне можно достичь 100.",

	-- Step 7: Pick the Buccaneer's Strongboxes until 100 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 100 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте пиратские сундучки до навыка 100 · Пиратский корабль у порта {area:392} · {spell:1804}: книга заклинаний (по умолчанию P)",

	-- Step 8: Pick the Practice Lockboxes until 100 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 100 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте учебные сундучки до навыка 100 · Красногорье, к северу от озера ({area:68}) · {spell:1804}: книга заклинаний (по умолчанию P)",

	-- Step 9: Reach level 21
	["Reach level 21"] = "Достигните 21-го уровня",
	["Needs level 21 to pass 100; 150 at level 30."] = "Чтобы поднять навык выше 100, нужен 21-й уровень. На 30-м уровне можно достичь 150.",

	-- Step 10: Pick the Waterlogged Footlockers until 150 · Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте промокшие сундучки до навыка 150 · {area:68}, Красногорье · {spell:1804}: книга заклинаний (по умолчанию P)",
	["Underwater in the lake; deeper ones work from 110."] = "Ищите сундучки под водой в озере. Те, что глубже, можно вскрывать с навыка 110.",
	-- {area:68} Lake Everstill
	["{area:68}, Redridge"] = "{area:68}, Красногорье",

	-- Step 11: Pick the Waterlogged Footlockers until 150 · Zoram Strand shore, Ashenvale · Pick Lock: Spellbook (P by default)
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:414} shore, {zone:1440} · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте промокшие сундучки до навыка 150 · {area:414}, на берегу ({zone:1440}) · {spell:1804}: книга заклинаний (по умолчанию P)",
	["From 110 the ones in the water work too."] = "С навыка 110 можно вскрывать и сундучки в воде.",
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale
	["{area:414} shore, {zone:1440}"] = "{area:414}, на берегу ({zone:1440})",

	-- Step 12: Reach level 31
	["Reach level 31"] = "Достигните 31-го уровня",
	["Needs level 31 to pass 150; 225 at level 45."] = "Чтобы поднять навык выше 150, нужен 31-й уровень. На 45-м уровне можно достичь 225.",

	-- Step 13: Pick the Battered Footlockers until 225 · Angor Fortress, Badlands · Pick Lock: Spellbook (P by default)
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {spell:1804} Pick Lock
	-- plural, as words: Battered Footlockers = {object:179486} Battered Footlocker
	["Pick the Battered Footlockers until 225 · {area:338}, {zone:1418} · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте потрёпанные сундучки до навыка 225 · {area:338}, {zone:1418} · {spell:1804}: книга заклинаний (по умолчанию P)",
	["From 175 Dented ones count too, a point each to 215."] = "С навыка 175 вскрывайте и помятые сундучки. До 215 каждый даёт одно очко навыка.",

	-- Step 14: Reach level 46
	["Reach level 46"] = "Достигните 46-го уровня",
	["Needs level 46 to pass 225; 300 at level 60."] = "Чтобы поднять навык выше 225, нужен 46-й уровень. На 60-м уровне можно достичь 300.",

	-- Step 15: Pick the Dented Footlockers until 300 · The Slag Pit, Searing Gorge or Lost Rigger Cove, Tanaris · Pick Lock: Spellbook (P by default)
	-- {area:1443} The Slag Pit · {zone:1427} Searing Gorge · {area:1336} Lost Rigger Cove · {zone:1446} Tanaris · {spell:1804} Pick Lock
	-- plural, as words: Dented Footlockers = {object:179492} Dented Footlocker
	["Pick the Dented Footlockers until 300 · {area:1443}, {zone:1427} or {area:1336}, {zone:1446} · {spell:1804}: Spellbook (P by default)"] = "Вскрывайте помятые сундучки до навыка 300 · {area:1443} ({zone:1427}) или {area:1336} ({zone:1446}) · {spell:1804}: книга заклинаний (по умолчанию P)",
	["Points to 300; past 290 they come less often."] = "Сундучки дают очки навыка до 300, но после 290 — реже.",
}
