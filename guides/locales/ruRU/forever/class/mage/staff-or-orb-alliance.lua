-- Russian (ruRU): the guide forever/class/mage/staff-or-orb-alliance (forever/class/mage/staff-or-orb-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:9514} Arcane Staff
	["Ley or {item:9514} or Orb (Alliance)"] = "Лей, {item:9514} или сфера (Альянс)",
	["A staff or an off-hand orb at 10 from your home town's mage trainer; Skyborne add a wand."] = "Посох или сфера для левой руки на 10-м уровне у учителя магов в родном городе; Небесные получают ещё и жезл.",

	-- Step 1: Anathamaas Aetherwind (Valanaar)
	-- {npc:252373} Anathamaas Aetherwind · {area:16638} Valanaar · {npc:256507} Belann Windwood
	["At 10 {npc:252373}, the {area:16638} mage trainer, sends you to {npc:256507}, the staff merchant a few steps away in the same town."] = "На 10-м уровне {npc:252373}, учитель магов в городе {area:16638}, направит вас к торговцу посохами. Это {npc:256507}, всего в нескольких шагах в том же городе.",

	-- Step 2: The Windstone Formations
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations"] = "Огромные ветрокамни",
	-- {area:16636} Falaath Village
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The bough lies on the ground among the Windstone Formations, the wind shrine on the rise west of Fillion's camp, south of {area:16636}. It does not sparkle, so look at the ground by the stones; there are two spots for it."] = "Ветвь лежит на земле среди камней ветра. Это святилище ветра на возвышенности к западу от лагеря Филлиона и к югу от поселения {area:16636}. Ветвь не мерцает: осмотрите землю у камней, она может лежать в одном из двух мест.",

	-- Step 3: Back to Belann Windwood
	-- {npc:256507} Belann Windwood
	["Back to {npc:256507}"] = "Вернитесь: {npc:256507}",
	-- {quest:1861} Mirror Lake · {npc:5497} Jennea Cannon · {zone:1453} Stormwind
	["{quest:1861} (the next steps) waits for you with {npc:5497} in {zone:1453}, at about 15."] = "Примерно на 15-м уровне вас ждёт задание {quest:1861}, описанное в следующих шагах. Его даёт {npc:5497} в городе {zone:1453}.",

	-- Step 4: Zaldimar Wefhellt (Goldshire)
	-- {npc:328} Zaldimar Wefhellt · {area:87} Goldshire · {npc:5497} Jennea Cannon · {zone:1453} Stormwind · {quest:1879} Speak with Bink · {area:131} Kharanos · {quest:1861} Mirror Lake · {npc:5144} Bink
	["At 10 {npc:328}, the {area:87} mage trainer, upstairs in the Lion's Pride Inn, sends you to {npc:5497} in {zone:1453}. Taking it shuts out {quest:1879}, the {area:131} trainer's errand; {quest:1861} and {npc:5144}'s Gizmonitor shut out each other, so you get one staff or orb."] = "На 10-м уровне поднимитесь на второй этаж таверны «Гордость льва» в посёлке {area:87}. Там {npc:328}, учитель магов, даст вам поручение: вас ждёт {npc:5497} в городе {zone:1453}. Если примете его, задание {quest:1879} от учителя в посёлке {area:131} станет недоступно. Задание {quest:1861} и поручение на гизмонитор, которое даёт {npc:5144}, исключают друг друга: вы получите только один предмет — посох или сферу.",

	-- Step 5: Magis Sparkmantle (Kharanos)
	-- {npc:1228} Magis Sparkmantle · {area:131} Kharanos · {area:2102} Thunderbrew Distillery · {npc:5144} Bink · {zone:1455} Ironforge · {quest:1860} Speak with Jennea · {area:87} Goldshire · {npc:5497} Jennea Cannon · {quest:1861} Mirror Lake · {npc:328} Zaldimar Wefhellt
	["At 10 {npc:1228}, the {area:131} mage trainer in the {area:2102}, sends you to {npc:5144} in {zone:1455}. Taking it shuts out {quest:1860}, the {area:87} trainer's errand; {npc:5144}'s Gizmonitor and {npc:5497}'s {quest:1861} shut out each other, so you get one staff or orb. (A Gnome who took {npc:328}'s quest in {area:87} instead follows the {quest:1861} steps; a Human who took this one, the Gizmonitor steps.)"] = "На 10-м уровне в посёлке {area:131} зайдите в заведение {area:2102}. Там {npc:1228}, учитель магов, даст вам поручение: вас ждёт {npc:5144} в городе {zone:1455}. Если примете его, задание {quest:1860} от учителя в посёлке {area:87} станет недоступно. Поручение на гизмонитор даёт {npc:5144}, а задание {quest:1861} — {npc:5497}. Они исключают друг друга: вы получите только один предмет — посох или сферу. (Если вы гном и вместо этого взяли задание, которое даёт {npc:328} в посёлке {area:87}, следуйте шагам для {quest:1861}. Если вы человек и взяли здешнее задание, следуйте шагам для гизмонитора.)",

	-- Step 6: Jennea Cannon
	-- {zone:1453} Stormwind · {object:2101} Mage Quarter · {npc:5497} Jennea Cannon · {item:7207} Jennea's Flask · {quest:1861} Mirror Lake
	["Follow the road north into {zone:1453} and west to the {object:2101}. {npc:5497} stands at the top of the Wizard's Sanctum, the tall violet tower: climb the spiral ramp and step into the portal near the top, which puts you beside her. She hands you {item:7207}. Skyborne mages take {quest:1861} from her when they first reach {zone:1453}, at about 15."] = "Идите по дороге на север в {zone:1453}, затем на запад в {object:2101}. {npc:5497} стоит наверху в Святилище Магов — высокой фиолетовой башне. Поднимитесь по спиральному пандусу и войдите в портал почти у вершины: вы окажетесь рядом с ней. Она даст вам предмет {item:7207}. Неборождённые маги принимают у неё задание {quest:1861}, когда впервые попадают в {zone:1453}, примерно на 15-м уровне.",

	-- Step 7: The Mirror Lake waterfall
	-- {quest:1861} Mirror Lake
	["The {quest:1861} waterfall"] = "Водопад: {quest:1861}",
	-- {zone:1453} Stormwind · {quest:1861} Mirror Lake · {item:7207} Jennea's Flask
	["Leave {zone:1453} by the main gate and head south-west to the waterfall that feeds {quest:1861}. Wade in under the falling water to the rock behind it and use {item:7207} there (a 5 second cast); it fails anywhere else. Level 10 Defias casters stand on the rocks either side of the falls and shoot from range: pull them one at a time or fill the flask from the water."] = "Покиньте город {zone:1453} через главные ворота и идите на юго-запад к водопаду, который питает {quest:1861}. Зайдите в воду и пройдите под струями к скале за ними. Там используйте предмет {item:7207} (5 секунд); в другом месте не получится. На скалах по обе стороны водопада стоят заклинатели Братства Справедливости 10-го уровня. Они атакуют издалека: выманивайте их по одному или наполните флягу, стоя в воде.",
	-- {item:7207} Jennea's Flask
	["{item:7207}, under the falls"] = "{item:7207} — под водопадом",

	-- Step 8: Back to Jennea Cannon
	-- {npc:5497} Jennea Cannon
	["Back to {npc:5497}"] = "Назад: {npc:5497}",
	["Back up the Wizard's Sanctum and through the portal. The orb is an off-hand for a one-hand weapon; the staff is a two-hander."] = "Снова поднимитесь в Святилище Магов и войдите в портал. Сферу берут в левую руку в пару к одноручному оружию, а посох — двуручный.",
	-- {npc:5497} Jennea Cannon · {item:7508} Ley Orb · {item:9513} Ley Staff
	["{npc:5497}: {item:7508} or {item:9513}"] = "{npc:5497}: {item:7508} или {item:9513}",

	-- Step 9: Bink
	-- {npc:5144} Bink · {object:32362} Mystic Ward · {zone:1455} Ironforge · {object:32386} Hall of Mysteries
	["{npc:5144} teaches mages in the {object:32362}, at the back of {zone:1455} past the {object:32386}."] = "{npc:5144} обучает магов в дальней части города {zone:1455}. Пройдите мимо зала {object:32386} в район {object:32362}.",

	-- Step 10: Bink's Toolbox
	-- {area:133} Gnomeregan
	-- plural, as words: Leper Gnomes = {npc:1211} Leper Gnome
	["Head west along the road to {area:133}. Just north of its entrance stand two huts; the toolbox is in the taller, eastern one, the hut with the lift: a small grey box on the ground floor, half under the table beside the lift. Leper Gnomes (level 8) guard the huts: pull them singly. There is only one toolbox and it takes 15 minutes to come back after someone opens it, so wait nearby if it is gone."] = "Идите по дороге на запад в сторону города {area:133}. Чуть севернее входа стоят две хижины. Вам нужна восточная: она выше, внутри есть подъёмник. На первом этаже рядом с подъёмником стоит небольшой серый ящик с инструментами, наполовину задвинутый под стол. Хижины охраняют прокажённые гномы 8-го уровня: выманивайте их по одному. Ящик всего один и появляется снова через 15 минут после того, как его открыли. Если его нет, подождите рядом.",

	-- Step 11: Back to Bink
	-- {npc:5144} Bink
	["Back to {npc:5144}"] = "Вернитесь: {npc:5144}",
	-- {npc:5144} Bink · {item:7507} Arcane Orb · {item:9514} Arcane Staff
	["{npc:5144}: {item:7507} or {item:9514}"] = "{npc:5144}: {item:7507} или {item:9514}",

	-- Step 12: Belann Windwood's wand (optional)
	-- {npc:256507} Belann Windwood
	["{npc:256507}'s wand (optional)"] = "{npc:256507}: жезл (необязательно)",
	-- {npc:256507} Belann Windwood · {area:16638} Valanaar · {zone:2521} Zephras Isle · {npc:252373} Anathamaas Aetherwind · {item:262668} Wind-Infused Bough · {area:16636} Falaath Village · {item:263430} Windbough Wand
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["{npc:256507}'s quest is open to Human and Gnome mages too, if you ever visit {area:16638} on {zone:2521}, the Skyborne home: {npc:252373}, the town's mage trainer, sends you to {npc:256507} next door, who wants a {item:262668} from the ground by the Windstone Formations south of {area:16636}, for the {item:263430}. It does not shut out the staff or the orb."] = "Людям и гномам, играющим магом, тоже доступно задание, которое даёт {npc:256507}. Если окажетесь на родине неборождённых ({zone:2521}), загляните в город {area:16638}. Местный учитель магов {npc:252373} направит вас по соседству: там вас ждёт {npc:256507}. Для задания нужен предмет {item:262668}: подберите его с земли у камней ветра к югу от поселения {area:16636}. Награда — {item:263430}. Задание не мешает получить посох или сферу.",
}
