-- Russian (ruRU): the guide forever/collectibles/mounts/horde/swift-raptor (forever/collectibles/mounts/horde/swift-raptor.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Raptor"] = "Стремительный ящер",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762}: подмастерье",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:99201} Swift as the Wind
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} to Trolls for 1,000g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:99201}, as you train: it sends you to {npc:7952} for your free first swift raptor. Other races train it at their own race's riding trainer. More swift raptors cost 200g each here."] = "На побережье зоны «{zone:1411}» находится {area:367}. Здесь вас ждёт {npc:7953}, а {npc:7952} держит ящеров. С 60-го уровня {npc:7953} обучает троллей навыку «{skill:762}» до ранга подмастерья за 1 000 золотых (скидка 10% за уважение у фракции «{faction:530}»). При обучении возьмите задание «{quest:99201}», которое даёт {npc:7953}. По заданию вам бесплатно выдаст первого стремительного ящера {npc:7952}. Персонажи других рас учатся у учителя верховой езды своей расы. Остальные стремительные ящеры стоят здесь по 200 золотых.",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, учитель верховой езды",

	-- Step 2: Your free swift raptor
	["Your free swift raptor"] = "Ваш бесплатный стремительный ящер",
	-- {npc:7952} Zjolnir · {quest:99201} Swift as the Wind · {quest:99218} An Epic Ride
	["{npc:7952} takes {quest:99201} and offers {quest:99218}: talk to each armored raptor beside him, then go back to {npc:7952} and pick the one you like as your reward."] = "{npc:7952} принимает {quest:99201} и даёт {quest:99218}. Поговорите с каждым ящером в доспехах рядом с ним, затем вернитесь туда, где стоит {npc:7952}, и выберите в награду понравившегося ящера.",
	["pick your swift raptor"] = "Выберите стремительного ящера",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "{spell:10861} для других рас",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "Купить этих ящеров может любая раса Орды, но для езды нужен ещё и навык «{spell:10861}». Только тролли получают его вместе с навыком «{skill:762}». {npc:7953} обучает ему персонажей других рас, когда они достигнут превознесения у фракции «{faction:530}» (см. гайд по репутации с племенем Чёрного Копья). До тех пор не покупайте ящера для этого персонажа.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите цвет",
	-- {npc:7952} Zjolnir
	["Your first swift raptor is free through the quest above. {npc:7952} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "За задание выше вы бесплатно получите первого стремительного ящера. {npc:7952} продаёт ящеров других расцветок (в клиенте Forever — по 200 золотых). Покупайте только тех, которые вам нравятся, или не покупайте вовсе.",
	-- {item:18788} Swift Blue Raptor
	["{item:18788}, 200g"] = "{item:18788}, 200 з.",
	-- {item:18789} Swift Olive Raptor
	["{item:18789}, 200g"] = "{item:18789}, 200 з.",
	-- {item:18790} Swift Orange Raptor
	["{item:18790}, 200g"] = "{item:18790}, 200 з.",
	-- {item:46102} Whistle of the Venomhide Ravasaur
	["{item:46102} (level 60) is in the Forever client, but its source is not known yet."] = "{item:46102} (60-й уровень) есть в клиенте Forever, но откуда он берется, пока неизвестно.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} продает другие цвета (по 200 з. в клиенте Forever). Купите какие хотите или ни одного, если выданный вам ящер вам нравится.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift raptor for 200g at level 60."] = "{npc:7953} и ящеры NPC {npc:7952} находятся здесь: {area:367}, на побережье зоны {zone:1411}. На 60-м уровне {npc:7953} обучает навыку {skill:762} (подмастерье; 1000 з. по замыслу разработчиков Blizzard); по словам Blizzard, при изучении верховой езды выдается средство передвижения. Клиент Forever продает каждого стремительного ящера за 200 з. на 60-м уровне.",
}
