-- Russian (ruRU): the guide forever/collectibles/mounts/alliance/saber (forever/collectibles/mounts/alliance/saber.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Saber"] = "Саблезуб",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Научитесь верховой езде",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:97074} Learning to Ride
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 40 {npc:4753} teaches {skill:762} to Night Elves for 100g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:97074}, as you train: it sends you to {npc:4730} for your free first saber. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "На площадке для верховой езды (район — {area:1658}, город — {faction:69}) вас ждёт {npc:4753}. Там же стоят саблезубы, которыми торгует {npc:4730}. На 40-м уровне {npc:4753} обучает ночных эльфов навыку {skill:762} за 100 золотых (на 10% дешевле при уважении у фракции {faction:69}). Во время обучения примите задание {quest:97074}, которое предлагает {npc:4753}. По заданию вас ждёт {npc:4730} с вашим первым бесплатным саблезубом. Персонажи других рас получают навык {skill:762} и свой первый бесплатный транспорт у учителя верховой езды своей расы.",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753} – учитель верховой езды",

	-- Step 2: Your free saber
	["Your free saber"] = "",
	-- {npc:4730} Lelanai · {quest:97074} Learning to Ride · {quest:95511} Your First Feline Friend
	["{npc:4730} takes {quest:97074} and offers {quest:95511}: talk to each saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your saber"] = "",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "{spell:828} для других рас",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Этих саблезубов может купить любой персонаж Альянса, но для езды нужен ещё и навык {spell:828}. Только ночные эльфы получают его вместе с навыком {skill:762}. Остальных обучает {npc:4753}, но для этого нужно превознесение у фракции {faction:69} (см. гайд «Репутация в Дарнассе»). До тех пор не покупайте саблезуба для этого персонажа.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите окрас",
	-- {npc:4730} Lelanai
	["Your first saber is free through the quest above. {npc:4730} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "Первого саблезуба вы получите бесплатно за задание выше. {npc:4730} продаёт саблезубов других расцветок (в клиенте Forever — по 20 золотых). Покупайте, только если хотите.",
	-- {item:8629} Reins of the Striped Nightsaber
	["{item:8629}, 20g"] = "{item:8629}, 20 з",
	-- {item:8631} Reins of the Striped Frostsaber
	["{item:8631}, 20g"] = "{item:8631}, 20 з",
	-- {item:8632} Reins of the Spotted Frostsaber
	["{item:8632}, 20g"] = "{item:8632}, 20 з",
	["new in Forever, 20g; beta players found it here"] = "Новинка Forever, 20 золотых; на бета-тесте игроки нашли этот транспорт здесь",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{item:274706} is a new Forever saber (level 40, 20g in the client) whose source is not known yet."] = "{item:274706} – новый саблезуб Forever (40-й уровень, 20 з в клиенте), источник которого пока неизвестен.",
	-- ["{npc:4730} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} продает другие окрасы (по 20 з в клиенте Forever). Купите любые или ни одного, если вам нравится полученный транспорт.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {zone:1457}. At 40 {npc:4753} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "{npc:4753} и саблезубы ({npc:4730}) – на площадке для верховой езды ({area:1658}, {zone:1457}). На 40-м уровне {npc:4753} обучает навыку {skill:762} (100 з по словам разработчиков Blizzard), и при обучении вы получите транспорт. Клиент Forever позволяет ездить на них всем расам Альянса.",
}
