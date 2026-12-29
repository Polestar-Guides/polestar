-- Turkish (trTR): the guide forever/class/rogue/the-talisman-of-kazdor (forever/class/rogue/the-talisman-of-kazdor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:219343} Filcher's Cowl · {npc:6707} Fahrad · {area:978} Zul'Farrak
	["{item:219343} and experience from {npc:6707}'s solo {area:978} job (49-50), following C's earlier jobs."] = "{item:219343} ve C'nin önceki işlerinin devamı olan {npc:6707}'ın tek kişilik {area:978} işinden (49-50) XP.",

	-- Step 1: Prerequisite: The Eye of Bhossca
	-- {quest:78699} The Eye of Bhossca
	["Prerequisite: {quest:78699}"] = "Ön koşul: {quest:78699}",
	-- {npc:6707} Fahrad · {quest:78699} The Eye of Bhossca · {object:410369} Dead Drop · {area:204} Pyrewood Village
	["{npc:6707}'s job only unlocks after you finish {quest:78699} and hand in its payment at the {object:410369} near {area:204}. Open the \"{quest:78699}\" class guide first."] = "{npc:6707}'ın işi ancak {quest:78699} görevini bitirip ödemesini {area:204} yakınındaki {object:410369}'ta teslim edince açılır. Önce \"{quest:78699}\" sınıf rehberini aç.",
	-- {quest:78699} The Eye of Bhossca
	["Finish {quest:78699} first"] = "Önce {quest:78699} görevini bitir",

	-- Step 2: Fahrad at Ravenholdt Manor
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor
	["{npc:6707} at {area:3486}"] = "{area:3486}'daki {npc:6707}",
	-- {quest:80526} Fool Me Twice · {item:210183} Horn of Xelthos · {quest:78699} The Eye of Bhossca · {area:272} Tarren Mill · {area:271} Southshore · {area:3486} Ravenholdt Manor · {area:275} Durnholde Keep · {zone:1416} Alterac Mountains · {npc:6707} Fahrad
	["{quest:80526} opens after a letter arrives in a capital city's mailbox once you have finished C's earlier jobs (The {item:210183} and {quest:78699}): check a capital mailbox before making the trip. Horde fly to {area:272}, Alliance to {area:271}; the trail to {area:3486} starts behind the plateau north of {area:275} and climbs through a small tunnel into {zone:1416}. Do not attack anyone at the manor. {npc:6707} stands upstairs inside."] = "{quest:80526}, C'nin önceki işlerini (The {item:210183} ve {quest:78699}) bitirdikten sonra bir başkentin posta kutusuna mektup gelince açılır: yola çıkmadan önce bir başkent posta kutusuna bak. Horde {area:272}'e, Alliance {area:271}'a uçar; {area:3486} patikası {area:275}'in kuzeyindeki platonun arkasında başlar ve küçük bir tünelden {zone:1416}'a tırmanır. Malikânede kimseye saldırma. {npc:6707} içeride, üst kattadır.",
	-- {npc:6707} Fahrad
	["{npc:6707}, after the letter arrives in a capital mailbox"] = "{npc:6707}, mektup bir başkent posta kutusuna geldikten sonra",

	-- Step 3: Zul'Farrak: Talisman of Kazdor
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {area:976} Gadgetzan · {object:433596} Spellbound War Chest · {item:217609} Talisman of Kazdor · {item:5140} Flash Powder
	["{area:978} lies in north-western {zone:1446} (fly to {area:976} and ride north-west). This job must be completed alone, out of any group: stealth inside the dungeon to the {object:433596} and loot the {item:217609}. Bring Vanish and {item:5140} in case a pull goes wrong."] = "{area:978}, kuzeybatı {zone:1446}'tedir ({area:976}'a uç ve kuzeybatıya git). Bu iş hiçbir grupta olmadan, tek başına tamamlanmalıdır: zindanın içinde {object:433596}'e kadar gizlen ve {item:217609}'u al. Bir çekiş ters giderse diye yanında Vanish ve {item:5140} getir.",
	-- {item:217609} Talisman of Kazdor · {object:433596} Spellbound War Chest · {area:978} Zul'Farrak
	["{item:217609}, from the {object:433596} inside {area:978}"] = "{item:217609}, {area:978}'ın içindeki {object:433596}'ten",

	-- Step 4: Ravenholdt Manor: Best Laid Plans
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor · {item:217609} Talisman of Kazdor · {npc:6777} Zan Shivsproket · {item:217737} Modified Talisman
	["Return to {npc:6707} upstairs at {area:3486}, then carry the {item:217609} down to {npc:6777} in the basement. Zan hands you the {item:217737} for Caius' dead drop."] = "{area:3486}'un üst katındaki {npc:6707}'a dön, sonra {item:217609}'u bodrumdaki {npc:6777}'e indir. Zan, Caius'un gizli bırakma noktası için sana {item:217737}'ı verir.",
	-- {npc:6777} Zan Shivsproket
	["{npc:6777}, basement"] = "{npc:6777}, bodrum",

	-- Step 5: Caius' dead drop
	["Caius' dead drop"] = "Caius'un gizli bırakma noktası",
	-- {item:217737} Modified Talisman · {object:410369} Dead Drop · {area:204} Pyrewood Village · {zone:1421} Silverpine Forest · {area:236} Shadowfang Keep · {quest:80454} One Last Drop · {quest:80455} Biding Our Time
	["Take the {item:217737} to the {object:410369} chest near {area:204} in southern {zone:1421}, just south of {area:236}. Hand in {quest:80454} there, then take {quest:80455} from the same chest."] = "{item:217737}'ı {area:236}'in hemen güneyinde, güney {zone:1421}'taki {area:204} yakınında bulunan {object:410369} sandığına götür. {quest:80454} görevini orada teslim et, sonra aynı sandıktan {quest:80455} görevini al.",

	-- Step 6: Report to Fahrad
	-- {npc:6707} Fahrad
	["Report to {npc:6707}"] = "{npc:6707}'a rapor ver",
	-- {npc:6707} Fahrad · {area:3486} Ravenholdt Manor
	["Return to {npc:6707} upstairs at {area:3486} to finish the job and claim your reward."] = "İşi bitirip ödülünü almak için {area:3486}'un üst katındaki {npc:6707}'a dön.",
}
