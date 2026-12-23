-- Russian (ruRU): the guide forever/collectibles/mounts/alliance/swift-saber (forever/collectibles/mounts/alliance/swift-saber.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Saber"] = "Стремительный саблезуб",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} (подмастерье)",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:99205} Swift as the Wind
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:99205}, as you train: it sends you to {npc:4730} for your free first swift saber. Other races train it at their own race's riding trainer. More swift sabers cost 200g each here."] = "На площадке для верховой езды (район — {area:1658}, город — {faction:69}) вас ждёт {npc:4753}. Там же стоят саблезубы, которыми торгует {npc:4730}. На 60-м уровне {npc:4753} обучает ночных эльфов навыку {skill:762} ранга «Подмастерье» за 1 000 золотых (на 10% дешевле при уважении у фракции {faction:69}). Во время обучения примите задание {quest:99205}, которое предлагает {npc:4753}. По заданию вас ждёт {npc:4730} с вашим первым бесплатным стремительным саблезубом. Персонажи других рас изучают этот ранг у учителя верховой езды своей расы. Другие стремительные саблезубы здесь стоят по 200 золотых.",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}, учитель верховой езды",

	-- Step 2: Your free swift saber
	["Your free swift saber"] = "Ваш бесплатный стремительный саблезуб",
	-- {npc:4730} Lelanai · {quest:99205} Swift as the Wind · {quest:99214} An Epic Ride
	["{npc:4730} takes {quest:99205} and offers {quest:99214}: talk to each armored saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward."] = "{npc:4730} принимает задание «{quest:99205}» и предлагает «{quest:99214}». Поговорите с каждым саблезубом в броне на площадке для верховой езды. Затем вернитесь туда, где вас ждёт {npc:4730}, и выберите в награду понравившегося саблезуба.",
	["pick your swift saber"] = "Выберите стремительного саблезуба",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "{spell:828} для других рас",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Этих саблезубов может купить любой персонаж Альянса, но для езды нужен ещё и навык {spell:828}. Только ночные эльфы получают его вместе с навыком {skill:762}. Остальных обучает {npc:4753}, но для этого нужно превознесение у фракции {faction:69} (см. гайд «Репутация в Дарнассе»). До тех пор не покупайте саблезуба для этого персонажа.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите окраску",
	-- {npc:4730} Lelanai
	["Your first swift saber is free through the quest above. {npc:4730} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "Первого стремительного саблезуба вы получите бесплатно за задание выше. {npc:4730} продаёт саблезубов других расцветок (в клиенте Forever — по 200 золотых). Покупайте только тех, кто вам нравится, или не покупайте вовсе.",
	-- {item:18766} Reins of the Swift Frostsaber
	["{item:18766}, 200g"] = "{item:18766}, 200з",
	-- {item:18767} Reins of the Swift Mistsaber
	["{item:18767}, 200g"] = "{item:18767}, 200з",
	-- {item:18902} Reins of the Swift Stormsaber
	["{item:18902}, 200g"] = "{item:18902}, 200з",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4730} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} продает другие окраски (по 200з в клиенте Forever). Купите любые или ни одной, если вам нравится полученный транспорт.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {zone:1457}. At 60 {npc:4753} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift saber for 200g at level 60."] = "{npc:4753} и саблезубы (хозяин: {npc:4730}) – на площадке для верховой езды ({area:1658}, {zone:1457}). На 60-м уровне {npc:4753} обучает навыку {skill:762} уровня подмастерья (1000з, по словам дизайнеров Blizzard); по данным Blizzard, обучение дает транспорт. В клиенте Forever каждый стремительный саблезуб стоит 200з на 60-м уровне.",
}
