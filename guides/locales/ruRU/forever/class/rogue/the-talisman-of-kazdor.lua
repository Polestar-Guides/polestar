-- Russian (ruRU): the guide forever/class/rogue/the-talisman-of-kazdor (forever/class/rogue/the-talisman-of-kazdor.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:219343} Filcher's Cowl · {npc:6707} Fahrad · {area:978} Zul'Farrak
	["{item:219343} and experience from {npc:6707}'s solo {area:978} job (49-50), following C's earlier jobs."] = "После предыдущих поручений C вас ждёт {npc:6707} с заданием для одиночного прохождения подземелья «{area:978}» (49–50). Награда: {item:219343} и опыт.",

	-- Step 1: Prerequisite: The Eye of Bhossca
	-- {quest:78699} The Eye of Bhossca
	["Prerequisite: {quest:78699}"] = "Требуется: {quest:78699}",
	-- {npc:6707} Fahrad · {quest:78699} The Eye of Bhossca · {object:410369} Dead Drop · {area:204} Pyrewood Village
	["{npc:6707}'s job only unlocks after you finish {quest:78699} and hand in its payment at the {object:410369} near {area:204}. Open the \"{quest:78699}\" class guide first."] = "{npc:6707} даст поручение, только когда вы выполните задание «{quest:78699}» и сдадите задание на оплату. Место сдачи — {object:410369}, рядом с ним — {area:204}. Сначала откройте классовый гайд «{quest:78699}».",
	-- {quest:78699} The Eye of Bhossca
	["Finish {quest:78699} first"] = "Сначала выполните задание «{quest:78699}»",

	-- Step 2: Fahrad at Ravenholdt Manor
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor
	["{npc:6707} at {area:3486}"] = "{npc:6707} — {area:3486}",
	-- {quest:80526} Fool Me Twice · {item:210183} Horn of Xelthos · {quest:78699} The Eye of Bhossca · {area:272} Tarren Mill · {area:271} Southshore · {area:3486} Ravenholdt Manor · {area:275} Durnholde Keep · {zone:1416} Alterac Mountains · {npc:6707} Fahrad
	["{quest:80526} opens after a letter arrives in a capital city's mailbox once you have finished C's earlier jobs (The {item:210183} and {quest:78699}): check a capital mailbox before making the trip. Horde fly to {area:272}, Alliance to {area:271}; the trail to {area:3486} starts behind the plateau north of {area:275} and climbs through a small tunnel into {zone:1416}. Do not attack anyone at the manor. {npc:6707} stands upstairs inside."] = "Когда вы выполните прежние поручения С. ({item:210183} и {quest:78699}), в столичный почтовый ящик придёт письмо. После этого откроется {quest:80526}. Проверьте почту в столице перед поездкой. Пункт полёта для Орды — {area:272}, для Альянса — {area:271}. Тропа к {area:3486} начинается за плато к северу от {area:275} и поднимается через небольшой туннель в зону {zone:1416}. В поместье ни на кого не нападайте. Внутри, на верхнем этаже, стоит {npc:6707}.",
	-- {npc:6707} Fahrad
	["{npc:6707}, after the letter arrives in a capital mailbox"] = "{npc:6707}, после доставки письма в столичный почтовый ящик",

	-- Step 3: Zul'Farrak: Talisman of Kazdor
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {area:976} Gadgetzan · {object:433596} Spellbound War Chest (no name in this language: may be words) · {item:217609} Talisman of Kazdor · {item:5140} Flash Powder
	["{area:978} lies in north-western {zone:1446} (fly to {area:976} and ride north-west). This job must be completed alone, out of any group: stealth inside the dungeon to the {object:433596} and loot the {item:217609}. Bring Vanish and {item:5140} in case a pull goes wrong."] = "{area:978} находится на северо-западе зоны {zone:1446}. Летите в город {area:976}, затем езжайте на северо-запад. Задание нужно выполнить в одиночку: выйдите из группы. В подземелье под скрытностью доберитесь до сундука {object:433596} и заберите {item:217609}. Держите наготове «Исчезновение» и {item:5140} на случай неудачного боя.",
	-- {item:217609} Talisman of Kazdor · {object:433596} Spellbound War Chest (no name in this language: may be words) · {area:978} Zul'Farrak
	["{item:217609}, from the {object:433596} inside {area:978}"] = "{item:217609} — в сундуке {object:433596} внутри подземелья {area:978}",

	-- Step 4: Ravenholdt Manor: Best Laid Plans
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor · {item:217609} Talisman of Kazdor · {npc:6777} Zan Shivsproket · {item:217737} Modified Talisman
	["Return to {npc:6707} upstairs at {area:3486}, then carry the {item:217609} down to {npc:6777} in the basement. Zan hands you the {item:217737} for Caius' dead drop."] = "Вернитесь в {area:3486}: наверху вас ждёт {npc:6707}. Затем отнесите {item:217609} в подвал, где находится {npc:6777}. Зан даст вам {item:217737} для тайника Кая.",
	-- {npc:6777} Zan Shivsproket
	["{npc:6777}, basement"] = "{npc:6777}, подвал",

	-- Step 5: Caius' dead drop
	["Caius' dead drop"] = "Тайник Кая",
	-- {item:217737} Modified Talisman · {object:410369} Dead Drop · {area:204} Pyrewood Village · {zone:1421} Silverpine Forest · {area:236} Shadowfang Keep · {quest:80454} One Last Drop · {quest:80455} Biding Our Time
	["Take the {item:217737} to the {object:410369} chest near {area:204} in southern {zone:1421}, just south of {area:236}. Hand in {quest:80454} there, then take {quest:80455} from the same chest."] = "Отнесите {item:217737} к сундуку {object:410369} на юге зоны {zone:1421}. Он стоит рядом с {area:204}, чуть южнее {area:236}. Сдайте там {quest:80454} и возьмите из того же сундука {quest:80455}.",

	-- Step 6: Report to Fahrad
	-- {npc:6707} Fahrad
	["Report to {npc:6707}"] = "Доложите о выполнении: вас ждёт {npc:6707}",
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor
	["Return to {npc:6707} upstairs at {area:3486} to finish the job and claim your reward."] = "Вернитесь в {area:3486}. Наверху вас ждёт {npc:6707}: завершите задание и заберите награду.",
}
