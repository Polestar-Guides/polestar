-- Russian (ruRU): the guide forever/horde/30-40/05-arathi-highlands (forever/horde/30-40/05-arathi-highlands.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {object:1661} The Undercity · {zone:1424} Hillsbrad Foothills · {zone:1416} Alterac Mountains · {zone:1417} Arathi Highlands
	["{object:1661}, {zone:1424}, {zone:1416} and {zone:1417}."] = "{object:1661}, {zone:1424}, {zone:1416} и {zone:1417}.",

	-- Step 1: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "Дирижабль: {zone:1458}",
	-- {zone:1458} Undercity · {zone:1454} Orgrimmar
	["Take the {zone:1458} zeppelin from the tower outside {zone:1454}."] = "Сядьте на дирижабль на башне за городом {zone:1454}. Пункт назначения — {zone:1458}.",

	-- Step 2: Undercity trainers
	-- {zone:1458} Undercity
	["{zone:1458} trainers"] = "Учителя: {zone:1458}",
	-- {zone:1458} Undercity · {object:36070} War Quarter · {object:36073} Rogues' Quarter · {object:36082} Magic Quarter · {npc:260093} Garen Largo
	["Train while you are in the {zone:1458}: the trainers stand in the {object:36070}, the {object:36073} and the {object:36082} (Paladins: {npc:260093})."] = "Обучитесь, пока вы здесь ({zone:1458}): учителя – здесь: {object:36070}, {object:36073} и {object:36082} (паладины: {npc:260093}).",

	-- Step 3: Calder Gray
	-- {npc:270038} Calder Gray
	["{npc:270038} stands in the Apothecarium."] = "{npc:270038} стоит в Районе Фармацевтов.",
	-- {npc:270038} Calder Gray · {zone:1441} Thousand Needles
	["{npc:270038}: Stormheart's heart from {zone:1441}"] = "{npc:270038}: сердце Stormheart из зоны {zone:1441}",

	-- Step 4: Undercity errands
	-- {zone:1458} Undercity
	["{zone:1458} errands"] = "{zone:1458}: дела в городе",
	-- {npc:2227} Sharlindra · {npc:5819} Mirelle Tremayne · {object:36070} War Quarter · {npc:4486} Genavie Callow · {area:272} Tarren Mill
	["{npc:2227} stands in the Apothecarium (outer ring); {npc:5819} stands in the {object:36070}; {npc:4486} stands right beside the bat handler on the way to fly to {area:272}."] = "{npc:2227} стоит в Фармацевтическом квартале, во внешнем кольце. {object:36070}: здесь стоит {npc:5819}. По пути на вылет найдите распорядителя нетопырей: прямо рядом стоит {npc:4486}. Пункт назначения — {area:272}.",
	-- {npc:2227} Sharlindra · {quest:495} The Crown of Will · {npc:2278} Melisara · {area:272} Tarren Mill
	["{npc:2227}: {quest:495}, for {npc:2278} in {area:272}"] = "{npc:2227}: задание «{quest:495}». Принимает {npc:2278}, место сдачи — {area:272}",
	-- {npc:4486} Genavie Callow · {quest:1164} To Steal From Thieves · {area:315} Dabyrie's Farmstead
	["{npc:4486}: {quest:1164}, worked at {area:315} in Arathi"] = "{npc:4486}: задание «{quest:1164}». Место выполнения — {area:315}, Нагорье Арати",

	-- Step 5: Mirelle Tremayne
	-- {object:36070} War Quarter · {npc:5819} Mirelle Tremayne · {area:16723} Sunnyglade · {zone:2548} Riverglades
	["In the {object:36070}: {npc:5819} sends you to {area:16723} in the {zone:2548} for her family's blacksmithing book (40-50/01b)."] = "{object:36070}: {npc:5819} отправляет вас за семейной книгой по кузнечному делу. Цель — {area:16723}, зона — {zone:2548} (40-50/01b).",

	-- Step 6: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "Летите сюда: {area:272}",
	-- {zone:1458} Undercity
	["{zone:1458} flight master"] = "Распорядитель полетов: {zone:1458}",

	-- Step 7: Tarren Mill
	-- {npc:2278} Melisara · {npc:2229} Krusk · {npc:2410} Magus Wordeen Voidglare · {npc:2770} Tallow
	["{npc:2278} stands outside in town; {npc:2229} and {npc:2410} are inside the inn, {npc:2770} just outside it."] = "{npc:2278} стоит на улице в городе. {npc:2229} и {npc:2410} — в таверне, а {npc:2770} — снаружи, у входа.",
	-- {npc:2229} Krusk
	["{npc:2229}, inside (catch-up if not done on 30-40/01)"] = "{npc:2229}, в таверне (если пропустили в гайде 30-40/01)",
	-- {npc:2410} Magus Wordeen Voidglare
	["{npc:2410}, inside"] = "{npc:2410}, внутри",
	-- {npc:2410} Magus Wordeen Voidglare · {quest:93680} Key to the City · {item:279469} Grimy Key
	["{npc:2410}: {quest:93680}, the {item:279469} is by the traitors"] = "{npc:2410}: задание «{quest:93680}». Рядом с предателями лежит {item:279469}",
	-- {npc:2770} Tallow · {npc:2771} Drum Fel · {area:321} Hammerfall
	["{npc:2770}: for {npc:2771} in {area:321}, later in this guide"] = "{npc:2770}: для NPC {npc:2771} ({area:321}), позже в этом гайде",

	-- Step 8: Southshore Stout
	-- {item:3703} Southshore Stout · {npc:2333} Henchman Valik
	["{item:3703}, for {npc:2333} (only if Infiltration is still open)"] = "{item:3703}. Получатель — {npc:2333} (только если «Шпионская работа» ещё в журнале заданий)",

	-- Step 9: Henchman Valik
	-- {quest:535} Valik · {area:272} Tarren Mill · {item:3601} Syndicate Missive
	["Only if Infiltration is still open: {quest:535} waits north of {area:272} by the Syndicate camp and trades the stout for a {item:3601}; with a missive already in your bags the guide passes {quest:535}."] = "Только если «Шпионская работа» ещё в журнале заданий: {quest:535} ждёт у лагеря Синдиката к северу от поселения {area:272}. В обмен на эль вы получите предмет «{item:3601}». Если послание уже в сумках, гайд пропустит задание «{quest:535}».",

	-- Step 10: Syndicate missives
	["Syndicate missives"] = "Донесения Синдиката",
	-- {quest:535} Valik
	-- plural, as words: Syndicate Footpads = {npc:2240} Syndicate Footpad
	["Only if Infiltration is still open and {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) west of the road carry missives too."] = "Только если «Шпионская работа» ещё в журнале заданий, а задание «{quest:535}» не принесло вам послания: послания также выпадают с разбойников и воров Синдиката (32–34) к западу от дороги.",

	-- Step 11: Novice Thaivand
	-- {npc:2429} Novice Thaivand · {area:272} Tarren Mill · {quest:552} Helcular's Revenge · {item:3708} Helcular's Rod
	["{npc:2429} stands outside in {area:272} and offers the second half of {quest:552} once {item:3708} is handed in."] = "{area:272}: {npc:2429} стоит на улице и предложит вторую часть задания «{quest:552}», когда вы сдадите предмет «{item:3708}».",
	-- {npc:2429} Novice Thaivand · {quest:552} Helcular's Revenge
	["{npc:2429}: {quest:552} (at 37+, the yetis are well below you)"] = "{npc:2429}: задание «{quest:552}» (на уровне 37+ йети уже гораздо ниже вас уровнем)",

	-- Step 12: Foothill Caverns: Flames of Azel and Veraz
	-- {area:277} Foothill Caverns
	["{area:277}: Flames of Azel and Veraz"] = "{area:277}: пламя Азеля и Вераза",
	-- {area:279} Dalaran · {area:277} Foothill Caverns · {item:3708} Helcular's Rod · {object:1768} Flame of Azel · {object:1769} Flame of Veraz
	["On the way west towards the {area:279} crater, dip into {area:277} to charge {item:3708} at the {object:1768} and {object:1769} (the yetis here are 30-32, well under you now)."] = "Идите на запад к кратеру на месте города {area:279}. По пути загляните в {area:277} и зарядите предмет «{item:3708}». Источники огня — {object:1768} и {object:1769}. Местные йети 30–32-го уровня, уже гораздо ниже вас.",

	-- Step 13: Alterac Mountains
	-- {npc:246848} Kirin Tor Guard
	["West along the foot of the hills, south of the road: a {npc:246848} (55) walks that road from the north-east down into the traitors' camp."] = "Идите на запад вдоль подножия холмов, южнее дороги: {npc:246848} (55) ходит по этой дороге с северо-востока в лагерь предателей.",
	-- {area:279} Dalaran
	["South of the {area:279} crater's camp"] = "К югу от лагеря в кратере ({area:279})",

	-- Step 14: The Dalaran crater: Prison Break In
	-- {area:279} Dalaran · {quest:544} Prison Break In
	["The {area:279} crater: {quest:544}"] = "Кратер на месте города {area:279}: задание «{quest:544}»",
	-- {area:279} Dalaran · {npc:2411} Ricter · {npc:2412} Alina · {npc:2413} Dermot · {npc:2414} Kegan Darkmar
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard · Kirin Tor Enforcers = {npc:276215} Kirin Tor Enforcer
	["From the south, walk up into the camp below the violet dome of {area:279}. {npc:2411}, {npc:2412} and {npc:2413} (33-34) stand together in the camp, {npc:2414} (35) a little west of them; each carries one Bloodstone piece.\nCareful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors. Watch for him, let him walk back up the road, then pull the traitors. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the southern camp below the rim."] = "Поднимитесь с юга в лагерь под фиолетовым куполом города {area:279}. {npc:2411}, {npc:2412} и {npc:2413} (33–34) стоят в лагере вместе, а {npc:2414} (35) — чуть западнее. У каждого по одному фрагменту кровавого камня.\nОсторожно: стражники Кирин-Тора (55) нападают на Орду, как только заметят. Один патрулирует дорогу, которая спускается в лагерь с северо-востока, и подходит вплотную к предателям. Следите за ним: дождитесь, пока он пойдёт обратно вверх по дороге, и только тогда выманивайте предателей. Вокруг самого купола стоят чародейские часовые (55, элита) и силовики Кирин-Тора (55). Держитесь южного лагеря ниже края кратера.",
	-- {npc:2411} Ricter
	["{npc:2411}, pulled from the southern camp clear of the dome's Arcane Sentries"] = "Цель — {npc:2411}. Выманите из южного лагеря подальше от чародейских часовых у купола",
	-- {item:279469} Grimy Key
	["{item:279469}: an object to loot, by the traitors"] = "{item:279469}: подберите с земли рядом с предателями",

	-- Step 16: Tarren Mill: Infiltration
	-- {area:272} Tarren Mill
	["{area:272}: Infiltration"] = "{area:272}: «Шпионская работа»",
	-- {item:3601} Syndicate Missive · {npc:2229} Krusk
	["Only if Infiltration was still open: hand the {item:3601} to {npc:2229} inside the inn."] = "Только если «Шпионская работа» ещё в журнале заданий: зайдите в таверну и передайте предмет «{item:3601}». Получатель — {npc:2229}.",
	-- {npc:2229} Krusk
	["{npc:2229}, inside"] = "{npc:2229}, внутри",

	-- Step 17: Tarren Mill
	-- {area:272} Tarren Mill · {quest:544} Prison Break In · {quest:93680} Key to the City · {quest:503} Gol'dir · {quest:545} Dalaran Patrols · {quest:557} Bracers of Binding
	["Back east along the foothills to {area:272}: hand in {quest:544} and {quest:93680} inside the inn, and take {quest:503}, {quest:545} and {quest:557}."] = "Возвращайтесь на восток вдоль предгорий. Цель — {area:272}. В таверне сдайте задания «{quest:544}» и «{quest:93680}» и примите «{quest:503}», «{quest:545}» и «{quest:557}».",
	-- {npc:2229} Krusk
	["{npc:2229}, inside (offered once Infiltration is handed in)"] = "{npc:2229}, в таверне (задание доступно после сдачи «Шпионская работа»)",
	-- {npc:2437} Keeper Bel'varil · {quest:556} Stone Tokens
	["{npc:2437}, inside (offered once {quest:556} is handed in)"] = "{npc:2437}, в таверне (задание доступно после сдачи задания «{quest:556}»)",

	-- Step 19: Gol'dir
	-- {quest:535} Valik · {area:280} Strahnbrad · {npc:2431} Jailor Borhuin · {item:3704} Rusted Iron Key · {quest:503} Gol'dir
	["Head north up the road past {quest:535}'s camp to {area:280}, the Syndicate-held village (35-37). {npc:2431} carries the {item:3704}; {quest:503} sits in a cage in the house on the north side.\nCareful: Stealthed Syndicate spies roam {area:280}, and the buildings hold many Syndicate mobs, mages among them."] = "Идите на север по дороге мимо лагеря, где ждет {quest:535}, сюда: {area:280} – деревня под контролем Синдиката (35-37). {npc:2431} носит {item:3704}; {quest:503} сидит в клетке в доме на северной стороне.\nОсторожно: по деревне ({area:280}) бродят незаметные шпионы Синдиката, а в зданиях много мобов Синдиката, включая магов.",
	["Inside"] = "Внутри",
	-- {quest:503} Gol'dir
	["Find where {quest:503} is held, on the top floor"] = "Найдите на верхнем этаже место, где заточён {quest:503}",
	-- {quest:503} Gol'dir
	["{quest:503}, on the top floor"] = "{quest:503}, на верхнем этаже",
	-- {npc:2229} Krusk · {npc:2423} Lord Aliden Perenolde · {area:1339} Lordamere Lake
	["{npc:2229} will offer {npc:2423} (41, in his manor far up {area:1339}) for this: leave it, he is over your level."] = "За это {npc:2229} предложит задание {npc:2423} (41, в его поместье далеко вверх по берегу: {area:1339}): не берите его, он выше вашего уровня.",

	-- Step 20: Old Dalaran Ruins: kill these as you meet them
	-- {area:17707} Old Dalaran Ruins
	["{area:17707}: kill these as you meet them"] = "{area:17707}: убивайте их по пути",
	-- {area:280} Strahnbrad · {area:1357} Gallows' Corner · {area:279} Dalaran
	-- plural, as words: Dalaran Summoners = {npc:2358} Dalaran Summoner · Elemental Slaves = {npc:2359} Elemental Slave · Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	["From {area:280} follow the road south-west to {area:1357} and on west to the ruins north of the {area:279} crater, along the lake shore. The Dalaran Summoners lead Elemental Slaves; the bracers drop from the slaves. Careful: Arcane Sentries (55, elite) and Kirin Tor Guards (55) guard the dome itself and attack the Horde: work the ruins' outer edge and don't go up to the dome."] = "От места {area:280} идите по дороге на юго-запад к месту {area:1357} и дальше на запад к руинам к северу от кратера ({area:279}), вдоль берега озера. Даларанские призыватели водят с собой порабощенных элементалей; наручи падают с элементалей. Осторожно: чародейские часовые (55, элита) и кирин-торские стражники (55) охраняют сам купол и нападают на Орду: бейте по внешнему краю руин и не подходите к куполу.",

	-- Step 21: Flame of Uzel
	-- {area:279} Dalaran · {area:1683} Growless Cave · {item:3708} Helcular's Rod · {object:1770} Flame of Uzel
	-- plural, as words: Giant Yetis = {npc:2251} Giant Yeti
	["East from the {area:279} ruins into the {area:1683} (Mountain and Giant Yetis 32-34, well under you now) to charge {item:3708} at the {object:1770} inside."] = "От руин города {area:279} идите на восток. Цель — {area:1683}. Горные и гигантские йети здесь 32–34-го уровня, уже гораздо ниже вас. Внутри найдите источник огня «{object:1770}» и зарядите предмет «{item:3708}».",

	-- Step 22: Frostmaw
	-- {area:1683} Growless Cave · {quest:1136} Frostmaw · {npc:3441} Melor Stonehoof · {zone:1456} Thunder Bluff
	["Inside the same {area:1683}: kill {quest:1136} (37) for {npc:3441} in {zone:1456}."] = "{area:1683}: в той же пещере убейте цель «{quest:1136}» (37). Задание даёт {npc:3441}, город — {zone:1456}.",
	-- {item:5811} Frostmaw's Mane · {area:1683} Growless Cave
	["{item:5811}, inside {area:1683}"] = "{item:5811}, внутри: {area:1683}",

	-- Step 23: Back to Tarren Mill
	-- {area:272} Tarren Mill
	["Back to {area:272}"] = "Назад: {area:272}",
	-- {area:272} Tarren Mill
	["Hearth back to {area:272} (your hearthstone is bound there), or walk back south-east along the road out of Alterac."] = "Вернитесь с помощью камня возвращения сюда: {area:272} (он привязан там) или идите обратно на юго-восток по дороге из Альтерака.",

	-- Step 24: Tarren Mill
	-- {area:272} Tarren Mill
	["Hearth back to {area:272}: your hearthstone is bound there."] = "Вернитесь с помощью камня возвращения сюда: {area:272} – он привязан там.",
	-- {npc:2437} Keeper Bel'varil
	["{npc:2437}, inside"] = "{npc:2437}, внутри",
	["The magus offers a dungeon errand next: leave it."] = "Затем маг предлагает поручение в подземелье: не берите его.",

	-- Step 25: Helcular's Grave
	-- {area:272} Tarren Mill · {area:271} Southshore · {object:1767} Helcular's Grave · {area:1057} Thoradin's Wall
	["Head south-west from {area:272} towards the graveyard on the north-east edge of {area:271}. Approach the cemetery wall from the north-east well clear of {area:271}'s level 55 guards, click {object:1767}, and head straight back north-east towards {area:1057}."] = "Из поселения {area:272} идите на юго-запад к кладбищу на северо-восточной окраине города {area:271}. Подойдите к кладбищенской стене с северо-востока, держась подальше от стражников 55-го уровня из города {area:271}. Нажмите на объект «{object:1767}» и сразу возвращайтесь на северо-восток. Ориентир — {area:1057}.",
	-- {object:1767} Helcular's Grave · {area:271} Southshore
	["{object:1767}, north-east edge of {area:271} cemetery"] = "{object:1767}, северо-восточный край кладбища в городе {area:271}",

	-- Step 26: Thoradin's Wall
	-- {area:1057} Thoradin's Wall
	["The road east through {area:1057}"] = "{area:1057}: по дороге на восток через стену",

	-- Step 27: Boulderfist camp
	["Boulderfist camp"] = "Лагерь клана Тяжелого Кулака",
	-- {area:272} Tarren Mill · {area:1057} Thoradin's Wall · {area:313} Northfold Manor · {item:213422} Illegible Recipe · {npc:217300} Skonk
	-- plural, as words: Boulderfist Ogres = {npc:2562} Boulderfist Ogre
	["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp north of the road, south of {area:313}; the Enforcers stay in the cave there. Any Boulderfist ogre can drop an {item:213422} for {npc:217300}: take it if one drops, never farm for it."] = "Выйдите из поселения {area:272} на восток. Впереди — {area:1057}. Пройдите через стену и продолжайте на восток по дороге. К северу от дороги разбили лагерь огры и головорезы из клана Тяжёлого Кулака (32–34), а севернее лагеря находится {area:313}. Головорезы держатся в пещере. С любого огра этого клана может выпасть {item:213422}. Получатель — {npc:217300}. Если предмет выпадет, заберите его, но специально не добывайте.",
	["Below ground"] = "Под землей",

	-- Step 28: The Shards of Myzrael
	-- {object:138492} Shards of Myzrael
	["The {object:138492}"] = "{object:138492}",
	-- {area:321} Hammerfall
	["Follow the road east. The violet shards glow just off the road a short way west of {area:321}."] = "Идите по дороге на восток. Фиолетовые осколки светятся у самой дороги, чуть западнее крепости {area:321}.",

	-- Step 29: Hammerfall
	-- {npc:2851} Urda · {npc:15126} Rutherford Twing · {quest:8263} Defiler's Basic Care Package · {zone:1461} Arathi Basin
	["The orc stronghold at the eastern end of the road. {npc:2851}, the wind rider master, stands by the gate.\n{npc:15126} offers the {quest:8263} only once you are Friendly with the Defilers ({zone:1461}): skip it if he doesn't offer it."] = "Орочья крепость в восточном конце дороги. У ворот стоит {npc:2851}, укротитель виверн.\n{npc:15126} предложит задание «{quest:8263}» только при дружелюбии с Осквернителями ({zone:1461}). Если задания нет, пропустите его.",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate (if not already done)"] = "{npc:2792}, у ворот (если ещё не выполнили)",
	-- {npc:2706} Tor'gan · {area:287} Hillsbrad
	["{npc:2706} (if not already done in {area:287} 29-31)"] = "{npc:2706} (если не выполнили в разделе «{area:287}», уровни 29–31)",
	-- {npc:2706} Tor'gan · {quest:672} Raising Spirits
	["{npc:2706} (if {quest:672} is already handed in)"] = "{npc:2706} (если уже сдали задание «{quest:672}»)",
	-- {npc:12920} Doctor Gregory Victor · {skill:129} First Aid
	["{npc:12920}, at the south gate. If {npc:12920} offers nothing, another player may be running his {skill:129} quest Triage: he can be busy for a few minutes. Wait, then talk to him again."] = "{npc:12920} – у южных ворот. Если {npc:12920} ничего не предлагает, возможно, другой игрок выполняет его задание по навыку {skill:129} «Сортировка раненых»: он может быть занят несколько минут. Подождите и заговорите с ним снова.",

	-- Step 30: Stromgarde quests for a group
	["Stromgarde quests for a group"] = "Групповые задания в Стромгарде",
	-- {npc:2703} Zengu · {quest:639} Sigil of Strom
	["{npc:2703}'s {quest:639} drops from the elite Syndicate (35-38) in Stromgarde's ruins, the west of the highlands. Great XP if you have a group for it: the route passes Stromgarde on its way to the inner circle."] = "{npc:2703} даёт задание «{quest:639}». Нужная печать выпадает с элитных бойцов Синдиката (35–38) в руинах Стромгарда на западе нагорья. Если есть группа, за задание дадут много опыта. По пути к внутреннему кругу маршрут проходит мимо Стромгарда.",

	-- Step 31: Drywhisker Gorge
	["North-east of Hammerfall the Drywhisker kobolds mine the gorge; the Kobolds at the mouth and the Diggers and Surveyors deeper in all drop the Motes of Myzrael.\nCareful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them."] = "К северо-востоку от Павшего Молота кобольды из племени Сухоусов ведут раскопки в ущелье. Частицы Мизраэль выпадают и с кобольдов у входа, и с землекопов и геодезистов в глубине.\nОсторожно: все они бегут за помощью, когда у них мало здоровья. Обычные кобольды убегают при 30%, геодезисты и землекопы — при 15%. За ними могут прийти другие кобольды.",

	-- Step 32: Iridescent Shards
	-- {object:2701} Iridescent Shards
	["The {object:2701} lie at the far end of the gorge."] = "{object:2701} – в дальнем конце ущелья.",

	-- Step 33: The Stone of East Binding
	-- {object:2691} Stone of East Binding
	["The {object:2691}"] = "{object:2691}",
	-- {object:180105} Circle of Binding · {area:321} Hammerfall
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Thundering Exiles = {npc:2762} Thundering Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["Each {object:180105} is a ring of standing stones; the key sits on the stone at its heart. The eastern circle is on the hills north-west of {area:321}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "Каждый {object:180105} — это кольцо каменных глыб. Ключ лежит на камне в центре. Ориентир — {area:321}: восточный круг находится на холмах к северо-западу оттуда.\nОсторожно: центральный камень каждого круга охраняют примерно три элементаля около 39-го уровня. Если нажать на камень, не убив их, они нападут вместе. У западного круга стоят пылающие изгнанники, у внешнего — грохочущие изгнанники, у восточного — морские изгнанники.",

	-- Step 34: Witherbark Village
	["South of Hammerfall, the Witherbark trolls hold the village in the hills. Axe Throwers guard the outer huts; the Witch Doctors and Headhunters hold the heart of the village. Careful: All three troll types flee for help at 15% health, which can pull more trolls from the nearby camps."] = "К югу от Павшего Молота, в деревне на холмах, обитают тролли из племени Сухокожих. Метатели топоров охраняют крайние хижины, а знахари и охотники за головами держатся в центре деревни. Осторожно: при 15% здоровья все три вида троллей бегут за помощью и могут привести троллей из соседних лагерей.",

	-- Step 35: Skonk
	-- {item:213422} Illegible Recipe · {npc:217300} Skonk · {area:317} Witherbark Village
	["Only if an {item:213422} dropped from the Boulderfist ogres: {npc:217300} stands on the hill south-west of {area:317} and opens an optional follow-up for the loop ahead."] = "Только если с огров Тяжелого Кулака выпал {item:213422}: ориентир — {area:317}. На холме к юго-западу от деревни стоит {npc:217300}. Он откроет необязательное продолжение задания, которое можно выполнить по пути.",
	-- {npc:217300} Skonk · {item:213526} Hybrid Haunch · {item:213527} Smuggler's Spice Blend · {area:327} Faldir's Cove
	["{npc:217300}: {item:213526} north of West Binding and {item:213527} at {area:327}"] = "{npc:217300}: {item:213526} — к северу от Западного круга Уз; {item:213527} — там, где {area:327}.",

	-- Step 36: Skonk: A Quick Grocery Run
	-- {item:213422} Illegible Recipe · {npc:217300} Skonk
	["If you already handed the {item:213422} to {npc:217300}, pick up his optional shopping list for the loop ahead."] = "Если {npc:217300} уже получил от вас {item:213422}, возьмите у него необязательный список покупок: всё найдётся по пути.",

	-- Step 37: Highland raptors and Plains Creepers
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["Highland raptors and Plains Creepers"] = "Нагорные ящеры и равнинные ползуны",
	-- {area:321} Hammerfall
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider · Plains Creepers = {npc:2563} Plains Creeper
	["On the way back north, Highland Striders roam the hills all around {area:321} and drop the eyes, and south of it the Plains Creepers (32-33) spin their webs in the grass; they carry the spidersilk."] = "На обратном пути на север ориентируйтесь на {area:321}. На холмах вокруг поселения бродят нагорные долгоноги — с них выпадают глаза. К югу от поселения в траве плетут сети равнинные ползуны (32–33); с них падает паутина.",
	-- {item:278225} Surgical Spidersilk
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["{item:278225}, from Plains Creepers"] = "{item:278225} — с равнинных ползунов",

	-- Step 38: Hammerfall
	-- {area:321} Hammerfall
	["Back north to {area:321}: the doctor stands at the south gate."] = "Возвращайтесь на север сюда: {area:321}. Доктор стоит у южных ворот.",
	-- {npc:12920} Doctor Gregory Victor
	["{npc:12920}, at the south gate"] = "{npc:12920} у южных ворот",
	-- {npc:2706} Tor'gan · {area:313} Northfold Manor
	["{npc:2706}: {area:313} sits right beside the western circle on the loop ahead"] = "{npc:2706}: дальше по маршруту, прямо у западного круга, находится {area:313}.",

	-- Step 39: The Stone of Outer Binding
	-- {object:2690} Stone of Outer Binding
	["The {object:2690}"] = "{object:2690}",
	["Head west; the outer circle stands in the middle of the highlands."] = "Идите на запад: внешний круг находится в центре нагорья.",

	-- Step 40: Circle of West Binding
	-- {area:1057} Thoradin's Wall
	["The western circle is near {area:1057}, north-west of the outer one."] = "Западный круг находится к северо-западу от внешнего. Ориентир рядом — {area:1057}.",

	-- Step 41: Wild Gryphon
	-- {area:1057} Thoradin's Wall · {npc:2347} Wild Gryphon · {npc:217300} Skonk · {item:213526} Hybrid Haunch
	["Optional: just north of the western circle on the ridge above {area:1057}, kill a {npc:2347} (40) for {npc:217300}'s {item:213526}."] = "Необязательно: чуть севернее западного круга найдите гребень, под которым проходит {area:1057}. Ваша цель — {npc:2347} (40). Убейте его: с него падает {item:213526}, который ждёт {npc:217300}.",
	-- {item:213526} Hybrid Haunch · {npc:2347} Wild Gryphon
	["{item:213526}, from {npc:2347}"] = "{item:213526} — добыча; цель: {npc:2347}.",

	-- Step 42: Northfold Manor
	-- {area:313} Northfold Manor · {npc:2706} Tor'gan
	-- plural, as words: Bloodstone Amulets = {item:4495} Bloodstone Amulet
	["Just east of the western circle, Syndicate Highwaymen and Mercenaries (30-33) hold {area:313}: loot ten Bloodstone Amulets for {npc:2706} before heading south to the inner circle."] = "Чуть восточнее западного круга находится {area:313}. Там хозяйничают разбойники и наемники Синдиката (30–33). Прежде чем идти на юг к внутреннему кругу, соберите с них десять амулетов Кровавого камня — их ждёт {npc:2706}.",
	-- {item:4495} Bloodstone Amulet
	["{item:4495}, from Northfold Manor Syndicate"] = "{item:4495} — с членов Синдиката в Северном поместье.",

	-- Step 43: The Stone of Inner Binding
	-- {object:2702} Stone of Inner Binding
	["The {object:2702}"] = "{object:2702}",
	-- {area:313} Northfold Manor
	["The inner circle lies south of {area:313}, east of Stromgarde."] = "Ориентир — {area:313}. Внутренний круг находится южнее поместья, к востоку от Стромгарда.",
	-- {area:321} Hammerfall
	["The stone's next task needs Fozruk, a level 42 elite who roams west of {area:321}: leave it."] = "Пропустите следующее задание камня: для него нужен Фозрук, элитный противник 42-го уровня. Он бродит западнее поселения {area:321}.",

	-- Step 44: Boulderfist Hall
	-- {area:316} Boulderfist Hall
	["South-east to {area:316}: the Brutes camp outside and the Magus stand among them. Pull them one at a time."] = "Идите на юго-восток. Ваша цель — {area:316}. Громилы разбили лагерь снаружи, среди них стоят маги. Выманивайте их по одному.",

	-- Step 45: Fleshstalker raptors
	["Fleshstalker raptors"] = "Ящеры-плотоглоты",
	-- {area:316} Boulderfist Hall
	-- plural, as words: Highland Fleshstalkers = {npc:2561} Highland Fleshstalker
	["Highland Fleshstalkers (36-37) hunt the southern highlands, a pack north of {area:316} and another on the plain to its west. Pull them one at a time."] = "Плотоглоты нагорья (36-37) охотятся на южном нагорье: стая к северу от места {area:316} и еще одна на равнине к западу. Выманивайте по одному.",

	-- Step 46: Go'shek Farm
	["Go'shek Farm"] = "Ферма Го'Шека",
	-- {npc:2733} Apothecary Jorell · {npc:217300} Skonk · {area:321} Hammerfall · {item:278462} Packaged Tonics
	["{npc:2733}'s lab shack stands at Go'shek Farm, north-east of {npc:217300} on the way back to {area:321}; the case of {item:278462} is inside."] = "От холма, где стоит {npc:217300}, идите на северо-восток. По пути обратно в {area:321} будет ферма Го'Шека. Там в хижине устроил лабораторию {npc:2733}. Внутри найдите ящик: в нём {item:278462}.",

	-- Step 47: Dabyrie's Farmstead
	-- {area:321} Hammerfall · {npc:4480} Kenata Dabyrie · {npc:4481} Marcel Dabyrie · {npc:4479} Fardel Dabyrie · {area:315} Dabyrie's Farmstead · {npc:4486} Genavie Callow · {zone:1458} Undercity
	["Just north of Go'shek Farm along the road back to {area:321}, kill {npc:4480} (35), {npc:4481} (34) and {npc:4479} (33) at {area:315} for {npc:4486} in the {zone:1458}."] = "Чуть севернее фермы Го'Шека, у обратной дороги в {area:321}, находится {area:315}. Убейте троих: {npc:4480} (35), {npc:4481} (34) и {npc:4479} (33). Задание даёт {npc:4486}, город — {zone:1458}.",

	-- Step 48: Back to Hammerfall
	-- {area:321} Hammerfall
	["Back to {area:321}"] = "Назад: {area:321}",
	-- {area:321} Hammerfall · {npc:4486} Genavie Callow · {zone:1458} Undercity
	["Back north-east to {area:321}. Keep the Dabyrie heads for {npc:4486} on your next {zone:1458} stop (40-50/02)."] = "Возвращайтесь на северо-восток в {area:321}. Сохраните головы Дабири: при следующем визите в {zone:1458} (40–50/02) их ждёт {npc:4486}.",
	-- {npc:2706} Tor'gan · {quest:671} Foul Magics · {area:313} Northfold Manor
	["{npc:2706}: {quest:671} from {area:313}"] = "{npc:2706}: сдайте {quest:671}. Место выполнения — {area:313}.",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate"] = "{npc:2792}, у ворот",

	-- Step 49: No Honor Among Thieves
	-- {npc:215655} Illari Duskfeather · {object:423569} Dropped Pouch (no name in this language: may be words) · {item:212347} Illari's Key · {object:418855} Illari's Loot Cache (no name in this language: may be words)
	["South-east of Hammerfall on the eastern coast, speak with {npc:215655} (40) by the small farm to fight her for her {object:423569} and {item:212347}, then open {object:418855} right beside her."] = "К юго-востоку от Павшего Молота, на восточном побережье у небольшой фермы, стоит {npc:215655} (40). Поговорите с ней, чтобы начать бой. После боя останется {object:423569}, внутри — {item:212347}. Затем откройте тайник прямо рядом с ней: {object:418855}.",
	-- {item:212347} Illari's Key · {npc:215655} Illari Duskfeather · {object:423569} Dropped Pouch (no name in this language: may be words)
	["{item:212347}, from {npc:215655}'s {object:423569}"] = "{npc:215655} роняет {object:423569}. Внутри — {item:212347}.",

	-- Step 50: Boulderfist quests for a group
	["Boulderfist quests for a group"] = "Групповые задания на огров Тяжелого Кулака",
	-- {npc:2771} Drum Fel · {quest:678} Call to Arms · {npc:2772} Korin Fel · {quest:680} The Real Threat
	["{npc:2771}'s next {quest:678} and {npc:2772}'s {quest:680} are the elite ogres (38-40) in Stromgarde's ogre quarter, on the same group trip as the Sigil."] = "{npc:2771} даёт следующее задание — {quest:678}, а {npc:2772} — {quest:680}. Цели обоих заданий — элитные огры (38–40) в квартале огров в Стромгарде. Выполните их, когда пойдёте группой за печатью.",
	-- {npc:2772} Korin Fel
	["{npc:2772}, beside him"] = "{npc:2772}, рядом с ним",

	-- Step 51: Stromgarde: Sigil of Strom
	-- {quest:639} Sigil of Strom
	["Stromgarde: {quest:639}"] = "Стромгард: {quest:639}",
	["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi)."] = "К западу от внутреннего круга лежат руины Стромгарда. Восточную половину занимает Синдикат: печать выпадает с его окудников, бродяг и магов.",

	-- Step 52: Stromgarde: Boulderfist
	["Stromgarde: Boulderfist"] = "Стромгард: огры Тяжелого Кулака",
	-- {area:325} Tower of Arathor · {npc:2773} Or'Kalar
	-- plural, as words: Boulderfist Lords = {npc:2571} Boulderfist Lord
	["In Stromgarde's western ogre quarter by the {area:325}: kill Boulderfist Lords and Magi (38-40, elite) and {npc:2773} in one of the roofless houses beside the tower. Skip solo."] = "В западном квартале огров в Стромгарде ориентир — {area:325}. Убейте владык и магов Тяжелого Кулака (38–40, элита). Ещё одна цель — {npc:2773} в одном из домов без крыши рядом с башней. Если вы без группы, пропустите этот шаг.",

	-- Step 53: Faldir's Cove
	-- {npc:2766} Lolo the Lookout
	["Head south to the goblins' cove on the southern coast. {npc:2766} keeps watch on the cliff above it."] = "Идите на юг к бухте гоблинов на южном побережье. На утёсе над бухтой несёт дозор {npc:2766}.",
	-- {npc:2779} Prince Nazjak
	["Deep Sea Salvage and Drowned Sorrows (level 39-41 naga and {npc:2779} around the wrecks) are skipped here so the route stays on-level without grinding."] = "Пропустите здесь задания «Глубоководное спасение» и «Утопленные печали»: у затонувших кораблей вас ждут наги 39–41-го уровня и {npc:2779}. Так маршрут останется вам по уровню и отдельно набирать опыт не придётся.",

	-- Step 54: Professor Phizzlethorpe
	["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "Сопроводите профессора вверх по холму до пещеры над бухтой и охраняйте его, пока он работает. Там на него нападут из засады два элементаля воды 40-го уровня с невосприимчивостью к магии льда. Держите их у входа, подальше от профессора: если бой пойдёт внутри пещеры, он бросит работу и вступит в бой, а элементали будут появляться снова и снова.",

	-- Step 56: The Drowned Reef: Elven Gems
	-- {item:4493} Elven Gems · {npc:2779} Prince Nazjak
	["Swim past the wrecks to gather ten {item:4493} on the sea floor.\nCareful: watch for {npc:2779} on patrol."] = "Проплывите мимо затонувших кораблей и соберите на морском дне самоцветы: {item:4493}, 10 штук.\nОсторожно: здесь патрулирует {npc:2779}.",
	-- {item:4491} Goggles of Gem Hunting
	["Underwater. Wear the {item:4491} to see the gems on the minimap."] = "Под водой. Наденьте {item:4491}, чтобы видеть самоцветы на мини-карте.",

	-- Step 57: Faldir's Cove
	-- {npc:2487} Fleet Master Seahorn · {area:35} Booty Bay
	["for {npc:2487} in {area:35}, around level 41"] = "Получатель — {npc:2487}, место — {area:35}. Сдайте примерно на 41-м уровне.",
	-- {area:880} Thandol Span · {zone:1437} Wetlands · {zone:1418} Badlands
	["The next guide crosses the {area:880} into the {zone:1437} and heads for the {zone:1418}."] = "В следующем гайде перейдите {area:880}. За мостом начнётся {zone:1437}, а дальше маршрут ведёт в {zone:1418}.",

	-- Step 58: The Drowned Reef: Smuggler's Spice Blend
	-- {npc:2779} Prince Nazjak · {npc:217300} Skonk · {item:213527} Smuggler's Spice Blend
	["Optional: approach from the western reef edge clear of {npc:2779}'s patrol, then swim down among the sunken wrecks for {npc:217300}'s {item:213527}. Careful: watch your breath while diving in the wrecks."] = "Необязательно: подплывите с западной стороны рифа, в обход участка, где патрулирует {npc:2779}. Нырните к затонувшим кораблям: там лежат {item:213527}, которые ждёт {npc:217300}. Осторожно: пока обыскиваете обломки, следите за запасом воздуха.",

	-- Step 59: Skonk: Taste Testing
	-- {area:327} Faldir's Cove · {npc:217300} Skonk · {area:880} Thandol Span
	["Optional: head north-east out of {area:327} to {npc:217300}'s hill to hand in his ingredients and taste his stew before heading south-west to the {area:880}."] = "Необязательно: покиньте {area:327} и идите на северо-восток к холму, где стоит {npc:217300}. Отдайте ему ингредиенты и попробуйте его похлёбку. Затем идите на юго-запад, ваша цель — {area:880}.",

	-- Step 61: Back to Hammerfall: Sigil of Strom
	-- {area:321} Hammerfall · {quest:639} Sigil of Strom
	["Back to {area:321}: {quest:639}"] = "Обратно в {area:321}: {quest:639}",
	-- {area:321} Hammerfall · {area:880} Thandol Span
	["Only if you ran Stromgarde with a group: back to {area:321} for its hand-ins, then on to the {area:880}."] = "Только если вы ходили в Стромгард с группой: вернитесь в {area:321} и сдайте задания из Стромгарда. Следующая цель — {area:880}.",

	-- Step 62: Back to Hammerfall: Call to Arms
	-- {area:321} Hammerfall · {quest:679} Call to Arms
	["Back to {area:321}: {quest:679}"] = "Обратно в {area:321}: {quest:679}",

	-- Step 63: Back to Hammerfall: The Real Threat
	-- {area:321} Hammerfall · {quest:680} The Real Threat
	["Back to {area:321}: {quest:680}"] = "Обратно в {area:321}: {quest:680}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east along the foothills to {area:272}: everything from the first loop is handed in inside the inn."] = "Обратно на восток вдоль предгорий сюда: {area:272}: все с первого круга сдается в таверне.",
	-- ["Back north-east to {area:321}."] = "Назад на северо-восток сюда: {area:321}.",
	-- ["Fly to {area:35}"] = "Летите: {area:35}",
	-- ["Follow the road north out of {area:272} into the Alterac foothills: {quest:535} waits by the Syndicate camp. He offers his errand only while you carry {npc:2229}'s Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes {quest:535}."] = "Идите по дороге на север от места {area:272} в предгорья Альтерака: {quest:535} ждет у лагеря Синдиката. Он дает поручение, только пока у вас есть задание «Проникновение» от NPC {npc:2229}: сразу отдайте ему пиво, и его награда – послание Синдиката, нужное Круску. Послание Синдиката отсюда тоже подойдет: если оно в сумках, гайд пропускает {quest:535}.",
	-- ["From the south, walk up into the camp below the violet dome of {area:279}. {npc:2411}, {npc:2412} and {npc:2413} (33-34) stand together in the camp, {npc:2414} (35) a little west of them; each carries one Bloodstone piece. The Shield Guards and Theurgists (31-33) around them drop the Worn Stone Tokens: the ones on the camp's west side are furthest from the Guard's road.\nCareful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors: he has killed many players here. Watch for him, let him walk back up the road, then pull the traitors. Many of the camp's guards stand in linked pairs and others patrol alone. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the camp below the rim."] = "С юга поднимитесь в лагерь под фиолетовым куполом ({area:279}). {npc:2411}, {npc:2412} и {npc:2413} (33-34) стоят вместе в лагере, {npc:2414} (35) – чуть западнее; у каждого по одной части Кровавого камня. Стражи со щитами и теурги (31-33) вокруг них роняют истертые каменные талисманы: те, что на западной стороне лагеря, дальше всего от дороги стражника.\nОсторожно: кирин-торские стражники (55) атакуют Орду сразу, и один из них патрулирует дорогу, спускающуюся в лагерь с северо-востока, и подходит прямо к предателям: он убил здесь многих игроков. Следите за ним, дайте ему уйти обратно по дороге, затем выманивайте предателей. Многие стражи лагеря стоят связанными парами, другие патрулируют поодиночке. Чародейские часовые (55, элита) и кирин-торские блюстители (55) стоят у самого купола: держитесь лагеря ниже края.",
	-- ["Mosh'Ogg camp"] = "Лагерь Мош'Огг",
	-- ["Only if {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one."] = "Только если послание от NPC {quest:535} не досталось: разбойники и воры Синдиката (32-34) у лагерей к западу от дороги тоже носят послания; падает примерно с каждого третьего.",
	-- ["Snapjaw Crocolisks"] = "Кроколиски-хрустогрызы",
	-- ["The Boulderfist Brutes camp outside the ogres' hall, far south-west of {area:321}; the Magus stand among them. Pull them one at a time."] = "Громилы из клана Тяжелого Кулака стоят лагерем у чертога огров далеко к юго-западу от места {area:321}; среди них – волхвы. Выманивайте по одному.",
	-- ["The inner circle lies south of the western circle, east of Stromgarde."] = "Внутренний круг – к югу от западного, к востоку от Стромгарда.",
	-- ["The {object:1763} poster by the inn"] = "Плакат у таверны: {object:1763}",
	-- ["Underwater"] = "Под водой",
	-- ["West of the cove the Daggerspine Raiders and Sorceresses (38-40) hold the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks."] = "К западу от бухты налетчики и колдуньи из клана Пронзающего Гребня (38-40) занимают берег: выманивайте по одному. Два затонувших корабля лежат на мелководье, карты и журналы – внутри; самоцветы лежат на дне вокруг кораблей.",
	-- ["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi), the Boulderfist the west half by the {area:325} ({npc:2773} waits in one of the roofless houses beside it)."] = "К западу от внутреннего круга – руины Стромгарда: Синдикат занимает восточную половину (печать падает с их заклинателей, бродяг и магов), огры Тяжелого Кулака – западную, у места {area:325} ({npc:2773} ждет в одном из домов без крыши рядом).",
	-- ["Worn Stone Tokens, from the Shield Guards and Theurgists on the camp's west side"] = "Истертые каменные талисманы – со стражей со щитами и теургов на западной стороне лагеря",
	-- ["Zeppelin to {object:3202}"] = "Дирижабль: {object:3202}",
	-- ["{area:328}: kill these as you meet them"] = "{area:328}: убивайте их по пути",
	-- ["{area:35} flight master"] = "Распорядитель полетов: {area:35}",
	-- ["{area:75} flight master"] = "Распорядитель полетов: {area:75}",
	-- ["{item:3703}, for {npc:2333}"] = "{item:3703}, для персонажа {npc:2333}",
	-- ["{npc:12920}, at the south gate. If he won't take the silk, another player may be running Triage: wait a few minutes and talk to him again."] = "{npc:12920} – у южных ворот. Если он не принимает шелк, возможно, другой игрок выполняет «Сортировку раненых»: подождите несколько минут и заговорите с ним снова.",
	-- ["{npc:2229}, {npc:2410} and {npc:2437} are inside the inn; {npc:2770} stands outside it."] = "{npc:2229}, {npc:2410} и {npc:2437} – в таверне; {npc:2770} стоит снаружи.",
	-- ["{zone:1434} and the {zone:1435} first, then the {zone:1458}, {area:287}, {zone:1416} and {zone:1417}."] = "Сначала {zone:1434} и {zone:1435}, затем {zone:1458}, {area:287}, {zone:1416} и {zone:1417}.",
}
