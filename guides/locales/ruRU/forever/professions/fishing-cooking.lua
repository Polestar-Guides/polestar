-- Russian (ruRU): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "Изучите: {skill:185}",
	["No character level needed."] = "Уровень персонажа не важен.",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "Изучите: {skill:356}",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "Купите предмет «{item:6256}»",
	["A tool: you fish with it in your hands."] = "Чтобы ловить рыбу, держите удочку в руках.",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "Возьмите в руки предмет «{item:6256}»",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "Для навыка «{skill:356}» нужна удочка в руках.",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "Купите: {item:6529} — 1 шт.",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "Если навык «{skill:356}» ниже 25, в некоторых здешних водоёмах рыба может сорваться.",

	-- Step 6: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6291} — 50 шт. · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "На 50 порций блюда «{item:6290}». Заодно поднимете навык «{skill:356}» с 1 до 75.",

	-- Step 7: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "Купите {item:6325}",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "Следующий рецепт для профессии «{skill:185}».",

	-- Step 8: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "Используйте {item:6325}",
	["Using it teaches the recipe."] = "Используйте предмет, чтобы выучить рецепт.",

	-- Step 9: Go to a cooking fire
	["Go to a cooking fire"] = "Подойдите к огню для готовки",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "Для профессии «{skill:185}» нужен огонь или {item:279981}.",

	-- Step 10: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "Приготовьте 50 порций блюда «{item:6290}», чтобы поднять навык «{skill:185}» до 50",

	-- Step 11: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 50 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "Чтобы стать подмастерьем в профессии «{skill:356}», поднимите навык «{skill:356}» до 50.",

	-- Step 12: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "Освойте ранг подмастерья в профессии «{skill:356}»",
	["Needs level 10."] = "Требуется 10-й уровень.",

	-- Step 14: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6303} — 50 шт. · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "На 50 порций блюда «{item:787}».",

	-- Step 15: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "Купите {item:6326}",

	-- Step 16: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "Используйте {item:6326}",

	-- Step 18: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "Приготовьте 50 порций блюда «{item:787}», чтобы поднять навык «{skill:185}» до 50",

	-- Step 19: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 75 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "Сначала поднимите навык «{skill:356}» до 75: столько нужно для ловли в следующих водоёмах.",

	-- Step 21: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6289} — 25 шт. · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "На 25 порций блюда «{item:4592}».",

	-- Step 22: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "Купите {item:6328}",

	-- Step 23: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "Используйте {item:6328}",

	-- Step 25: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "Приготовьте 25 порций блюда «{item:4592}», чтобы поднять навык «{skill:185}» до 75",
	["Orange: a point every craft."] = "Оранжевый рецепт: каждое приготовление даёт очко навыка.",

	-- Step 26: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Изучите ранг «Подмастерье» навыка «{skill:185}»",

	-- Step 27: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 130 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "Сначала поднимите навык «{skill:356}» до 130: столько нужно для ловли в следующих водоёмах.",

	-- Step 28: Buy Expert Fishing - The Bass and You · Old Man Heming, Stranglethorn Vale
	-- {item:16083} Expert Fishing - The Bass and You · {npc:2626} Old Man Heming · {zone:1434} Stranglethorn Vale
	["Buy {item:16083} · {npc:2626}, {zone:1434}"] = "Купите книгу «{item:16083}» · {npc:2626}, {zone:1434}",
	["Sold there only, or at the Auction House."] = "Книгу можно купить только там или на аукционе.",

	-- Step 29: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	-- was: ["Buy and read {item:16083} (Expert {skill:356})"] = "Купите и прочитайте: {item:16083} ({skill:356}, «Умелец»)"
	["Read {item:16083}"] = "Прочитайте книгу «{item:16083}»",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "Книгу продаёт {npc:2626}. Чтобы прочитать её, нужен 20-й уровень.",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	-- was: ["Buy and read {item:16083} (Expert {skill:356})"] = "Купите и прочитайте: {item:16083} ({skill:356}, «Умелец»)"
	["Read {item:16083} (Expert {skill:356})"] = "Прочитайте книгу «{item:16083}» ({skill:356}, умелец)",

	-- Step 30: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "Купите 2 блестящие побрякушки",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "Если навык «{skill:356}» ниже 150, в некоторых здешних водоёмах рыба срывается с крючка.",

	-- Step 31: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6289} (28 шт.) · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "Этого хватит на 28 порций блюда «{item:4592}».",

	-- Step 34: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "Приготовьте 27 порций блюда «{item:4592}», чтобы поднять навык «{skill:185}» до 100",

	-- Step 35: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6308} (53 шт.) · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "Для 53 порций блюда «{item:4593}».",

	-- Step 36: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "Купите: {item:6330}",

	-- Step 37: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "Используйте {item:6330}",

	-- Step 39: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "Приготовьте 52 порции блюда «{item:4593}», чтобы поднять навык «{skill:185}» до 150",

	-- Step 40: Buy Expert Cookbook · Shandrina
	-- {item:16072} Expert Cookbook · {npc:3955} Shandrina
	["Buy {item:16072} · {npc:3955}"] = "Купите книгу «{item:16072}» · Торговец: {npc:3955}",

	-- Step 41: Buy Expert Cookbook · Wulan
	-- {item:16072} Expert Cookbook · {npc:12033} Wulan
	["Buy {item:16072} · {npc:12033}"] = "Купите книгу «{item:16072}» · Торговец: {npc:12033}",

	-- Step 42: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "Прочитайте книгу «{item:16072}»",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "Книгу продают {npc:3955} и {npc:12033}.",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	-- was: ["Buy and read {item:16072} (Expert {skill:185})"] = "Купите и прочитайте: {item:16072} ({skill:185}, «Умелец»)"
	["Read {item:16072} (Expert {skill:185})"] = "Прочитайте книгу «{item:16072}» ({skill:185}, умелец)",

	-- Step 43: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 205 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "Сначала поднимите навык «{skill:356}» до 205: столько нужно для ловли в следующих водоёмах.",

	-- Step 44: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:6308} (86 шт.) · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "Этого хватит на 86 порций блюда «{item:4593}».",

	-- Step 47: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "Приготовьте 69 порций блюда «{item:4593}», чтобы поднять навык «{skill:185}» до 175",

	-- Step 48: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "Купите 4 блестящие побрякушки",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "Если навык «{skill:356}» ниже 225, в некоторых здешних водоёмах рыба срывается с крючка.",

	-- Step 49: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:8365} (53 шт.) · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "Этого хватит на 53 порции по рецепту «{spell:20916}».",

	-- Step 50: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "Купите: {item:17062}",

	-- Step 51: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "Используйте: {item:17062}",

	-- Step 53: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "Приготовьте 52 порции по рецепту «{spell:20916}», чтобы поднять навык «{skill:185}» до 225",

	-- Step 54: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 225 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "Чтобы стать искусником в профессии «{skill:356}», поднимите навык «{skill:356}» до 225.",

	-- Step 55: Reach level 35
	["Reach level 35"] = "Достигните 35-го уровня",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "{npc:12919} даёт задание с 35-го уровня.",

	-- Step 56: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "Примите задание «{quest:6607}» · {npc:12919}, {zone:1445}",
	["His island lies off the coast south of Theramore."] = "Его остров находится у побережья к югу от Терамора.",

	-- Step 57: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу «{item:16968}» · {zone:1443} · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	["It bites only here, about one catch in five."] = "Эта рыба клюёт только здесь и попадается примерно раз на пять уловов.",

	-- Step 58: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "Купите: {item:6532} (2 шт.)",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "{zone:1444}: если навык ниже 300, рыба срывается с крючка.",

	-- Step 59: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу «{item:16967}» · {zone:1444} · {skill:356}: вкладка «Профессии» (по умолчанию K)",

	-- Step 60: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу «{item:16969}» · {zone:1434} · {skill:356}: вкладка «Профессии» (по умолчанию K)",

	-- Step 61: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу «{item:16970}» · {zone:1435} · {skill:356}: вкладка «Профессии» (по умолчанию K)",

	-- Step 62: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "Сдайте задание «{quest:6607}» · {npc:12919}, {zone:1445}",

	-- Step 63: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "Станьте искусником в профессии «{skill:356}»",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "{npc:12919} обучит вас после того, как вы выполните его задание.",

	-- Step 64: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 255 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "Сначала поднимите навык «{skill:356}» до 255: столько нужно для ловли в следующих водоёмах.",

	-- Step 65: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Поймайте: {item:8365} (86 шт.) · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "Этого хватит на 86 порций по рецепту «{spell:20916}».",

	-- Step 66: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "Добудьте 12 гигантских яиц",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425}, or AH."] = "Источник: {npc:2929} (54%), зона — {zone:1425}. Можно купить и на аукционе.",

	-- Step 67: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "Купите: {item:8932} (20 шт.)",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Для задания «{quest:6610}». Награда — ранг «Искусник» в профессии «{skill:185}».",

	-- Step 68: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "Добудьте {item:7974} × 10",
	["Muckshell crabs by Theramore, or the Auction House."] = "Добудьте мясо с илистых крабов у Терамора или купите на аукционе.",

	-- Step 69: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "Примите задание «{quest:6610}»",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "Нужны навык «{skill:185}» 225 и 35-й уровень персонажа.",

	-- Step 70: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "Сдайте задание «{quest:6610}»",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Вы получите ранг «Искусник» в профессии «{skill:185}».",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "{skill:185}: Искусник",

	-- Step 73: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "Приготовьте 69 порций по рецепту «{spell:20916}», чтобы поднять навык «{skill:185}» до 250",

	-- Step 74: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "Купите: {item:6530} (11 шт.)",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "Если навык «{skill:356}» ниже 300, в некоторых здешних водоёмах рыба может сорваться.",

	-- Step 75: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу: {item:13758} — 47 шт. · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	["For 47 Filets of Redgill."] = "Для 47 порций филе красноперки.",

	-- Step 76: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "Купите рецепт: {item:13941}",

	-- Step 77: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "Используйте рецепт: {item:13941}",

	-- Step 79: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "Приготовьте 43 порции филе красноперки, чтобы довести навык «{skill:185}» до 285",

	-- Step 80: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "Поймайте рыбу: {item:13759} — 18 шт. · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "Для 18 порций супа из ночницы. Заодно навык «{skill:356}» вырастет с 264 до 272.",

	-- Step 81: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "Ловите рыбу, пока навык «{skill:356}» не достигнет 300 · {skill:356}: вкладка «Профессии» (по умолчанию K)",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "Сначала доведите навык «{skill:356}» до 300: последняя профессия в гайде — {skill:185}.",

	-- Step 82: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "Купите рецепт: {item:13945}",

	-- Step 83: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "Используйте рецепт: {item:13945}",

	-- Step 84: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "Купите воду: {item:159} — 17 шт.",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "Для 17 порций супа из ночницы.",

	-- Step 86: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "Приготовьте 17 порций супа из ночницы, чтобы довести навык «{skill:185}» до 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "{skill:185}, ранг «Искусник»: {npc:8125} – {area:976} ({zone:1446}). Туда направляет учитель кулинарии (город {zone:1454}); нужен навык 225 и уровень 35.",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "{skill:185}, ранг «Искусник»: {npc:8125} – {area:976} ({zone:1446}). Туда направляет учитель кулинарии (город {zone:1455}); нужен навык 225 и уровень 35.",
	-- ["Artisan {skill:356}"] = "{skill:356}: Искусник",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1454} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356}, ранг «Искусник» (предел 300): {npc:12919} – {zone:1445}. К нему направляет учитель рыбной ловли (город {zone:1454}); для задания нужен навык 225 и уровень 35.",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1455} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356}, ранг «Искусник» (предел 300): {npc:12919} – {zone:1445}. К нему направляет учитель рыбной ловли (город {zone:1455}); для задания нужен навык 225 и уровень 35.",
	-- ["Buy and read {item:16072} (Expert {skill:185})"] = "Купите и прочитайте: {item:16072} ({skill:185}, «Умелец»)",
	-- ["Buy and read {item:16083} (Expert {skill:356})"] = "Купите и прочитайте: {item:16083} ({skill:356}, «Умелец»)",
	-- ["Expert {skill:185}"] = "{skill:185}: Умелец",
	-- ["Expert {skill:356}"] = "{skill:356}: Умелец",
	-- ["Giant Eggs"] = "Гигантские яйца ({item:12207})",
	-- ["Journeyman {skill:185}"] = "{skill:185}: Подмастерье",
	-- ["Journeyman {skill:356}"] = "{skill:356}: Подмастерье",
	-- ["{npc:12919} fishes from the shore of a small island off the east coast, south of Theramore; swim over from the coast."] = "{npc:12919} рыбачит с берега небольшого острова у восточного побережья, к югу от Терамора; доплывите туда с берега.",
}
