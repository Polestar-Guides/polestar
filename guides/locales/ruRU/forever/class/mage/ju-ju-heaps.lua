-- Russian (ruRU): the guide forever/class/mage/ju-ju-heaps (forever/class/mage/ju-ju-heaps.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:9514} Arcane Staff
	["Ley or {item:9514} or Orb (Horde)"] = "Лей, {item:9514} или сфера (Орда)",
	-- {area:368} Echo Isles
	["A staff or an off-hand orb at 10: Orcs and Trolls on the {area:368}, the Undead at a Tirisfal farm."] = "Посох или сфера для левой руки на 10-м уровне: орки и тролли — здесь: {area:368}, нежить — на ферме в Тирисфале.",

	-- Step 1: Un'thuwa
	["Un'thuwa"] = "Ун'Тува",
	-- {area:367} Sen'jin Village · {zone:1411} Durotar · {area:362} Razor Hill · {zone:1454} Orgrimmar · {quest:1883} Speak with Un'thuwa · {npc:7311} Uthel'nay · {object:172961} Valley of Spirits · {quest:1884} Ju-Ju Heaps · {zone:1458} Undercity · {area:165} Balnir Farmstead
	["Un'thuwa, the troll mage trainer, stands in {area:367} on the {zone:1411} coast south of {area:362}. Orcs coming from {zone:1454} can take {quest:1883} from {npc:7311} in the {object:172961} first; it is only a pointer and Un'thuwa gives {quest:1884} without it. Taking it shuts out the {zone:1458}'s {area:165}."] = "Ун'Тува, тролль — учитель магов, стоит в деревне {area:367} на побережье зоны {zone:1411}, к югу от поселения {area:362}. Орки, идущие из города {zone:1454}, могут сначала взять задание «{quest:1883}»: его даёт {npc:7311} в районе {object:172961}. Это лишь направление: Ун'Тува даёт задание «{quest:1884}» и без него. Если возьмёте направление, вариант «{zone:1458} — {area:165}» станет недоступен.",

	-- Step 2: Cain Firesong (Brill)
	-- {npc:2128} Cain Firesong · {area:159} Brill · {area:2119} Gallows' End Tavern · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity · {quest:1884} Ju-Ju Heaps · {quest:1883} Speak with Un'thuwa · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {area:368} Echo Isles
	["At 10 {npc:2128}, the {area:159} mage trainer upstairs in the {area:2119}, sends you to {npc:4568} in the {zone:1458}. Taking it shuts out {quest:1884}; if {quest:1883} (from {zone:1454} or {zone:1456}) is in your log, abandon it first or {npc:2128} cannot give you this one. (A Troll who took this one in {area:159} follows the Balnir steps; an Undead who took {quest:1884} in Sen'jin, the {area:368} steps.)"] = "На 10-м уровне {npc:2128}, учитель магов (локация: {area:159}) на втором этаже таверны {area:2119}, отправит вас к NPC {npc:4568} (зона: {zone:1458}). Взяв это задание, вы закроете себе задание {quest:1884}; если в журнале заданий есть {quest:1883} (из зоны {zone:1454} или {zone:1456}), сначала откажитесь от него, иначе {npc:2128} не даст вам это задание. (Тролль, взявший это задание здесь: {area:159}, следует шагам про Балнир; нежить, взявшая {quest:1884} в Сен'джине, — шагам про {area:368}.)",

	-- Step 3: The Ju-Ju Heaps
	-- {quest:1884} Ju-Ju Heaps
	["The {quest:1884}"] = "{quest:1884}",
	-- plural, as words: Voodoo Trolls = {npc:3206} Voodoo Troll
	["Wade across the shallows south-east of Sen'jin to the main Echo Isle, where Zalazane (level 10) holds his camp with Hexed and Voodoo Trolls (level 8). The heaps you can click are the skull piles inside the raised huts around his camp, one hut holding two, more in the huts to the north; the skulls lying on the ground outside cannot be clicked. Destroy four. There are seven and each comes back 30 seconds after it is destroyed."] = "К юго-востоку от деревни Сен'джин перейдите мелководье вброд на главный из островов Эха. Там разбил лагерь Залазал (10-й уровень) с проклятыми троллями и троллями вуду (8-й уровень). Нажимайте на груды черепов в хижинах на сваях вокруг лагеря. В одной хижине две груды, ещё несколько — в хижинах севернее. На черепа, лежащие снаружи на земле, нажать нельзя. Уничтожьте четыре груды. Всего их семь, и каждая появляется снова через 30 секунд после уничтожения.",
	-- {object:102986} Ju-Ju Heap
	["{object:102986}, four of them"] = "{object:102986} — уничтожьте четыре",

	-- Step 4: Back to Un'thuwa
	["Back to Un'thuwa"] = "Назад к Ун'Туве",
	["The orb is an off-hand for a one-hand weapon; the staff is a two-hander."] = "Сферу держат в левой руке в паре с одноручным оружием, а посох — двуручный.",
	-- {item:7508} Ley Orb · {item:9513} Ley Staff
	["Un'thuwa: {item:7508} or {item:9513}"] = "Ун'Тува: {item:7508} или {item:9513}",

	-- Step 5: Anastasia Hartwell
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {zone:1458} Undercity · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and take the lift down into the {zone:1458}. Anastasia stands in the {object:36082}, the north-east ring of the city."] = "Отправная точка — {area:159}. Идите на юг до локации {area:153} и спуститесь на подъёмнике в город {zone:1458}. Анастасия стоит в северо-восточном кольце города — это {object:36082}.",

	-- Step 6: The Balnir Farmstead
	-- {quest:1882} The Balnir Farmstead · {area:159} Brill · {area:152} Bulwark · {skill:182} Herbalism
	["{quest:1882} lies south-east of {area:159}, south of the road east to the {area:152}. The snapdragons grow in the farm's garden and look more like bushes than flowers; any of them will do and you need no {skill:182}. They come back within seconds."] = "Для задания «{quest:1882}» отправляйтесь на юго-восток от поселения {area:159}. Ферма находится южнее дороги, которая ведёт на восток к укреплению {area:152}. Львиный зев растёт в саду на ферме и больше похож на кусты, чем на цветы. Подойдёт любой куст, навык «{skill:182}» не нужен. Кусты появляются снова за считаные секунды.",

	-- Step 7: Back to Anastasia
	["Back to Anastasia"] = "Вернитесь к Анастасии",
	-- {npc:4568} Anastasia Hartwell · {item:7507} Arcane Orb · {item:9514} Arcane Staff
	["{npc:4568}: {item:7507} or {item:9514}"] = "{npc:4568}: {item:7507} или {item:9514}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A staff or an orb at 10 for Horde mages, worth a short trip back to the {area:368}."] = "Посох или сфера на 10-м уровне для магов Орды; стоит ненадолго вернуться сюда: {area:368}.",
	-- ["Un'thuwa stands in {area:367}, on the {zone:1411} coast south of {area:362}."] = "Ун'Тува стоит здесь: {area:367}, на побережье зоны {zone:1411} к югу от места {area:362}.",
	-- ["Wade across to the {area:368}, south-east of Sen'jin. Zalazane placed the heaps among his huts on the main isle: click a heap to destroy it."] = "Перейдите вброд. Цель: {area:368}, к юго-востоку от деревни Сен'джин. Залазан разложил кучи среди своих хижин на главном острове: щелкните по куче, чтобы уничтожить ее.",
}
