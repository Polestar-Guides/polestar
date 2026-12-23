-- Russian (ruRU): the guide forever/professions/mining-engineering (forever/professions/mining-engineering.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Engineering
	-- {skill:202} Engineering
	["Learn {skill:202}"] = "Изучите: {skill:202}",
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

	-- Step 6: Mine 56 Rough Stone
	-- {item:2835} Rough Stone
	["Mine 56 {item:2835}"] = "Добудьте: {item:2835} × 56",
	-- {spell:3918} Rough Blasting Powder
	["For 56 {spell:3918}."] = "Для изготовления: {spell:3918} × 56.",

	-- Step 7: Craft 56 Rough Blasting Powder · keep them for the bombs at 56
	-- {spell:3918} Rough Blasting Powder
	["Craft 56 {spell:3918} · keep them for the bombs at 56"] = "Изготовьте: {spell:3918} × 56 · Оставьте для бомб на навыке 56",
	-- {skill:202} Engineering
	["They take {skill:202} to about 35."] = "Так вы поднимете навык «{skill:202}» примерно до 35.",

	-- Step 8: Mine 34 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 34 {item:2770}"] = "Добудьте: {item:2770} × 34",
	-- {item:6219} Arclight Spanner
	["For 28 Handfuls of Copper Bolts and 1 {item:6219}."] = "Из них вы изготовите 28 горстей медных винтов и один инструмент — {item:6219}.",

	-- Step 9: Go to a forge
	["Go to a forge"] = "Подойдите к горну",
	["Smelting needs a forge."] = "Для выплавки нужен горн.",
	["Forge"] = "Горн",

	-- Step 10: Smelt 34 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 34 Copper Bars · Professions tab (K by default)"] = "Выплавьте 34 медных слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 11: Learn Handful of Copper Bolts
	-- {spell:3922} Handful of Copper Bolts
	["Learn {spell:3922}"] = "Изучите рецепт «{spell:3922}»",

	-- Step 12: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Освойте профессию «{skill:186}» на уровне подмастерья.",

	-- Step 13: Go to an anvil
	["Go to an anvil"] = "Подойдите к наковальне",
	["Anvil"] = "Наковальня",

	-- Step 14: Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56
	["Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56"] = "Изготовьте 28 горстей медных винтов · Оставьте их для бомб на навыке 56",
	-- {skill:202} Engineering
	["They take {skill:202} to about 55."] = "Так вы поднимете навык «{skill:202}» примерно до 55.",

	-- Step 15: Learn Arclight Spanner
	-- {spell:7430} Arclight Spanner
	["Learn {spell:7430}"] = "Изучите рецепт «{spell:7430}»",

	-- Step 17: Craft 1 Arclight Spanner
	-- {item:6219} Arclight Spanner
	["Craft 1 {item:6219}"] = "Изготовьте: {item:6219} × 1",
	["A tool: it stays in your bags; many recipes need it."] = "Держите этот инструмент в сумке: он нужен для многих рецептов.",

	-- Step 18: Buy 25 Weak Flux
	-- {item:2880} Weak Flux
	["Buy 25 {item:2880}"] = "Купите: {item:2880} × 25",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 25 Bronze Tubes."] = "Для 25 бронзовых трубок.",

	-- Step 19: Get 28 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 28 {item:2589}"] = "Запаситесь: {item:2589} × 28",
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["For 28 Rough Copper Bombs."] = "Для 28 грубых медных бомб.",

	-- Step 20: Mine 28 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 28 {item:2770}"] = "Добудьте: {item:2770} × 28",

	-- Step 22: Smelt 28 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 28 Copper Bars · Professions tab (K by default)"] = "Выплавьте 28 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 23: Train Journeyman Engineering
	-- {skill:202} Engineering
	["Train Journeyman {skill:202}"] = "Освойте ранг «Подмастерье» в профессии «{skill:202}»",

	-- Step 24: Learn Rough Copper Bomb
	-- {spell:3923} Rough Copper Bomb
	["Learn {spell:3923}"] = "Изучите рецепт «{spell:3923}»",

	-- Step 25: Get 56 Rough Stone
	-- {item:2835} Rough Stone
	["Get 56 {item:2835}"] = "Запаситесь: {item:2835} × 56",
	-- {spell:3918} Rough Blasting Powder
	["For 56 {spell:3918}, if yours are gone."] = "Если запасы закончились, этого хватит на {spell:3918} × 56.",

	-- Step 26: Craft 56 Rough Blasting Powder
	-- {spell:3918} Rough Blasting Powder
	["Craft 56 {spell:3918}"] = "Изготовьте: {spell:3918} × 56",
	["Only if the ones made earlier are gone."] = "Только если у вас не осталось ничего из сделанного ранее.",

	-- Step 27: Get 28 Copper Bars
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Get 28 Copper Bars"] = "Добудьте 28 медных слитков",
	["For 28 Handfuls of Copper Bolts, if yours are gone."] = "Для 28 горстей медных винтов, если прежние закончились.",

	-- Step 28: Learn Handful of Copper Bolts
	["Taught at 35, earlier in the guide."] = "Рецепт доступен при навыке 35 и уже встречался в гайде.",

	-- Step 30: Craft 28 Handfuls of Copper Bolts
	["Craft 28 Handfuls of Copper Bolts"] = "Изготовьте 28 горстей медных винтов",

	-- Step 32: Craft 28 Rough Copper Bombs until 75
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["Craft 28 Rough Copper Bombs until 75"] = "Изготовьте 28 грубых медных бомб, чтобы поднять навык до 75",

	-- Step 33: Mine Chunk of Amber and Copper until Mining 65
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 65"] = "Добывайте куски янтаря и медь, пока навык «{skill:186}» не достигнет 65",
	-- {skill:186} Mining
	["The next crafts need {skill:186} 65."] = "Для следующих рецептов нужен навык «{skill:186}» 65.",

	-- Step 34: Mine Copper and Tin until Mining 125
	-- {skill:186} Mining
	["Mine Copper and Tin until {skill:186} 125"] = "Добывайте медь и олово, пока навык «{skill:186}» не достигнет 125",

	-- Step 35: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "Изучите рецепт «{spell:2659}»",

	-- Step 36: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "Изучите рецепт «{spell:3304}»",

	-- Step 37: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Освойте профессию «{skill:186}» на уровне умельца.",

	-- Step 38: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "Изучите рецепт «{spell:3307}»",

	-- Step 39: Mine 51 Coarse Stone
	-- {item:2836} Coarse Stone
	["Mine 51 {item:2836}"] = "Добудьте: {item:2836} × 51",
	-- {spell:3929} Coarse Blasting Powder
	["For 51 {spell:3929}."] = "Из этого получится {spell:3929} × 51.",

	-- Step 40: Learn Coarse Blasting Powder
	-- {spell:3929} Coarse Blasting Powder
	["Learn {spell:3929}"] = "Изучите рецепт «{spell:3929}»",

	-- Step 41: Learn Coarse Dynamite
	-- {spell:3931} Coarse Dynamite
	["Learn {spell:3931}"] = "Изучите рецепт «{spell:3931}»",
	["For 90-100: taught now, saving a trip."] = "Рецепт пригодится для навыка 90–100. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 42: Craft 51 Coarse Blasting Powder · keep them for the dynamite at 90
	-- {spell:3929} Coarse Blasting Powder
	["Craft 51 {spell:3929} · keep them for the dynamite at 90"] = "Изготовьте: {spell:3929} × 51. Приберегите для динамита на навыке 90",
	-- {skill:202} Engineering
	["They take {skill:202} to about 90."] = "Так вы поднимете навык «{skill:202}» примерно до 90.",

	-- Step 43: Get 17 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 17 {item:2589}"] = "Добудьте: {item:2589} × 17",
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["For 17 Coarse Dynamites."] = "Для 17 шашек низкосортного динамита.",

	-- Step 44: Get 51 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 51 {item:2836}"] = "Добудьте: {item:2836} × 51",
	-- {spell:3929} Coarse Blasting Powder
	["For 51 {spell:3929}, if yours are gone."] = "Если запасы закончились, этого хватит на {spell:3929} × 51.",

	-- Step 45: Learn Coarse Blasting Powder
	["Taught at 75, earlier in the guide."] = "Этот рецепт изучается при навыке 75, на одном из предыдущих шагов гайда.",

	-- Step 46: Craft 51 Coarse Blasting Powder
	-- {spell:3929} Coarse Blasting Powder
	["Craft 51 {spell:3929}"] = "Изготовьте: {spell:3929} × 51",

	-- Step 48: Craft 17 Coarse Dynamites until 100
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["Craft 17 Coarse Dynamites until 100"] = "Изготовьте 17 шашек низкосортного динамита, чтобы поднять навык до 100",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Green from 97; the Silver Contacts next carry on."] = "С 97 рецепт зелёный. Дальше поднимайте навык на серебряных контактах.",

	-- Step 49: Get 5 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 5 Silver Bars"] = "Добудьте 5 серебряных слитков",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 5 Silver Contacts."] = "Для 5 серебряных контактов.",

	-- Step 50: Learn Silver Contact
	-- {spell:3973} Silver Contact
	["Learn {spell:3973}"] = "Изучите рецепт «{spell:3973}»",

	-- Step 51: Craft 5 Silver Contacts until 105
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 5 Silver Contacts until 105"] = "Изготовьте 5 серебряных контактов, чтобы поднять навык до 105",

	-- Step 53: Mine 25 Copper Ore and 25 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 25 {item:2770} and 25 {item:2771}"] = "Добудьте: {item:2770} × 25 и {item:2771} × 25",

	-- Step 54: Learn Smelt Tin
	-- {skill:186} Mining
	["Taught at {skill:186} 65, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 65 — этот шаг уже был ранее в гайде.",

	-- Step 57: Smelt 25 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 25 Copper Bars · Professions tab (K by default)"] = "Выплавьте 25 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 58: Smelt 25 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 25 Tin Bars · Professions tab (K by default)"] = "Выплавьте 25 оловянных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 59: Smelt 25 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 25 Bronze Bars · Professions tab (K by default)"] = "Выплавьте 25 бронзовых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 60: Learn Bronze Tube
	-- {spell:3938} Bronze Tube
	["Learn {spell:3938}"] = "Изучите рецепт «{spell:3938}»",

	-- Step 62: Craft 25 Bronze Tubes · keep 10 for the scopes at 125
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["Craft 25 Bronze Tubes · keep 10 for the scopes at 125"] = "Изготовьте 25 бронзовых труб. Оставьте 10 для прицелов на навыке 125",
	-- {skill:202} Engineering
	["They take {skill:202} to about 125."] = "Так вы поднимете навык «{skill:202}» примерно до 125.",

	-- Step 63: Get 10 Moss Agate
	-- {item:1206} Moss Agate
	["Get 10 {item:1206}"] = "Добудьте: {item:1206} × 10",
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["For 10 Standard Scopes."] = "Для 10 обычных прицелов.",

	-- Step 64: Get 20 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 20 Bronze Bars"] = "Добудьте 20 бронзовых слитков",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 10 Bronze Tubes, if yours are gone."] = "Для 10 бронзовых труб, если прежние закончились.",

	-- Step 65: Buy 10 Weak Flux
	-- {item:2880} Weak Flux
	["Buy 10 {item:2880}"] = "Купите: {item:2880} × 10",

	-- Step 66: Learn Bronze Tube
	["Taught at 105, earlier in the guide."] = "Рецепт доступен при навыке 105 и уже встречался в гайде.",

	-- Step 68: Craft 10 Bronze Tubes
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["Craft 10 Bronze Tubes"] = "Изготовьте 10 бронзовых труб",

	-- Step 69: Learn Standard Scope
	-- {spell:3978} Standard Scope
	["Learn {spell:3978}"] = "Изучите рецепт «{spell:3978}»",

	-- Step 70: Learn Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Learn {spell:3945}"] = "Изучите рецепт «{spell:3945}»",
	["For parts later: taught now, saving a trip."] = "Рецепт понадобится позже для деталей. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 71: Learn Whirring Bronze Gizmo
	-- {spell:3942} Whirring Bronze Gizmo
	["Learn {spell:3942}"] = "Изучите рецепт «{spell:3942}»",
	["For 135-150: taught now, saving a trip."] = "Рецепт пригодится для навыка 135–150. Изучите его сейчас, чтобы не возвращаться к учителю.",

	-- Step 72: Craft 10 Standard Scopes until 135
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["Craft 10 Standard Scopes until 135"] = "Изготовьте 10 обычных прицелов, чтобы поднять навык до 135",

	-- Step 73: Mine Tin, Silver and Iron until Mining 155
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 155"] = "Добывайте олово, серебро и железо, пока навык «{skill:186}» не достигнет 155",

	-- Step 74: Mine 40 Heavy Stone
	-- {item:2838} Heavy Stone
	["Mine 40 {item:2838}"] = "Добудьте: {item:2838} × 40",
	-- {spell:3945} Heavy Blasting Powder
	["For 40 {spell:3945}."] = "Из этого получится {spell:3945} × 40.",

	-- Step 75: Get 15 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 15 {item:2592}"] = "Добудьте: {item:2592} × 15",
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos."] = "Для 15 трещащих бронзовых механизмов.",

	-- Step 76: Mine 15 Copper Ore and 15 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 15 {item:2770} and 15 {item:2771}"] = "Добудьте: {item:2770} × 15 и {item:2771} × 15",

	-- Step 80: Smelt 15 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 15 Copper Bars · Professions tab (K by default)"] = "Выплавьте 15 медных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 81: Smelt 15 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 15 Tin Bars · Professions tab (K by default)"] = "Выплавьте 15 оловянных слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 82: Smelt 15 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 15 Bronze Bars · Professions tab (K by default)"] = "Выплавьте 15 бронзовых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 83: Learn Heavy Blasting Powder
	["Taught at 125, earlier in the guide."] = "Рецепт доступен при навыке 125 и уже встречался в гайде.",

	-- Step 84: Learn Smelt Gold
	-- {spell:3308} Smelt Gold
	["Learn {spell:3308}"] = "Изучите рецепт «{spell:3308}»",

	-- Step 85: Craft 40 Heavy Blasting Powder · keep them for the sheep and grenades
	-- {spell:3945} Heavy Blasting Powder
	["Craft 40 {spell:3945} · keep them for the sheep and grenades"] = "Изготовьте: {spell:3945} × 40. Приберегите для овец и гранат",
	["These give points too."] = "Этот рецепт тоже даёт очки навыка.",

	-- Step 88: Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160"] = "Изготовьте 15 трещащих бронзовых механизмов. Приберегите их для овец на навыке 160",
	-- {skill:202} Engineering
	["They take {skill:202} to about 150."] = "Так вы поднимете навык «{skill:202}» примерно до 150.",

	-- Step 89: Get 15 Medium Leather
	-- {item:2319} Medium Leather
	["Get 15 {item:2319}"] = "Запаситесь материалом: {item:2319} × 15",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks."] = "Для 15 бронзовых каркасов.",

	-- Step 98: Train Expert Engineering
	-- {skill:202} Engineering
	["Train Expert {skill:202}"] = "Освойте ступень «Умелец» в профессии «{skill:202}»",

	-- Step 99: Learn Bronze Framework
	-- {spell:3953} Bronze Framework
	["Learn {spell:3953}"] = "Изучите рецепт «{spell:3953}»",

	-- Step 100: Learn Explosive Sheep
	-- {spell:3955} Explosive Sheep
	["Learn {spell:3955}"] = "Изучите рецепт «{spell:3955}»",
	["For 160-175: taught now, saving a trip."] = "Пригодится для навыка 160–175. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 101: Craft 15 Bronze Frameworks · keep them for the sheep next
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 15 Bronze Frameworks · keep them for the sheep next"] = "Сделайте 15 бронзовых каркасов и сохраните их для овец на следующем этапе",
	-- {skill:202} Engineering
	["They take {skill:202} to about 160."] = "Так вы поднимете навык «{skill:202}» примерно до 160.",

	-- Step 102: Get 30 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 30 {item:2592}"] = "Запаситесь материалом: {item:2592} × 30",
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["For 15 Explosive Sheeps."] = "Для 15 взрывоопасных овец.",

	-- Step 103: Get 30 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 30 Bronze Bars"] = "Добудьте 30 бронзовых слитков",
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos, if yours are gone."] = "Для 15 трещащих бронзовых механизмов, если у вас их не осталось.",

	-- Step 107: Craft 15 Whirring Bronze Gizmos
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 15 Whirring Bronze Gizmos"] = "Сделайте 15 трещащих бронзовых механизмов",

	-- Step 108: Get 30 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 30 {item:2838}"] = "Запаситесь материалом: {item:2838} × 30",
	-- {spell:3945} Heavy Blasting Powder
	["For 30 {spell:3945}, if yours are gone."] = "Если запасы кончились, этого хватит на 30 порций по рецепту «{spell:3945}».",

	-- Step 110: Craft 30 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 30 {spell:3945}"] = "Изготовьте по рецепту «{spell:3945}» 30 порций",

	-- Step 111: Get 30 Bronze Bars
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks, if yours are gone."] = "Для 15 бронзовых каркасов, если у вас их не осталось.",

	-- Step 114: Learn Bronze Framework
	["Taught at 150, earlier in the guide."] = "Этот рецепт изучают на 150 навыка, на одном из предыдущих шагов гайда.",

	-- Step 115: Craft 15 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 15 Bronze Frameworks"] = "Сделайте 15 бронзовых каркасов",

	-- Step 118: Craft 15 Explosive Sheeps until 175
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 15 Explosive Sheeps until 175"] = "Сделайте 15 взрывоопасных овец, чтобы поднять навык до 175",
	-- {quest:3526} Goblin Engineering
	["{quest:3526} at 200 asks for 5 of these."] = "На 200 навыка понадобятся 5 таких овец для задания «{quest:3526}».",

	-- Step 119: Mine Tin, Silver and Iron until Mining 175
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 175"] = "Добывайте олово, серебро и железо, пока навык «{skill:186}» не достигнет 175",
	-- {skill:186} Mining
	["The next crafts need {skill:186} 175."] = "Для следующих рецептов нужен навык «{skill:186}» 175.",

	-- Step 120: Mine Iron, Gold and Mithril until Mining 200
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 200"] = "Добывайте железо, золото и мифрил, пока не поднимете навык «{skill:186}» до 200",

	-- Step 121: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Освойте ранг «Искусник» в профессии «{skill:186}»",

	-- Step 122: Mine Iron, Gold and Mithril until Mining 230
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 230"] = "Добывайте железо, золото и мифрил, пока не поднимете навык «{skill:186}» до 230",

	-- Step 123: Mine 122 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 122 {item:7912}"] = "Добудьте: {item:7912} × 122",
	-- {item:10505} Solid Blasting Powder
	["For 61 {item:10505}."] = "Этого хватит на 61 порцию: {item:10505}.",

	-- Step 124: Learn Solid Blasting Powder
	-- {spell:12585} Solid Blasting Powder
	["Learn {spell:12585}"] = "Изучите рецепт «{spell:12585}»",

	-- Step 125: Learn Gyromatic Micro-Adjustor
	-- {spell:12590} Gyromatic Micro-Adjustor
	["Learn {spell:12590}"] = "Изучите рецепт «{spell:12590}»",
	["For 193-194: taught now, saving a trip."] = "Пригодится для навыка 193–194. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 126: Learn Iron Grenade
	-- {spell:3962} Iron Grenade
	["Learn {spell:3962}"] = "Изучите рецепт «{spell:3962}»",
	["For 194-195: taught now, saving a trip."] = "Пригодится для навыка 194–195. Изучите сейчас, чтобы не возвращаться к учителю.",

	-- Step 127: Craft 61 Solid Blasting Powder · keep them for the triggers and bombs
	-- {item:10505} Solid Blasting Powder
	["Craft 61 {item:10505} · keep them for the triggers and bombs"] = "Изготовьте: {item:10505} × 61. Сохраните для взрывателей и бомб",
	-- {skill:202} Engineering
	["They take {skill:202} to about 193."] = "Так вы поднимете навык «{skill:202}» примерно до 193.",

	-- Step 128: Buy 4 Coal
	["Buy 4 Coal"] = "Купите 4 куска угля",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "Для выплавки требуется 1 ед. угля на слиток: {item:3859}.",

	-- Step 129: Learn Smelt Steel
	-- {spell:3569} Smelt Steel
	["Learn {spell:3569}"] = "Изучите умение «{spell:3569}»",
	["The bars next are smelted from what you mine."] = "На следующих шагах вы выплавите слитки из добытой руды.",

	-- Step 130: Mine 4 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 4 {item:2772}"] = "Добудьте: {item:2772} × 4",
	-- {item:10498} Gyromatic Micro-Adjustor
	["For 1 {item:10498}."] = "Для изготовления: {item:10498} × 1.",

	-- Step 131: Learn Smelt Iron
	-- {skill:186} Mining
	["Taught at {skill:186} 125, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 125 (см. выше в гайде).",

	-- Step 132: Learn Smelt Steel
	-- {skill:186} Mining
	["Taught at {skill:186} 165, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 165 (см. выше в гайде).",

	-- Step 134: Smelt 4 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 4 Iron Bars · Professions tab (K by default)"] = "Выплавьте 4 железных слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 135: Smelt 4 Steel Bars · Professions tab (K by default)
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Smelt 4 Steel Bars · Professions tab (K by default)"] = "Выплавьте 4 стальных слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 136: Learn Gyromatic Micro-Adjustor
	["Taught at 175, earlier in the guide."] = "Этот рецепт изучают раньше по гайду, при навыке 175.",

	-- Step 138: Craft 1 Gyromatic Micro-Adjustor until 194
	-- {item:10498} Gyromatic Micro-Adjustor
	["Craft 1 {item:10498} until 194"] = "Изготовьте 1 инструмент «{item:10498}», чтобы поднять навык до 194",
	-- {skill:202} Engineering
	["A tool: some {skill:202} recipes need it in your bags."] = "Держите инструмент в сумке: без него не работают некоторые рецепты профессии «{skill:202}».",

	-- Step 139: Mine 3 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 3 {item:2772}"] = "Добудьте: {item:2772} × 3",
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["For 3 Iron Grenades."] = "Для 3 железных гранат.",

	-- Step 142: Smelt 3 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 3 Iron Bars · Professions tab (K by default)"] = "Выплавьте 3 железных слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 143: Get 3 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 3 {item:4306}"] = "Запаситесь материалом: {item:4306} × 3",

	-- Step 144: Get 3 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 3 {item:2838}"] = "Запаситесь материалом: {item:2838} × 3",
	-- {spell:3945} Heavy Blasting Powder
	["For 3 {spell:3945}, if yours are gone."] = "Если запасы кончились, этого хватит на 3 порции по рецепту «{spell:3945}».",

	-- Step 146: Craft 3 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 3 {spell:3945}"] = "Изготовьте по рецепту «{spell:3945}» 3 порции",

	-- Step 149: Craft 3 Iron Grenades until 195
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["Craft 3 Iron Grenades until 195"] = "Сделайте 3 железные гранаты, чтобы поднять навык до 195",

	-- Step 150: Learn Smelt Mithril
	-- {spell:10097} Smelt Mithril
	["Learn {spell:10097}"] = "Изучите умение «{spell:10097}»",

	-- Step 151: Mine 18 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 18 {item:3858}"] = "Добудьте: {item:3858} × 18",
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["For 6 Mithril Tubes."] = "Для 6 мифриловых труб.",

	-- Step 152: Learn Smelt Mithril
	-- {skill:186} Mining
	["Taught at {skill:186} 175, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 175 (см. выше в гайде).",

	-- Step 154: Smelt 18 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 18 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 18 мифриловых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 155: Learn Mithril Tube
	-- {spell:12589} Mithril Tube
	["Learn {spell:12589}"] = "Изучите рецепт «{spell:12589}»",

	-- Step 157: Craft 6 Mithril Tubes until 200
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes until 200"] = "Сделайте 6 мифриловых труб, чтобы поднять навык до 200",
	-- {spell:20220} Gnomish Engineering
	["{spell:20220} at 200 asks for 6 of these."] = "На 200 навыка понадобятся 6 таких труб для специализации «{spell:20220}».",

	-- Step 158: Choose your specialisation
	["Choose your specialisation"] = "Выберите специализацию",
	-- {area:976} Gadgetzan
	["Gadgets, {area:976} teleporter"] = "Устройства и телепорт в {area:976}",
	-- {area:2255} Everlook
	["Bombs, {area:2255} teleporter"] = "Бомбы и телепорт в {area:2255}",
	["Not now"] = "Не сейчас",
	-- {skill:202} Engineering
	["Final once you finish its quest. Unlearning {skill:202} resets it."] = "Выбор окончателен после выполнения задания. Забыв {skill:202}, вы сбросите его.",

	-- Step 159: Reach level 30
	["Reach level 30"] = "Достигните 30-го уровня",
	["The quests ask for level 30."] = "Для заданий нужен 30-й уровень.",

	-- Step 160: Accept Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Accept {quest:3632}"] = "Примите задание «{quest:3632}»",

	-- Step 161: Hand in Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Hand in {quest:3632}"] = "Сдайте задание «{quest:3632}»",

	-- Step 162: Accept The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Accept {quest:3640}"] = "Примите задание «{quest:3640}»",

	-- Step 163: Use Overspark's Pledge of Secrecy
	-- {item:10793} Overspark's Pledge of Secrecy
	["Use {item:10793}"] = "Используйте {item:10793}",

	-- Step 164: Hand in The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Hand in {quest:3640}"] = "Сдайте задание «{quest:3640}»",

	-- Step 165: Accept Show Your Work
	-- {quest:3641} Show Your Work
	["Accept {quest:3641}"] = "Примите задание «{quest:3641}»",

	-- Step 166: Accept Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Accept {quest:3637}"] = "Примите задание «{quest:3637}»",

	-- Step 167: Hand in Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Hand in {quest:3637}"] = "Сдайте задание «{quest:3637}»",

	-- Step 168: Accept The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Accept {quest:3642}"] = "Примите задание «{quest:3642}»",

	-- Step 169: Use Oglethorpe's Pledge of Secrecy
	-- {item:10794} Oglethorpe's Pledge of Secrecy
	["Use {item:10794}"] = "Используйте {item:10794}",

	-- Step 170: Hand in The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Hand in {quest:3642}"] = "Сдайте задание «{quest:3642}»",

	-- Step 171: Accept Show Your Work
	-- {quest:3643} Show Your Work
	["Accept {quest:3643}"] = "Примите задание «{quest:3643}»",

	-- Step 172: Get 18 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 18 Mithril Bars"] = "Запаситесь мифриловыми слитками: 18 шт.",

	-- Step 175: Craft 6 Mithril Tubes
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes"] = "Изготовьте 6 мифриловых труб",

	-- Step 176: Get 6 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 6 Bronze Bars"] = "Раздобудьте 6 бронзовых слитков",
	-- {spell:3938} Bronze Tube
	["For 1 {spell:3938}."] = "Для изготовления: {spell:3938} × 1.",

	-- Step 177: Get 1 Weak Flux
	-- {item:2880} Weak Flux
	["Get 1 {item:2880}"] = "Раздобудьте {item:2880} × 1",

	-- Step 178: Get 1 Jade
	-- {item:1529} Jade
	["Get 1 {item:1529}"] = "Раздобудьте {item:1529} × 1",
	-- {spell:3979} Accurate Scope
	["For 1 {spell:3979}."] = "Для изготовления: {spell:3979} × 1.",

	-- Step 179: Get 1 Citrine
	-- {item:3864} Citrine
	["Get 1 {item:3864}"] = "Раздобудьте {item:3864} × 1",

	-- Step 180: Get 6 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 6 Iron Bars"] = "Раздобудьте 6 железных слитков",
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["For 2 Iron Struts."] = "Для 2 железных балок.",

	-- Step 181: Get 1 Gold Bar
	-- {item:3577} Gold Bar
	["Get 1 {item:3577}"] = "Раздобудьте {item:3577} × 1",
	-- {item:10558} Gold Power Core
	["For 1 {item:10558}."] = "Для изготовления: {item:10558} × 1.",

	-- Step 182: Get 2 Medium Leather
	-- {item:2319} Medium Leather
	["Get 2 {item:2319}"] = "Запаситесь материалом: {item:2319} × 2",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 2 Bronze Frameworks."] = "Для 2 бронзовых каркасов.",

	-- Step 183: Get 2 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 2 {item:2592}"] = "Запаситесь материалом: {item:2592} × 2",

	-- Step 184: Get 8 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 8 {item:4234}"] = "Запаситесь материалом: {item:4234} × 8",
	["For 2 Advanced Target Dummies."] = "Для 2 усовершенствованных манекенов-мишеней.",

	-- Step 187: Craft 1 Bronze Tube
	-- {spell:3938} Bronze Tube
	["Craft 1 {spell:3938}"] = "Изготовьте: {spell:3938} × 1",

	-- Step 188: Buy Schematic: Accurate Scope · Mazk Snipeshot
	-- {item:13310} Schematic: Accurate Scope · {npc:2685} Mazk Snipeshot
	["Buy {item:13310} · {npc:2685}"] = "Купите {item:13310} · Торговец: {npc:2685}",

	-- Step 189: Use Schematic: Accurate Scope
	-- {item:13310} Schematic: Accurate Scope
	["Use {item:13310}"] = "Используйте {item:13310}",

	-- Step 190: Craft 1 Accurate Scope
	-- {spell:3979} Accurate Scope
	["Craft 1 {spell:3979}"] = "Изготовьте: {spell:3979} × 1",

	-- Step 191: Learn Iron Strut
	-- {spell:3958} Iron Strut
	["Learn {spell:3958}"] = "Изучите рецепт «{spell:3958}»",

	-- Step 193: Craft 2 Iron Struts
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["Craft 2 Iron Struts"] = "Изготовьте 2 железные балки",

	-- Step 195: Craft 2 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 2 Bronze Frameworks"] = "Изготовьте 2 бронзовых каркаса",

	-- Step 196: Learn Gold Power Core
	-- {spell:12584} Gold Power Core
	["Learn {spell:12584}"] = "Изучите рецепт «{spell:12584}»",

	-- Step 198: Craft 1 Gold Power Core
	-- {item:10558} Gold Power Core
	["Craft 1 {item:10558}"] = "Изготовьте: {item:10558} × 1",

	-- Step 199: Learn Gyrochronatom
	-- {spell:3961} Gyrochronatom
	["Learn {spell:3961}"] = "Изучите рецепт «{spell:3961}»",

	-- Step 201: Craft 2 Gyrochronatoms
	-- plural, as words: Gyrochronatoms = {spell:3961} Gyrochronatom
	["Craft 2 Gyrochronatoms"] = "Изготовьте 2 гирокронатома",

	-- Step 202: Learn Advanced Target Dummy
	-- {spell:3965} Advanced Target Dummy
	["Learn {spell:3965}"] = "Изучите рецепт «{spell:3965}»",

	-- Step 204: Craft 2 Advanced Target Dummies
	["Craft 2 Advanced Target Dummies"] = "Изготовьте 2 усовершенствованных манекена-мишени",

	-- Step 205: Hand in Show Your Work
	-- {quest:3641} Show Your Work
	["Hand in {quest:3641}"] = "Сдайте задание «{quest:3641}»",

	-- Step 206: Hand in Show Your Work
	-- {quest:3643} Show Your Work
	["Hand in {quest:3643}"] = "Сдайте задание «{quest:3643}»",

	-- Step 208: Accept Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Accept {quest:4181}"] = "Примите задание «{quest:4181}»",

	-- Step 209: Accept Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Accept {quest:3633}"] = "Примите задание «{quest:3633}»",

	-- Step 210: Hand in Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Hand in {quest:4181}"] = "Сдайте задание «{quest:4181}»",

	-- Step 211: Hand in Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Hand in {quest:3633}"] = "Сдайте задание «{quest:3633}»",

	-- Step 212: Accept The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Accept {quest:3638}"] = "Примите задание «{quest:3638}»",

	-- Step 213: Use Nixx's Pledge of Secrecy
	-- {item:10792} Nixx's Pledge of Secrecy
	["Use {item:10792}"] = "Используйте {item:10792}",

	-- Step 214: Hand in The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Hand in {quest:3638}"] = "Сдайте задание «{quest:3638}»",

	-- Step 215: Accept Show Your Work
	-- {quest:3639} Show Your Work
	["Accept {quest:3639}"] = "Примите задание «{quest:3639}»",

	-- Step 216: Get 30 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 30 Iron Bars"] = "Раздобудьте 30 железных слитков",
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["For 10 Big Iron Bombs."] = "Для 10 больших железных бомб.",

	-- Step 217: Get 30 Heavy Stone
	-- {spell:3945} Heavy Blasting Powder
	["For 30 {spell:3945}."] = "Для изготовления: {spell:3945} × 30.",

	-- Step 218: Get 2 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 2 Silver Bars"] = "Раздобудьте 2 серебряных слитка",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 2 Silver Contacts."] = "Для 2 серебряных контактов.",

	-- Step 219: Get 20 Solid Stone
	-- {item:7912} Solid Stone
	["Get 20 {item:7912}"] = "Запаситесь материалом: {item:7912} × 20",
	-- {item:10505} Solid Blasting Powder
	["For 10 {item:10505}."] = "Из этого получится {item:10505} (10 шт.).",

	-- Step 220: Get 10 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 10 {item:4306}"] = "Добудьте: {item:4306} (10 шт.)",
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["For 10 Solid Dynamites."] = "Для 10 шашек плотного динамита.",

	-- Step 224: Craft 2 Silver Contacts
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 2 Silver Contacts"] = "Изготовьте 2 серебряных контакта",

	-- Step 225: Learn Big Iron Bomb
	-- {spell:3967} Big Iron Bomb
	["Learn {spell:3967}"] = "Изучите чертёж «{spell:3967}»",

	-- Step 227: Craft 10 Big Iron Bombs
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["Craft 10 Big Iron Bombs"] = "Изготовьте 10 больших железных бомб",

	-- Step 229: Craft 10 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 10 {item:10505}"] = "Изготовьте: {item:10505} (10 шт.)",

	-- Step 230: Learn Solid Dynamite
	-- {spell:12586} Solid Dynamite
	["Learn {spell:12586}"] = "Изучите чертёж «{spell:12586}»",

	-- Step 231: Craft 10 Solid Dynamites
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["Craft 10 Solid Dynamites"] = "Изготовьте 10 шашек плотного динамита",

	-- Step 232: Get 10 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 10 {item:2838}"] = "Добудьте: {item:2838} (10 шт.)",
	-- {spell:3945} Heavy Blasting Powder
	["For 10 {spell:3945}."] = "Из этого получится {spell:3945} (10 шт.).",

	-- Step 233: Get 20 Bronze Bars
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 5 Bronze Frameworks."] = "Для 5 бронзовых каркасов.",

	-- Step 234: Get 5 Medium Leather
	-- {item:2319} Medium Leather
	["Get 5 {item:2319}"] = "Добудьте: {item:2319} (5 шт.)",

	-- Step 235: Get 20 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 20 {item:2592}"] = "Добудьте: {item:2592} (20 шт.)",

	-- Step 237: Craft 10 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 10 {spell:3945}"] = "Изготовьте: {spell:3945} (10 шт.)",

	-- Step 239: Craft 5 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 5 Bronze Frameworks"] = "Изготовьте 5 бронзовых каркасов",

	-- Step 242: Craft 5 Whirring Bronze Gizmos
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 5 Whirring Bronze Gizmos"] = "Изготовьте 5 трещащих бронзовых механизмов",

	-- Step 245: Craft 5 Explosive Sheeps
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 5 Explosive Sheeps"] = "Изготовьте 5 взрывоопасных овец",

	-- Step 246: Hand in Show Your Work
	-- {quest:3639} Show Your Work
	["Hand in {quest:3639}"] = "Сдайте задание «{quest:3639}»",

	-- Step 247: Mine 39 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 39 {item:3858}"] = "Добудьте: {item:3858} × 39",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 21 Unstable Triggers."] = "Для 21 нестабильного пускового устройства.",

	-- Step 250: Smelt 21 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 21 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 21 мифриловый слиток · вкладка «Профессии» (по умолчанию K)",

	-- Step 251: Get 21 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 21 {item:4338}"] = "Добудьте: {item:4338} (21 шт.)",

	-- Step 252: Train Artisan Engineering
	-- {skill:202} Engineering
	["Train Artisan {skill:202}"] = "Освойте ранг «Искусник» в профессии «{skill:202}»",

	-- Step 253: Learn Unstable Trigger
	-- {spell:12591} Unstable Trigger
	["Learn {spell:12591}"] = "Изучите чертёж «{spell:12591}»",

	-- Step 254: Get 42 Solid Stone
	-- {item:7912} Solid Stone
	["Get 42 {item:7912}"] = "Добудьте: {item:7912} (42 шт.)",
	-- {item:10505} Solid Blasting Powder
	["For 21 {item:10505}, if yours are gone."] = "Если запас закончился, из этого получится {item:10505} (21 шт.).",

	-- Step 256: Craft 21 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 21 {item:10505}"] = "Изготовьте: {item:10505} (21 шт.)",

	-- Step 258: Craft 21 Unstable Triggers · keep 20 for the bombs at 238
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["Craft 21 Unstable Triggers · keep 20 for the bombs at 238"] = "Изготовьте 21 нестабильное пусковое устройство. Оставьте 20 для бомб на навыке 238",
	-- {skill:202} Engineering
	["They take {skill:202} to about 215."] = "Так вы поднимете навык «{skill:202}» примерно до 215.",

	-- Step 259: Mine Gold, Mithril and Truesilver until Mining 245
	-- {skill:186} Mining
	["Mine Gold, Mithril and Truesilver until {skill:186} 245"] = "Добывайте золото, мифрил и истинное серебро, пока не поднимете навык «{skill:186}» до 245",

	-- Step 260: Mine 120 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 120 {item:3858}"] = "Добудьте: {item:3858} × 120",
	-- {skill:186} Mining
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["For 40 Mithril Casings. {skill:186} 245 to 274 on the way."] = "Для 40 мифриловых обшивок. Заодно поднимете навык «{skill:186}» с 245 до 274.",

	-- Step 263: Smelt 120 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 120 Mithril Bars · Professions tab (K by default)"] = "Выплавьте 120 мифриловых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 264: Learn Mithril Casing
	-- {spell:12599} Mithril Casing
	["Learn {spell:12599}"] = "Изучите чертёж «{spell:12599}»",

	-- Step 266: Craft 40 Mithril Casings · keep them for the bombs at 238
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["Craft 40 Mithril Casings · keep them for the bombs at 238"] = "Изготовьте 40 мифриловых обшивок и оставьте их для бомб на навыке 238",
	-- {skill:202} Engineering
	["They take {skill:202} to about 238."] = "Так вы поднимете навык «{skill:202}» примерно до 238.",

	-- Step 267: Get 20 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 20 Mithril Bars"] = "Добудьте 20 мифриловых слитков",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 20 Unstable Triggers, if yours are gone."] = "Для 20 нестабильных пусковых устройств, если у вас их больше нет.",

	-- Step 268: Get 20 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 20 {item:4338}"] = "Добудьте: {item:4338} (20 шт.)",

	-- Step 269: Get 40 Solid Stone
	-- {item:7912} Solid Stone
	["Get 40 {item:7912}"] = "Добудьте: {item:7912} (40 шт.)",
	-- {item:10505} Solid Blasting Powder
	["For 20 {item:10505}, if yours are gone."] = "Если запас закончился, из этого получится {item:10505} (20 шт.).",

	-- Step 271: Craft 20 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 20 {item:10505}"] = "Изготовьте: {item:10505} (20 шт.)",

	-- Step 272: Learn Unstable Trigger
	["Taught at 200, earlier in the guide."] = "Учат на навыке 200 — см. выше в гайде.",

	-- Step 274: Craft 20 Unstable Triggers
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["Craft 20 Unstable Triggers"] = "Изготовьте 20 нестабильных пусковых устройств",

	-- Step 275: Get 120 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 120 Mithril Bars"] = "Добудьте 120 мифриловых слитков",
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["For 40 Mithril Casings, if yours are gone."] = "Для 40 мифриловых обшивок, если у вас их больше нет.",

	-- Step 276: Learn Mithril Casing
	["Taught at 215, earlier in the guide."] = "Учат на навыке 215 — см. выше в гайде.",

	-- Step 278: Craft 40 Mithril Casings
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["Craft 40 Mithril Casings"] = "Изготовьте 40 мифриловых обшивок",

	-- Step 279: Get 80 Solid Stone
	-- {item:7912} Solid Stone
	["Get 80 {item:7912}"] = "Добудьте: {item:7912} (80 шт.)",
	-- {item:10505} Solid Blasting Powder
	["For 40 {item:10505}, if yours are gone."] = "Если запас закончился, из этого получится {item:10505} (40 шт.).",

	-- Step 281: Craft 40 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 40 {item:10505}"] = "Изготовьте: {item:10505} (40 шт.)",

	-- Step 282: Learn Hi-Explosive Bomb
	-- {spell:12619} Hi-Explosive Bomb
	["Learn {spell:12619}"] = "Изучите чертёж «{spell:12619}»",

	-- Step 284: Craft 20 Hi-Explosive Bombs until 250
	-- plural, as words: Hi-Explosive Bombs = {item:10562} Hi-Explosive Bomb
	["Craft 20 Hi-Explosive Bombs until 250"] = "Изготовьте 20 взрывоопасных бомб, чтобы поднять навык до 250",

	-- Step 285: Mine Mithril, Truesilver and Small Thorium until Mining 275
	-- {skill:186} Mining
	["Mine Mithril, Truesilver and Small Thorium until {skill:186} 275"] = "Добывайте мифрил, истинное серебро и торий из малых ториевых жил, пока не поднимете навык «{skill:186}» до 275",

	-- Step 286: Mine Truesilver, Small Thorium and Rich Thorium until Mining 300
	-- {skill:186} Mining
	["Mine Truesilver, Small Thorium and Rich Thorium until {skill:186} 300"] = "Добывайте истинное серебро, а также торий из малых и богатых ториевых жил, пока не поднимете навык «{skill:186}» до 300",

	-- Step 287: Mine 88 Dense Stone
	-- {item:12365} Dense Stone
	["Mine 88 {item:12365}"] = "Добудьте: {item:12365} × 88",
	-- {item:15992} Dense Blasting Powder
	["For 44 {item:15992}."] = "Из этого получится {item:15992} (44 шт.).",

	-- Step 288: Learn Dense Blasting Powder
	-- {spell:19788} Dense Blasting Powder
	["Learn {spell:19788}"] = "Изучите чертёж «{spell:19788}»",

	-- Step 289: Craft 44 Dense Blasting Powder until 260
	-- {item:15992} Dense Blasting Powder
	["Craft 44 {item:15992} until 260"] = "Изготовьте: {item:15992} (44 шт.), чтобы поднять навык до 260",
	-- {item:15997} Thorium Shells
	["The {item:15997} at 286 use 14, with those plans."] = "Если у вас есть чертёж «{item:15997}», на навыке 286 для патронов понадобится 14 шт.",

	-- Step 290: Learn Smelt Thorium
	-- {spell:16153} Smelt Thorium
	["Learn {spell:16153}"] = "Изучите умение «{spell:16153}»",

	-- Step 291: Mine 84 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 84 {item:10620}"] = "Добудьте: {item:10620} × 84",
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["For 28 Thorium Widgets."] = "Для 28 ториевых устройств.",

	-- Step 292: Learn Smelt Thorium
	-- {skill:186} Mining
	["Taught at {skill:186} 250, earlier in the guide."] = "Обучение доступно при навыке «{skill:186}» 250 (см. выше в гайде).",

	-- Step 294: Smelt 84 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 84 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 84 ториевых слитка · вкладка «Профессии» (по умолчанию K)",

	-- Step 295: Get 28 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 28 Runecloths"] = "Добудьте 28 кусков рунической ткани",

	-- Step 296: Buy Schematic: Thorium Widget · Gearcutter Cogspinner
	-- {item:16042} Schematic: Thorium Widget · {npc:5175} Gearcutter Cogspinner
	["Buy {item:16042} · {npc:5175}"] = "Купите {item:16042} · Торговец: {npc:5175}",

	-- Step 297: Buy Schematic: Thorium Widget · Sovik
	-- {item:16042} Schematic: Thorium Widget · {npc:3413} Sovik
	["Buy {item:16042} · {npc:3413}"] = "Купите {item:16042} · Торговец: {npc:3413}",

	-- Step 298: Use Schematic: Thorium Widget
	-- {item:16042} Schematic: Thorium Widget
	["Use {item:16042}"] = "Используйте {item:16042}",
	-- {item:15994} Thorium Widget
	["It teaches {item:15994}."] = "Вы научитесь изготавливать предмет «{item:15994}».",

	-- Step 300: Craft 28 Thorium Widgets until 286
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["Craft 28 Thorium Widgets until 286"] = "Изготовьте 28 ториевых устройств, чтобы поднять навык до 286",

	-- Step 301: Buy Schematic: Thorium Shells at the Auction House
	-- {item:16051} Schematic: Thorium Shells
	["Buy {item:16051} at the Auction House"] = "Купите {item:16051} на аукционе",
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Saves 62 Thorium Bars; each craft makes 200 shells."] = "Так вы сэкономите 62 ториевых слитка. За раз получается 200 патронов.",
	["None listed, or too dear"] = "Нет в продаже или слишком дорого",

	-- Step 302: Use Schematic: Thorium Shells
	-- {item:16051} Schematic: Thorium Shells
	["Use {item:16051}"] = "Используйте {item:16051}",
	-- {item:15997} Thorium Shells
	["It teaches {item:15997}."] = "Вы научитесь изготавливать боеприпасы «{item:15997}».",

	-- Step 303: Mine 28 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 28 {item:10620}"] = "Добудьте: {item:10620} × 28",
	-- {item:15997} Thorium Shells
	["For 14 {item:15997}."] = "Для изготовления: {item:15997} × 14.",

	-- Step 306: Smelt 28 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 28 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 28 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 307: Get 28 Dense Stone
	-- {item:12365} Dense Stone
	["Get 28 {item:12365}"] = "Добудьте: {item:12365} — 28 шт.",
	-- {item:15992} Dense Blasting Powder
	["For 14 {item:15992}, if yours are gone."] = "Если запасы закончились, этого хватит на {item:15992} (14 шт.).",

	-- Step 308: Learn Dense Blasting Powder
	["Taught at 250, earlier in the guide."] = "По гайду вы уже изучили этот рецепт при навыке 250.",

	-- Step 309: Craft 14 Dense Blasting Powder
	-- {item:15992} Dense Blasting Powder
	["Craft 14 {item:15992}"] = "Изготовьте: {item:15992} — 14 шт.",

	-- Step 311: Craft 14 Thorium Shells until 300
	-- {item:15997} Thorium Shells
	["Craft 14 {item:15997} until 300"] = "Изготовьте 14 партий боеприпасов «{item:15997}», чтобы поднять навык до 300",

	-- Step 312: Mine 90 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 90 {item:10620}"] = "Добудьте: {item:10620} × 90",
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["For 15 Thorium Tubes."] = "Для 15 ториевых труб.",

	-- Step 315: Smelt 90 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 90 Thorium Bars · Professions tab (K by default)"] = "Выплавьте 90 ториевых слитков · вкладка «Профессии» (по умолчанию K)",

	-- Step 316: Buy Schematic: Thorium Tube · Xizzer Fizzbolt or Kor'gar
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt · {npc:260565} Kor'gar
	["Buy {item:16047} · {npc:11185} or {npc:260565}"] = "Купите {item:16047} · Торговец: {npc:11185} или {npc:260565}",

	-- Step 317: Buy Schematic: Thorium Tube · Xizzer Fizzbolt
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt
	["Buy {item:16047} · {npc:11185}"] = "Купите {item:16047} · Торговец: {npc:11185}",

	-- Step 318: Use Schematic: Thorium Tube
	-- {item:16047} Schematic: Thorium Tube
	["Use {item:16047}"] = "Используйте {item:16047}",
	-- {item:16000} Thorium Tube
	["It teaches {item:16000}."] = "Вы научитесь изготавливать предмет «{item:16000}».",

	-- Step 320: Craft 15 Thorium Tubes until 300
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["Craft 15 Thorium Tubes until 300"] = "Изготовьте 15 ториевых труб, чтобы поднять навык до 300",
	["Yellow from 295: short of 300? A few more do it."] = "С 295 рецепт становится жёлтым. Если навык ещё не достиг 300, сделайте ещё несколько труб.",
}
