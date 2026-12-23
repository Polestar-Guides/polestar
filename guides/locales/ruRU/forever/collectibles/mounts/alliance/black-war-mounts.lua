-- Russian (ruRU): the guide forever/collectibles/mounts/alliance/black-war-mounts (forever/collectibles/mounts/alliance/black-war-mounts.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Black War Mounts"] = "Черные боевые скакуны",

	-- Step 1: PvP rank 11
	["PvP rank 11"] = "PvP-звание 11",
	-- {spell:1299382} Rank Points · {skill:762} Riding
	["{spell:1299382} come from battlegrounds, PvP quests and the season's weekly tasks, with a weekly cap; Commander (rank 11) unlocks the Black War mounts. The Player vs. Player tab of your character pane shows your rank and what you may buy. {skill:762} one at full speed needs Journeyman {skill:762} (level 60). Polestar cannot read your rank, so this step waits for level 60 and Journeyman {skill:762}."] = "{spell:1299382} начисляются за поля боя, PvP-задания и еженедельные задачи сезона. Действует недельный лимит. Звание командора (11-й ранг) открывает доступ к черным боевым ездовым животным. На вкладке «Игрок против игрока» в окне персонажа указаны ваш ранг и доступные покупки. {skill:762}: чтобы ездить на полной скорости, нужен навык «{skill:762}» ступени «Подмастерье» (60-й уровень). Polestar не видит ваш ранг, поэтому шаг ждет, пока вы не достигнете 60-го уровня и ступени «Подмастерье» в навыке «{skill:762}».",

	-- Step 2: Lieutenant Karter
	-- {npc:12783} Lieutenant Karter · {zone:1453} Stormwind · {object:2100} Old Town · {area:2918} Champions' Hall
	["{npc:12783} sells the mounts in {zone:1453}'s {object:2100} by the {area:2918}, beside the other honor quartermasters. The Forever client lists each at 100g. Each one also needs its kind's riding: Humans ride the steed, Night Elves the tiger, Gnomes the battlestrider, Dwarves the ram. A Skyborne, or anyone choosing another race's mount, first needs that riding from its trainer (Exalted with the race's city)."] = "{npc:12783} продает боевой транспорт в городе {zone:1453}, район {object:2100}. Ориентир — {area:2918}; торговец стоит рядом с другими интендантами чести. В клиенте Forever цена каждого — 100 золотых. Для каждого вида нужен свой навык езды: люди ездят на скакунах, ночные эльфы — на тиграх, гномы — на механодолгоногах, дворфы — на баранах. Если вы играете за небеснорожденного или выбираете транспорт другой расы, сначала освойте нужный навык у ее учителя верховой езды. Для этого нужно превознесение в столице этой расы.",
	-- {npc:14332} Black War Steed · {spell:824} Horse Riding
	["{npc:14332}, {spell:824}, 100g"] = "{npc:14332}, {spell:824}, 100 золотых",
	-- {spell:22723} Black War Tiger · {spell:828} Tiger Riding
	["{spell:22723}, {spell:828}, 100g"] = "{spell:22723}, {spell:828}, 100 золотых",
	-- {item:18243} Black Battlestrider · {spell:10907} Mechanostrider Piloting
	["{item:18243}, {spell:10907}, 100g"] = "{item:18243}, {spell:10907}, 100 золотых",
	-- {item:18244} Black War Ram · {spell:826} Ram Riding
	["{item:18244}, {spell:826}, 100g"] = "{item:18244}, {spell:826}, 100 золотых",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["100g"] = "100 з",
	-- ["Forever's PvP ranks come from {spell:1299382} earned in battlegrounds and world PvP, with a weekly cap; Commander (rank 11) unlocks the Black War mounts. Polestar cannot read your rank, so this step waits for level 40 and the riding skill."] = "PvP-звания в Forever даются за «{spell:1299382}», заработанные на полях боя и в мировом PvP, с недельным ограничением; Командор (звание 11) открывает черных боевых скакунов. Polestar не может узнать ваше звание, поэтому этот шаг ждет 40-го уровня и навыка верховой езды.",
	-- ["{npc:12783} sells the mounts in the {area:2918} in {zone:1453}'s {object:2100}, beside the other honor quartermasters such as {npc:12805}. The Forever client lists each at 100g; choose one."] = "{npc:12783} продает скакунов здесь: {area:2918} ({zone:1453}, {object:2100}), рядом с другими интендантами чести, например: {npc:12805}. Клиент Forever указывает цену 100 з за каждого; выберите одного.",
}
