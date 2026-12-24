-- Russian (ruRU): the guide forever/class/warlock/imp-horde (forever/class/warlock/imp-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Imp (Horde)"] = "Бес (Орда)",
	["Your first demon at level 1-4: the imp, with a starter blade or staff for Orcs and Trolls."] = "Ваш первый демон на 1-4 уровне: бес, а также стартовый клинок или посох для орков и троллей.",

	-- Step 1: Ruzan (Orcs and Trolls)
	-- {npc:5765} Ruzan
	["{npc:5765} (Orcs and Trolls)"] = "{npc:5765} (орки и тролли)",
	-- {item:9579} Tainted Parchment · {item:282346} Tainted Tablet · {npc:5765} Ruzan · {area:363} Valley of Trials
	-- plural, as words: Vile Familiar Heads = {item:6487} Vile Familiar Head
	["Your first letter ({item:9579} for Orcs, {item:282346} for Trolls, from Gornek after Cutting Teeth) points you to Nartok, the warlock trainer in the Den. {npc:5765} stands just outside the Den in the {area:363} and asks for six Vile Familiar Heads."] = "После задания «Кабаньи клыки» Горнек даст вам первое письмо: {item:9579} для орков, {item:282346} для троллей. Оно направит вас к Нартоку, учителю чернокнижников в Логове. В зоне {area:363}, сразу у выхода из Логова, стоит {npc:5765}. Он попросит шесть голов злобных фамильяров.",

	-- Step 2: Vile Familiars
	-- {quest:1485} Vile Familiars · {area:365} Burning Blade Coven
	["The {quest:1485} (level 3-4) swarm the {area:365}, the cave north of the Den, inside and around its mouth. Almost every kill drops a head (80%), so about eight kills does it; they throw small fireballs, so pull them one at a time. They respawn in just over three minutes. Other classes hunt the same imps for their own {quest:1485} quest."] = "{quest:1485} (3–4-го уровня) кишат в пещере к северу от Логова и у входа в неё. Пещера называется «{area:365}». Голова выпадает почти с каждого фамильяра (80%), так что хватит примерно восьми. Они бросают небольшие огненные шары — выманивайте их по одному. Они появляются снова чуть больше чем через три минуты. Персонажи других классов охотятся на тех же бесов по своему заданию «{quest:1485}».",
	-- plural, as words: Vile Familiar Heads = {item:6487} Vile Familiar Head
	["Vile Familiar Heads"] = "Головы злобных фамильяров",

	-- Step 3: Summon Imp
	-- {npc:5765} Ruzan · {spell:688} Summon Imp · {npc:3145} Zureetha Fargaze
	["{npc:5765} teaches you {spell:688} when you hand in the heads: summon it right away, it costs nothing and fights beside you. Then speak with {npc:3145} a few steps away for a starter weapon."] = "Когда вы сдадите головы, {npc:5765} научит вас заклинанию «{spell:688}». Сразу призовите беса: призыв ничего не стоит, а бес сражается вместе с вами. В нескольких шагах стоит {npc:3145}. Затем поговорите с ней, чтобы получить начальное оружие.",

	-- Step 4: Venya Marthand (Undead)
	-- {npc:5667} Venya Marthand
	["{npc:5667} (Undead)"] = "{npc:5667} (нежить)",
	-- {item:9578} Tainted Scroll · {npc:1569} Shadow Priest Sarvis · {area:154} Deathknell · {npc:5667} Venya Marthand
	-- plural, as words: Rattlecage Skulls = {item:6281} Rattlecage Skull
	["Your first letter ({item:9578}, from {npc:1569} after The Mindless Ones) points you to Maximillion, the warlock trainer in {area:154}. {npc:5667} waits inside the building beside him and asks for three Rattlecage Skulls."] = "После задания «Безмозглые» {npc:1569} даст вам первое письмо — {item:9578}. Оно направит вас к Максимиллиону, учителю чернокнижников в зоне {area:154}. В здании рядом с ним вас ждёт {npc:5667}. Она попросит три черепа скелетов-трещоток.",

	-- Step 5: Rattlecage Skulls
	-- plural, as words: Rattlecage Skulls = {item:6281} Rattlecage Skull
	["Rattlecage Skulls"] = "Черепа скелетов-трещоток",
	-- {area:154} Deathknell
	-- plural, as words: Rattlecage Skeletons = {npc:1890} Rattlecage Skeleton
	["The Rattlecage Skeletons (level 2-3) stand around the old smithy buildings just north of {area:154}, often right against the walls. Four kills in five drop a skull, so plan on about five; twenty of them spawn there and each comes back after five minutes."] = "Скелеты-трещотки (2–3-го уровня) стоят вокруг построек старой кузницы чуть севернее места {area:154}, часто у самых стен. Череп выпадает в четырёх случаях из пяти, так что рассчитывайте убить около пяти скелетов. Всего их там двадцать, и каждый появляется снова через пять минут.",

	-- Step 6: Summon Imp
	-- {npc:5667} Venya Marthand · {spell:688} Summon Imp
	["{npc:5667} teaches you {spell:688} when you hand in the skulls: summon it right away, it costs nothing and fights beside you."] = "Когда вы сдадите черепа, {npc:5667} научит вас заклинанию «{spell:688}». Сразу призовите беса: призыв ничего не стоит, а бес сражается вместе с вами.",
}
