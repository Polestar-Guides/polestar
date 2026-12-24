-- Russian (ruRU): the guide forever/collectibles/mounts/horde/skeletal-warhorse (forever/collectibles/mounts/horde/skeletal-warhorse.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Skeletal Warhorse"] = "Боевой конь-скелет",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "{skill:762} (подмастерье)",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity · {quest:99208} Swift as the Wind
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} to Undead for 1,000g (10% less at Honored with {faction:68}). Take {npc:4773}'s quest, {quest:99208}, as you train: it sends you to {npc:4731} for your free first skeletal warhorse. Other races train it at their own race's riding trainer. More skeletal warhorses cost 200g each here."] = "Вас ждёт {npc:4773} в поселении {area:159}, зона «{zone:1420}». Здесь же держит конюшню {npc:4731}. С 60-го уровня {npc:4773} обучает нежить навыку «{skill:762}» до ранга подмастерья за 1 000 золотых (скидка 10% за уважение у фракции «{faction:68}»). При обучении возьмите задание «{quest:99208}», которое даёт {npc:4773}. По заданию вам бесплатно выдаст первого боевого коня-скелета {npc:4731}. Персонажи других рас учатся у учителя верховой езды своей расы. Остальные боевые кони-скелеты стоят здесь по 200 золотых.",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, учитель верховой езды",

	-- Step 2: Your free skeletal warhorse
	["Your free skeletal warhorse"] = "Ваш бесплатный боевой конь-скелет",
	-- {npc:4731} Zachariah Post · {quest:99208} Swift as the Wind · {quest:99211} An Epic Ride
	["{npc:4731} takes {quest:99208} and offers {quest:99211}: talk to each armored skeletal horse at the stable, then go back to {npc:4731} and pick the one you like as your reward."] = "{npc:4731} принимает задание «{quest:99208}» и даёт следующее — «{quest:99211}». Поговорите с каждым конём-скелетом в доспехах у конюшни и вернитесь. {npc:4731} предложит выбрать в награду понравившегося коня.",
	["pick your skeletal warhorse"] = "Выберите боевого коня-скелета",

	-- Step 3: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "{spell:10906} для других рас",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "Купить этих коней-скелетов может любая раса Орды, но для езды нужен ещё и навык «{spell:10906}». Только нежить получает его вместе с навыком «{skill:762}». {npc:4773} обучает ему персонажей других рас, когда они достигнут превознесения у фракции «{faction:68}» (см. гайд «Репутация в Подгороде»). До тех пор не покупайте коня-скелета для этого персонажа.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите окраску",
	-- {npc:4731} Zachariah Post
	["Your first skeletal warhorse is free through the quest above. {npc:4731} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "Первого боевого коня-скелета вы получите бесплатно за задание выше. {npc:4731} продаёт боевых коней других мастей (в клиенте Forever — по 200 золотых). Покупайте только тех, кто вам нравится, или не покупайте вовсе.",
	-- {item:13334} Green Skeletal Warhorse
	["{item:13334}, 200g"] = "{item:13334}, 200з",
	-- {item:18791} Purple Skeletal Warhorse
	["{item:18791}, 200g"] = "{item:18791}, 200з",
	-- {npc:276793} Ochre Skeletal Warhorse · {quest:99211} An Epic Ride · {npc:4731} Zachariah Post
	-- plural, as words: Purple Skeletal Horses = {item:265840} Purple Skeletal Horse
	["{npc:276793} is one of the free choices on {quest:99211} above (whether {npc:4731} also sells it for 200g is not confirmed in the data yet). The new Forever level-40 Green, Dark and Purple Skeletal Horses have no known source yet."] = "{npc:276793} — одна из бесплатных наград на выбор за указанное выше задание «{quest:99211}». Пока данные не подтверждают, продаёт ли его также {npc:4731} за 200 золотых. Как получить новых для Forever зелёного, тёмного и лилового коней-скелетов 40-го уровня, пока неизвестно.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The new Forever Green, Dark and Purple Skeletal Horses and the {npc:265653} (level 60) have no known source yet."] = "У новых в Forever коней-скелетов (зеленого, темного и лилового) и у транспорта {npc:265653} (60-й уровень) источник пока неизвестен.",
	-- ["{npc:4731} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731} продает другие окраски (по 200з в клиенте Forever). Купите любые или ни одной, если вам нравится полученный транспорт.",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each skeletal warhorse for 200g at level 60."] = "{npc:4773} и конюшня (хозяин: {npc:4731}) – здесь: {area:159}, {zone:1420}. На 60-м уровне {npc:4773} обучает навыку {skill:762} уровня подмастерья (1000з, по словам дизайнеров Blizzard); по данным Blizzard, обучение дает транспорт. В клиенте Forever каждый боевой конь-скелет стоит 200з на 60-м уровне.",
}
