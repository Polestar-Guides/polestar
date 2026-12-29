-- Russian (ruRU): the guide forever/collectibles/mounts/horde/swift-wolf (forever/collectibles/mounts/horde/swift-wolf.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Wolf"] = "Стремительный волк",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} (Подмастерье)",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:99204} Swift as the Wind
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:99204}, as you train: it sends you to {npc:3362} for your free first swift wolf. Other races train it at their own race's riding trainer. More swift wolves cost 200g each here."] = "Город — {faction:76}, район — {object:172958}. Здесь вас ждёт {npc:4752}, а рядом находится волчатник, которым заведует {npc:3362}. На 60-м уровне {npc:4752} обучает орков навыку «{skill:762}» до ранга «Подмастерье» за 1 000 золотых (скидка 10% за уважение фракции «{faction:76}»). При обучении возьмите задание {quest:99204}, которое даёт {npc:4752}. По нему вас ждёт {npc:3362}: у него вы бесплатно получите первого стремительного волка. Представители других рас осваивают этот ранг у учителя верховой езды своей расы. Остальные стремительные волки здесь стоят по 200 золотых.",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752} – учитель верховой езды",

	-- Step 2: Your free swift wolf
	["Your free swift wolf"] = "Ваш бесплатный стремительный волк",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:99204} Swift as the Wind · {quest:99215} An Epic Ride
	["{npc:3362} takes {quest:99204} and offers {quest:99215}: talk to each armored wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward."] = "{npc:3362} принимает {quest:99204} и даёт {quest:99215}. Поговорите с каждым волком в доспехах в волчатнике, затем вернитесь туда, где стоит {npc:3362}, и выберите в награду понравившегося волка.",
	["pick your swift wolf"] = "Выберите стремительного волка",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "{spell:825} для других рас",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "Купить этих волков может представитель любой расы Орды, но для езды нужен ещё и навык «{spell:825}». Вместе с навыком «{skill:762}» его получают только орки. {npc:4752} обучает ему представителей других рас, когда они достигнут превознесения у фракции «{faction:76}» (см. гайд «Отношение Оргриммара»). До тех пор не покупайте волка для этого персонажа.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите окрас",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first swift wolf is free through the quest above. {npc:3362} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "За задание выше вы бесплатно получите первого стремительного волка. {npc:3362} продаёт волков других расцветок (в клиенте Forever — по 200 золотых). Покупайте только тех, которые вам нравятся, или не покупайте вовсе.",
	-- {item:18796} Horn of the Swift Brown Wolf
	["{item:18796}, 200g"] = "{item:18796}, 200 з",
	-- {item:18797} Horn of the Swift Timber Wolf
	["{item:18797}, 200g"] = "{item:18797}, 200 з",
	-- {item:18798} Horn of the Swift Gray Wolf
	["{item:18798}, 200g"] = "{item:18798}, 200 з",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362} продает другие окрасы (по 200 з в клиенте Forever). Купите любые или ни одного, если вам нравится полученный транспорт.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift wolf for 200g at level 60."] = "{npc:4752} и псарня ({npc:3362}) – здесь: {zone:1454}, {object:172958}. На 60-м уровне {npc:4752} обучает навыку {skill:762} (Подмастерье; 1000 з по словам разработчиков Blizzard); по словам Blizzard, при обучении вы получаете транспорт. В клиенте Forever каждый стремительный волк стоит 200 з на 60-м уровне.",
}
