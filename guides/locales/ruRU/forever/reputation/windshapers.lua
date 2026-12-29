-- Russian (ruRU): the guide forever/reputation/windshapers (forever/reputation/windshapers.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Windshapers Reputation"] = "Репутация у Ваятелей ветра",
	-- {npc:276171} Oura Stormspinner · {area:17045} Skywatcher Plateau · {zone:2521} Zephras Isle
	["Cloth donations at {npc:276171} on {area:17045} and the optional {zone:2521} quest hubs, all paying full reputation at any level in Forever."] = "Ткань принимает {npc:276171} (место: {area:17045}). По желанию выполняйте задания в зоне {zone:2521}. На Forever за всё это дают полную репутацию на любом уровне.",
	-- {faction:2778} Windshapers
	["Exalted with the {faction:2778} (Horde Skyborne faction)"] = "Превознесение у фракции {faction:2778} (фракция небеснорождённых Орды)",
	-- {faction:2778} Windshapers · {zone:2521} Zephras Isle
	["About 2,500 {faction:2778} reputation from optional {zone:2521} quests (open to all Horde races)"] = "Около 2500 репутации у фракции {faction:2778} за необязательные задания в зоне {zone:2521} (для всех рас Орды)",

	-- Step 1: Oura Stormspinner, the cloth quartermaster
	-- {npc:276171} Oura Stormspinner
	["{npc:276171}, the cloth quartermaster"] = "{npc:276171} — интендант по сбору ткани",
	-- {npc:276171} Oura Stormspinner · {faction:2778} Windshapers · {area:17045} Skywatcher Plateau · {zone:1412} Mulgore · {zone:1456} Thunder Bluff · {item:14047} Runecloth · {zone:1454} Orgrimmar · {zone:1458} Undercity · {zone:2521} Zephras Isle
	["{npc:276171} takes cloth for the {faction:2778}; she stands on {area:17045} in northern {zone:1412}, north-west of {zone:1456}. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, Additional Runecloth pays 50 for every 20 {item:14047}, as often as you like. The Auction House is the quickest source of cloth. {faction:2778} is not linked to the four classic Horde cities, so {zone:1454}, {zone:1456}, {zone:1458} and Darkspear gains do not spill over to it. Forever pays low-level quests in full at any level, so the optional {zone:2521} hubs after Wool pay full reputation whenever you visit (about 2,500 reputation in all), followed by Silk, Mageweave, {item:14047} and Additional Runecloth to Exalted. Legacy Diplomat adds up to 10% to every gain."] = "{npc:276171} принимает ткань для фракции {faction:2778}. Её место — {area:17045}, на севере зоны {zone:1412}, к северо-западу от города {zone:1456}. За первую сдачу каждого вида ткани дают по 150 репутации: нужны шерсть, шёлк, магическая ткань и {item:14047}, по 60 шт. После первой сдачи ткани {item:14047} откроется задание «Больше рунной ткани»: по 50 репутации за каждые 20 шт. ({item:14047}), без ограничений. Быстрее всего купить ткань на аукционе. Фракция {faction:2778} не связана с четырьмя классическими столичными фракциями Орды: репутация с городами {zone:1454}, {zone:1456}, {zone:1458} и с троллями Чёрного Копья на неё не распространяется. На Forever за низкоуровневые задания дают полную репутацию на любом уровне. После сдачи шерсти по желанию выполните задания в зоне {zone:2521}: когда бы вы туда ни пришли, получите около 2500 репутации за все задания. Затем сдайте шёлк, магическую ткань и {item:14047} и повторяйте «Больше рунной ткани» до превознесения. Бонус наследия «Дипломат» увеличивает каждый прирост репутации максимум на 10%.",
	-- {item:2592} Wool Cloth · {zone:1440} Ashenvale · {zone:1413} Barrens · {area:287} Hillsbrad
	["{item:2592}: Thistlefur furbolgs in {zone:1440}, or humanoids in the {zone:1413} and {area:287}"] = "{item:2592}: фурболги из племени Колючего Меха (зона: {zone:1440}) или гуманоиды (зоны: {zone:1413} и {area:287})",

	-- Step 2: Skyboat from Thunder Bluff (optional Zephras Isle hubs)
	-- {zone:1456} Thunder Bluff · {zone:2521} Zephras Isle
	["Skyboat from {zone:1456} (optional {zone:2521} hubs)"] = "Воздушный корабль из города {zone:1456} (необязательные задания в зоне {zone:2521})",
	-- {zone:2521} Zephras Isle · {faction:2778} Windshapers · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["Optional: {zone:2521} is the Skyborne starting island, open to every Horde race, and its quests pay about 2,500 {faction:2778} reputation in full at any level. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Skip this step and the hubs below if you prefer to climb with cloth alone."] = "По желанию: {zone:2521} — стартовый остров небеснорождённых, доступный всем расам Орды. За его задания дают около 2500 репутации у фракции {faction:2778} без снижения на любом уровне. Воздушный корабль отходит примерно каждые пять минут от скал к югу от плато ({area:17045}) и к северу от города {zone:1456}. Если хотите набирать репутацию только тканью, пропустите этот шаг и следующие блоки заданий.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "Воздушный корабль: пункт назначения — {zone:2521}",

	-- Step 3: Thendal Grove
	-- {zone:2521} Zephras Isle · {faction:2778} Windshapers · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker · {npc:251368} Elatrell Featherlight
	["Optional: the north end of {zone:2521}, about 550 {faction:2778} reputation in 25 minutes. {npc:251362}, {npc:251361} and {npc:251368} stand in the grove. Forever pays these low-level quests in full at any level. Skip this step to skip the hub."] = "По желанию: северная оконечность зоны {zone:2521}. За 25 минут здесь можно получить около 550 репутации у фракции {faction:2778}. В роще стоят {npc:251362}, {npc:251361} и {npc:251368}. На Forever за эти низкоуровневые задания дают полную репутацию на любом уровне. Пропустите этот шаг, если не хотите выполнять задания в роще.",
	-- {npc:257554} Halaan Hawk-Eye
	["{npc:257554}, top of the watchtower: +10"] = "{npc:257554}, наверху сторожевой башни: +10",
	-- {npc:257554} Halaan Hawk-Eye
	["Listen to {npc:257554}"] = "Выслушайте {npc:257554}",

	-- Step 4: Thendal Grove: meadow and windstones
	-- {area:16622} Thendal Grove
	["{area:16622}: meadow and windstones"] = "{area:16622}: луг и камни ветра",
	-- {npc:250873} Juvenile Vuldren · {npc:249363} Yala Windwatcher · {npc:251143} Roiling Winds
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:250873} and Pesky Cirrusflies roam south-east of the grove; {npc:249363} stands east of it, with {npc:251143} and Al'Aketh Converts just north of her."] = "К юго-востоку от рощи бродят {npc:250873} и назойливые перистые мушки. К востоку от рощи стоит {npc:249363}, а чуть севернее неё — {npc:251143} и новообращённые Аль'Акета.",
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones, south of the grove"] = "Необработанные камни ветра к югу от рощи",

	-- Step 5: Thendal Grove: the Ursera den and Hanaa Nightwind
	-- {area:16622} Thendal Grove · {npc:252095} Hanaa Nightwind
	["{area:16622}: the Ursera den and {npc:252095}"] = "{area:16622}: логово урсер и {npc:252095}",
	-- {npc:251115} Urs'anah · {npc:252095} Hanaa Nightwind · {area:16624} Shen'dar Village
	["The Ursera den lies west of the grove; {npc:251115} waits at the back. {npc:252095} camps south-west on the road to {area:16624}, with the Al'Aketh thugs just beyond her."] = "Логово урсер находится к западу от рощи. В глубине вас ждёт {npc:251115}. К юго-западу от рощи, на дороге в сторону {area:16624}, разбила лагерь {npc:252095}. Чуть дальше — головорезы Аль'Акета.",
	-- {npc:251523} Constable Aonda · {area:16624} Shen'dar Village
	["to {npc:251523} in {area:16624}"] = "Отправляйтесь к NPC {npc:251523}. Место: {area:16624}.",

	-- Step 7: Shen'dar Village
	-- {zone:2521} Zephras Isle · {faction:2778} Windshapers · {npc:251523} Constable Aonda · {npc:251902} Illaya Amberwind · {area:16624} Shen'dar Village
	["Optional: central {zone:2521}, about 850 {faction:2778} reputation in 30 minutes. {npc:251523} and {npc:251902} stand in the middle of {area:16624}. Forever pays these quests in full at any level. Skip this step to skip the hub."] = "По желанию: центральная часть зоны {zone:2521}. За 30 минут здесь можно получить около 850 репутации у фракции {faction:2778}. {npc:251523} и {npc:251902} стоят в центре деревни ({area:16624}). На Forever за эти задания дают полную репутацию на любом уровне. Пропустите этот шаг, если не хотите выполнять задания в деревне.",
	-- {quest:93318} WANTED: Vulgara the Insatiable
	["Bounty Board: {quest:93318}, +50"] = "Доска объявлений о розыске: {quest:93318}, +50",

	-- Step 8: Shen'dar Highlands: bandits and wildlife
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: bandits and wildlife"] = "{area:16623}: бандиты и дикие звери",
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw · High Order Apprentices = {npc:257521} High Order Apprentice · Highlands Bandits = {npc:251918} Highlands Bandit
	["Galestriders and Prideclaws roam around the village; High Order Apprentices and Highlands Bandits camp north-east of it (Badwind Bennic at the far end)."] = "Вокруг деревни бродят буреногы и гордокогти. К северо-востоку от неё разбили лагерь ученики Высшего ордена и бандиты нагорья. Бенник Злой Ветер — в дальнем конце лагеря.",

	-- Step 9: Falaath Village and the Western Watch
	-- {quest:92529} Falaath Village
	["{quest:92529} and the Western Watch"] = "{quest:92529} и Западный дозор",
	-- {npc:257065} Missionary Jasaan · {quest:92529} Falaath Village · {npc:252155} Peacekeeper Vaaniel
	["{npc:257065} waits at the edge of {quest:92529}, south of Shen'dar; {npc:252155} holds the watchtower south-west of it. Hippogryph nests sit on the western cliffs."] = "{npc:257065} ждёт на окраине деревни ({quest:92529}), к югу от Шен'дара. Сторожевую башню к юго-западу от деревни охраняет {npc:252155}. Гнёзда гиппогрифов ищите на западных скалах.",
	["Search the wardrobe"] = "Обыщите шкаф",
	-- {item:257942} Vulgara's Head
	["{item:257942}, south of village"] = "{item:257942} — к югу от деревни",

	-- Step 10: Shen'dar Village: hand in and Fendaal
	-- {area:16624} Shen'dar Village
	["{area:16624}: hand in and Fendaal"] = "{area:16624}: сдача заданий и Фендаал",
	-- {area:16624} Shen'dar Village · {npc:273017} Fendaal Windstone · {area:16638} Valanaar
	["Hand everything in at {area:16624}, then meet {npc:273017} on the road south-east to {area:16638}."] = "{area:16624}: сдайте здесь все задания, затем идите по юго-восточной дороге в сторону города {area:16638}. На дороге вас ждёт {npc:273017}.",

	-- Step 11: Valanaar: Shen'dar hand-ins
	-- {area:16638} Valanaar
	["{area:16638}: Shen'dar hand-ins"] = "{area:16638}: сдача заданий из Шен'дара",
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}, наверху",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}, наверху",

	-- Step 12: Valanaar and the Windshapers chain
	-- {area:16638} Valanaar · {faction:2778} Windshapers
	["{area:16638} and the {faction:2778} chain"] = "{area:16638} и цепочка заданий фракции {faction:2778}",
	-- {area:16638} Valanaar · {area:16626} Gustberry Lowlands · {area:16629} Shrine of Akir · {faction:2778} Windshapers · {area:16624} Shen'dar Village · {quest:92579} To Valanaar
	["Optional: {area:16638}, the {area:16626} and the {area:16629}, about 1,150 {faction:2778} reputation in 35 minutes. Continues from {area:16624}'s {quest:92579} (92579). Skip this step to skip the hub."] = "По желанию: {area:16638}, {area:16626} и {area:16629}. За 35 минут здесь можно получить около 1150 репутации у фракции {faction:2778}. Это продолжение задания {quest:92579} (92579), взятого в локации {area:16624}. Пропустите этот шаг, если не хотите выполнять местные задания.",
	-- {npc:251968} Ayessa Dawnsinger
	["talk to {npc:251968}"] = "поговорите с персонажем {npc:251968}",

	-- Step 13: The Broken Construct and Belathaan Brightwish
	-- {quest:93735} The Broken Construct · {npc:256247} Belathaan Brightwish
	["{quest:93735} and {npc:256247}"] = "{quest:93735} и {npc:256247}",
	-- {npc:256083} Riaani Nightwind · {area:16638} Valanaar · {item:260880} Air Construct Core · {item:260881} Crystallized Lightning · {item:260883} Enchanted Gyrozephyr · {area:16625} Windsong Lake · {npc:256247} Belathaan Brightwish
	["{npc:256083} stands north-west of {area:16638}: collect the {item:260880} in the lowlands, {item:260881} in the cave north-west of {npc:256083} and the {item:260883} underwater near {area:16625}. {npc:256247} waits on the road north of {area:16638}."] = "{npc:256083} стоит к северо-западу от поселения {area:16638}. Соберите три предмета: {item:260880} — в низинах, {item:260881} — в пещере к северо-западу от места, где стоит {npc:256083}, а {item:260883} — под водой у озера ({area:16625}). {npc:256247} ждёт на дороге к северу от поселения {area:16638}.",
	-- {npc:256083} Riaani Nightwind
	["Listen to {npc:256083}"] = "Выслушайте персонажа {npc:256083}",

	-- Step 14: Eastern Watchtower and the Turncoat
	["Eastern Watchtower and the Turncoat"] = "Восточная сторожевая башня и перебежчик",
	-- {npc:252378} Yorana Windyreed · {area:16638} Valanaar · {npc:273017} Fendaal Windstone
	["{npc:252378} holds the watchtower north of {area:16638}; the Al'Aketh camp sits just west of it. The dead cultist lies in the secluded house north-west of {area:16638}, just past {npc:273017}."] = "К северу от города {area:16638} сторожевую башню охраняет {npc:252378}. Чуть западнее башни расположен лагерь Аль'Акета. К северо-западу от города {area:16638} стоит уединённый дом, в нём лежит мёртвый культист. Ориентир — {npc:273017}, дом сразу за ним.",
	["Windstone Charms"] = "Обереги из камня ветра",
	["Search the dead cultist"] = "Обыщите мертвого культиста",

	-- Step 15: Desperate Times and the Shrine of Akir
	-- {quest:92640} Desperate Times · {area:16629} Shrine of Akir
	["{quest:92640} and the {area:16629}"] = "{quest:92640} и {area:16629}",
	-- {quest:92640} Desperate Times · {npc:251968} Ayessa Dawnsinger · {npc:252475} Elaadrin Evengale · {area:16625} Windsong Lake · {quest:93736} Unwelcome Spirits · {area:16630} Rohashi Spires
	-- plural, as words: Wind Hollows = {npc:251676} Wind Hollow · Wind Hollow Essences = {item:262357} Wind Hollow Essence
	["For {quest:92640}, speak to both {npc:251968} and {npc:252475} ({npc:252475}'s name is red, but he still speaks with you). Wind Hollows east of {area:16625} drop the Wind Hollow Essences for {quest:93736}. Take the Portal to {area:16630} inside the inner sanctum to confront Lorthuna."] = "Для задания «{quest:92640}» поговорите с обоими NPC: {npc:251968} и {npc:252475}. У второго NPC ({npc:252475}) имя красное, но он всё равно с вами поговорит. Для задания «{quest:93736}» соберите сущности ветряных мертвней: они выпадают с ветряных мертвней к востоку от локации «{area:16625}». Во внутреннем святилище пройдите через портал в локацию «{area:16630}», чтобы сразиться с Лортуной.",
	["Meet Valennia at the gate"] = "Встретьтесь с Валеннией у ворот",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, inside the sanctum"] = "{npc:252383}, внутри святилища",
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "",
	-- {npc:251968} Ayessa Dawnsinger · {area:16638} Valanaar
	["{npc:251968}, back in {area:16638}"] = "{npc:251968}, снова в локации «{area:16638}»",

	-- Step 16: A Donation of Silk
	-- {npc:276171} Oura Stormspinner · {area:17045} Skywatcher Plateau · {zone:1412} Mulgore · {area:16638} Valanaar · {zone:2521} Zephras Isle · {item:4306} Silk Cloth · {area:287} Hillsbrad · {zone:1440} Ashenvale
	["Return to {npc:276171} on {area:17045} in northern {zone:1412} (take the skycutter from the south-west dock in {area:16638} if you are on {zone:2521}). {item:4306} drops from humanoids level 23 to 40: Syndicate in {area:287} and Alterac, Stranglethorn's trolls, Dustwallow and {zone:1440} humanoids."] = "Вернитесь в локацию «{area:17045}» на севере зоны {zone:1412}: там вас ждёт {npc:276171}. Если вы в зоне {zone:2521}, сядьте на небесный катер у юго-западного причала в локации «{area:16638}». {item:4306} выпадает с гуманоидов 23–40-го уровня: членов Синдиката в районе {area:287} и в Альтераке, троллей Тернистой долины, а также гуманоидов Пылевых топей и зоны {zone:1440}.",

	-- Step 17: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {zone:1448} Felwood · {zone:1446} Tanaris · {zone:1444} Feralas
	["{item:4338} drops from humanoids level 35 to 50: Jadefire satyrs in southern {zone:1448}, Dunemaul ogres in {zone:1446}, Gordunni ogres in {zone:1444}."] = "{item:4338} выпадает с гуманоидов 35–50-го уровня: сатиров Нефритового Пламени на юге зоны {zone:1448}, огров из клана Песчаного Молота в зоне {zone:1446} и огров из клана Гордунни в зоне {zone:1444}.",

	-- Step 18: A Donation of Runecloth
	["A Donation of Runecloth"] = "Пожертвование рунной ткани",
	-- {item:14047} Runecloth · {area:2577} Dire Maul · {zone:1451} Silithus
	["{item:14047} drops from humanoids level 50 and up: Scarlet Crusade and Scourge cultists in the Plaguelands, Gordok ogres outside {area:2577}, Twilight camps in {zone:1451}. Keep any {item:14047} past the first 60 for Additional Runecloth."] = "{item:14047} выпадает с гуманоидов 50-го уровня и выше: бойцов Алого ордена и сектантов Плети в Чумных землях, огров из клана Гордок перед подземельем {area:2577} и обитателей сумеречных лагерей в зоне {zone:1451}. Всё, что останется сверх первых 60 шт. ({item:14047}), сохраните для задания «Больше рунной ткани».",
	-- {npc:276171} Oura Stormspinner
	["{npc:276171}: A Donation of Runecloth, +150"] = "{npc:276171}: «Пожертвование рунной ткани», +150",

	-- Step 19: Additional Runecloth to Honored
	-- {item:14047} Runecloth
	["Additional {item:14047} to Honored"] = "До уважения: дополнительные партии ({item:14047})",
	-- {item:14047} Runecloth · {zone:2521} Zephras Isle
	["Additional {item:14047}: 50 reputation for 20 {item:14047}, as often as you like. Horde Skyborne start at Friendly 100 of 6,000, so after the four first donations (600) Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (minus your {zone:2521} quests). Orc, Undead, Tauren and Troll characters start at Neutral 0: after the four donations Friendly is 2,400 away (48 turn-ins, 960 {item:14047}) and Honored is 8,400 away (168 turn-ins, 3,360 {item:14047}); doing the optional {zone:2521} hubs above takes about 50 turn-ins (1,000 {item:14047}) off. Hand in all your {item:14047} at once."] = "Дополнительное пожертвование ({item:14047}) можно повторять сколько угодно: 50 репутации за 20 шт. ({item:14047}). Неборожденные Орды начинают с дружелюбия (100 из 6 000). После первых четырёх пожертвований (600) до уважения останется 5 300: 106 сдач, или 2 120 шт. ({item:14047}), без учёта ваших заданий в зоне {zone:2521}. Орки, нежить, таурены и тролли начинают с равнодушия (0). После четырёх пожертвований до дружелюбия останется 2 400 (48 сдач, 960 шт. — {item:14047}), а до уважения — 8 400 (168 сдач, 3 360 шт. — {item:14047}). Если выполнить необязательные задания в перечисленных выше точках зоны {zone:2521}, понадобится примерно на 50 сдач меньше (1 000 шт. — {item:14047}). Сдайте весь запас за один раз ({item:14047}).",
	-- {npc:276171} Oura Stormspinner · {item:14047} Runecloth
	["{npc:276171}: Additional {item:14047}, +50"] = "{npc:276171}: дополнительное пожертвование ({item:14047}), +50",

	-- Step 20: Additional Runecloth to Revered
	-- {item:14047} Runecloth
	["Additional {item:14047} to Revered"] = "До почтения: дополнительные партии ({item:14047})",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "От уважения до почтения нужно 12 000 очков репутации: 240 сдач, или 4 800 шт. ткани «{item:14047}».",

	-- Step 21: Additional Runecloth to Exalted
	-- {item:14047} Runecloth
	["Additional {item:14047} to Exalted"] = "До превознесения: дополнительные партии ({item:14047})",
	-- {item:14047} Runecloth · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {zone:2521} Zephras Isle
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. {npc:265756} at the {area:17684} in {area:16638} on {zone:2521} sells Galestriders (20g) and Swift Galestriders (200g); see the Galestrider and Swift Galestrider guides for riding requirements."] = "От почтения до превознесения нужно 21 000 очков репутации: 420 сдач, или 8 400 шт. ткани «{item:14047}». {npc:265756} продаёт буреногов за 20 золотых и стремительных буреногов за 200 золотых. Место: {zone:2521}, город {area:16638}, {area:17684}. Требования для езды см. в гайдах «Буреног» и «Стремительный буреног».",
}
