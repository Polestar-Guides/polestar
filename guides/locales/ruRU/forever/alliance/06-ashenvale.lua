-- Russian (ruRU): the guide forever/alliance/06-ashenvale (forever/alliance/06-ashenvale.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kerlonian Evershade
	-- {npc:11218} Kerlonian Evershade · {area:448} Grove of the Ancients · {area:442} Auberdine · {item:13536} Horn of Awakening · {zone:1439} Darkshore
	["{npc:11218} sleeps beside Arbal at the {area:448}, back north from the glaive (Druids: south along the road from {area:442}). His quest gives the {item:13536}, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of {zone:1439}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "От глефы вернитесь на север в локацию {area:448} (друидам: от города {area:442} идите на юг по дороге). Там рядом с Арбалом спит {npc:11218}. Взяв его задание, вы получите {item:13536}: трубите, чтобы разбудить его. По пути на юг к своей сумке на южном краю зоны {zone:1439} он снова засыпает.\nОсторожно: по сценарию на дороге вас ждут засады, по три противника в каждой.",
	-- {npc:11218} Kerlonian Evershade · {zone:1439} Darkshore · {npc:11219} Liladris Moonriver · {area:413} Maestra's Post
	["Escort {npc:11218} south along the road to his bag at the southern edge of {zone:1439}, then go on to {npc:11219} at {area:413}."] = "Вас ждёт {npc:11218}: сопроводите его на юг по дороге до его сумки на южном краю зоны {zone:1439}. Затем идите дальше: в локации {area:413} вас ждёт {npc:11219}.",

	-- Step 4: Bathran's Haunt: kill these as you meet them
	-- {area:411} Bathran's Haunt
	["{area:411}: kill these as you meet them"] = "{area:411}: убивайте их по пути",
	-- {area:411} Bathran's Haunt · {item:5366} Glowing Soul Gem
	["North of Maestra's Post, plant bundles lie around the ruins of {area:411}. Dark Strand cultists hold the ruins just south of them: any of them can drop the {item:5366}."] = "К северу от Заставы Мейстры вокруг руин ({area:411}) лежат пучки трав. Сектанты из клана Темной Нити удерживают руины чуть южнее: с любого из них может выпасть {item:5366}.",
	-- {quest:1010} Bathran's Hair
	["{quest:1010}, from the plant bundles"] = "{quest:1010}, из пучков трав",

	-- Step 6: Astranaar
	-- {area:413} Maestra's Post · {npc:3845} Shindrell Swiftfire · {npc:4079} Sentinel Thenysil · {npc:3996} Faldreas Goeth'Shael · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3996} just east of them, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Из локации {area:413} дорога выводит к распорядителю полетов. Там стоят {npc:3845} и {npc:4079}, чуть восточнее — {npc:3996}. В таверне вас ждёт {npc:3691}, а в здании за ней — {npc:3894}.",
	-- {npc:3996} Faldreas Goeth'Shael · {npc:3994} Keeper Albagorm · {area:467} Stonetalon Peak
	["{npc:3996}: for {npc:3994} at {area:467}, at the end of the Stonetalon trip"] = "{npc:3996} даёт задание. В конце похода в Когтистые горы его примет {npc:3994} в локации {area:467}.",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, in the inn"] = "{npc:3691}, в таверне",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {area:442} Auberdine
	["{npc:3691}: {quest:990}, from {area:442}"] = "{npc:3691}: {quest:990}, из места {area:442}",
	-- {npc:3691} Raene Wolfrunner · {npc:3987} Dal Bloodclaw
	["{npc:3691}: {npc:3987}, north of town, at the end of this visit"] = "{npc:3691} даёт задание. Цель — {npc:3987} к северу от города; займитесь им в конце этого визита.",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}, внутри",

	-- Step 7: Elune's Tear
	-- {area:415} Astranaar
	["The tears glow on the small isle east of {area:415}."] = "Слезы светятся на маленьком островке к востоку от места {area:415}.",

	-- Step 8: Astranaar
	-- {area:415} Astranaar · {npc:3894} Pelturas Whitemoon
	["Back to {area:415} on the way to the west: {npc:3894} is inside the building beyond the inn."] = "По пути на запад вернитесь в город {area:415}: в здании за таверной вас ждёт {npc:3894}.",

	-- Step 9: The Ruins of Stardust
	-- {area:415} Astranaar · {area:421} Mystral Lake
	-- plural, as words: Shadethicket Raincallers = {npc:3783} Shadethicket Raincaller
	["South-west from {area:415}: west of {area:421}, the stardust bushes grow among the ruins.\nCareful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp."] = "Из города {area:415} идите на юго-запад. К западу от водоёма {area:421}, среди руин, растут кусты звёздной пыли.\nОсторожно: среди кустов стоят призыватели дождя и древотесы из Тенистой чащи (22–24). Зачищайте по одному кусту, не бегите через лагерь.",

	-- Step 10: Ilkrud Magthrull
	-- {area:418} The Ruins of Stardust · {area:417} Fire Scar Shrine · {npc:3664} Ilkrud Magthrull
	["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Careful: two Felslayers (22-23) stand right beside {npc:3664} (24), a caster who summons voidwalkers once he is below half health. Pull the Felslayers away one at a time first, then interrupt {npc:3664} or kill him fast. If your class struggles at this level, bring a friend."] = "Точка отправления — {area:418}. Идите на северо-запад. Впереди — {area:417}; войдите с востока. Внутри на холме стоят {npc:3664} и его охрана. Осторожно: прямо рядом с двумя скверноубийцами (22–23) стоит {npc:3664} (24). Это заклинатель: когда у него остаётся меньше половины здоровья, он призывает демонов Бездны. Сначала выманите скверноубийц по одному. Затем ваша цель — {npc:3664}: прерывайте его заклинания или быстро убейте его. Если вашему классу на этом уровне тяжело, позовите друга.",

	-- Step 11: Shrine of Aessina
	-- {area:417} Fire Scar Shrine · {npc:3585} Therysil · {area:416} Shrine of Aessina
	["North of the {area:417}, {npc:3585} waits at the {area:416}."] = "К северу от {area:417} находится {area:416}, где вас ждёт {npc:3585}.",

	-- Step 12: Teronis' Corpse
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	-- was: ["Head west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Идите на запад к берегу озера ({area:441}). Труп Терониса лежит среди мурлоков из племени Соленой Слюны; с любого мурлока может выпасть {item:5463}."
	["North again to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Снова идите на север. Впереди — {area:441}. На берегу среди мурлоков из племени Соленой Слюны лежит Теронис. С любого мурлока может выпасть {item:5463}.",

	-- Step 13: Maestra's Post
	-- {area:413} Maestra's Post
	["North-east from the lake to {area:413}."] = "Идите от озера на северо-восток. Ваша цель — {area:413}.",
	-- {npc:3663} Delgren the Purifier · {zone:1440} Ashenvale
	["{npc:3663}: its circles are for your next {zone:1440} visit, at about 30"] = "{npc:3663}: оставьте круги на следующий визит в зону {zone:1440}, примерно на 30-м уровне",

	-- Step 14: The Zoram Strand
	-- {area:413} Maestra's Post · {area:414} Zoram Strand · {npc:3846} Talen
	["West from {area:413} to the coast, then north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Точка отправления — {area:413}. Идите на запад к побережью, затем на север. Ваша цель — {area:414}. На пляже разбил лагерь {npc:3846}. На побережье полно наг из клана Зловещего Хвоста.",
	-- {item:5424} Ancient Statuette
	["{item:5424}, in the ruins on the shore"] = "{item:5424}, в руинах на берегу",
	-- {item:5490} Wrathtail Head
	["{item:5490}: any Wrathtail naga on the strand"] = "{item:5490}: добыча с любой наги из клана Зловещего Хвоста на взморье",

	-- Step 16: Ruuzel
	-- {quest:1009} Ruuzel · {area:414} Zoram Strand
	["{quest:1009} and his Wrathtail guards stand on the small islet just off the northern tip of the {area:414}: swim across to it."] = "{quest:1009} и его стражи Гневохвостых стоят на маленьком островке у северной оконечности места {area:414}: доплывите до него.",

	-- Step 17: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {npc:4787} Argent Guard Thaelrid · {zone:1457} Darnassus
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal.\nInside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for {zone:1457}, which this route leaves to the Dungeons page."] = "{area:2797} – подземелье для группы из пяти игроков, примерно 22-30-й уровень; полное прохождение занимает около часа. Вход – затонувшие руины в северном конце побережья: спуститесь по лестнице в яму, проплывите по туннелям под стеной мимо синих кристаллов к порталу.\nВнутри: с наг и сатиров падают оскверненные стволы мозга для Гершалы. {npc:4787}, у костра в подводной боковой комнате рядом с залом Гамо-ры, дает задание для города {zone:1457}; этот маршрут оставляет его странице «Подземелья».",
	-- {quest:1275} Researching the Corruption
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{quest:1275}: Corrupted Brain Stems"] = "{quest:1275}: оскверненные стволы мозга",

	-- Step 19: Astranaar
	-- {area:415} Astranaar · {area:414} Zoram Strand · {npc:3845} Shindrell Swiftfire · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["Hearth to {area:415}, where your hearthstone is bound, or follow the road east from the {area:414}: {npc:3845} stands by the flight master, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Ваша цель — {area:415}: туда привязан ваш камень возвращения. Используйте его или идите на восток по дороге от {area:414}. У распорядителя полетов стоит {npc:3845}, в таверне — {npc:3691}, в здании за таверной — {npc:3894}.",
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845}: the Pridewings, on the way north through Stonetalon"] = "{npc:3845}: величавые виверны, по пути на север через Когтистые горы",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}: the Foulweald, after Stonetalon"] = "{npc:3691}: племя Гиблой Чащи, после Когтистых гор",

	-- Step 20: Stonetalon Mountains
	-- {area:421} Mystral Lake · {area:1276} Talondeep Path · {area:461} Windshear Crag · {area:2160} Windshear Mine
	["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, north of the {area:2160}."] = "Идите на юг мимо места {area:421} в туннель ({area:1276}); он выходит здесь: {area:461} (Когтистые горы), к северу от места {area:2160}.",

	-- Step 21: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "{npc:4276} нуждается в защите. На этом уровне одному тяжело: поищите группу для задания. Если вы одни, пропустите его.\n{npc:4276} добывает руду под землёй. На восточном краю утёса находится {area:2160}: пройдите мимо кобольдов (19–23-го уровня) и спуститесь до самого низа. Поговорите с рудокопом и защищайте его пять минут, пока он работает. На него волнами нападут не меньше дюжины кобольдов: сначала бойцы ближнего боя, затем заклинатели. Кобольды из самого рудника тоже возрождаются и вступают в бой. Если рудокоп погибнет, задание будет провалено.",
	["Below ground"] = "Под землей",
	-- {npc:4276} Piznik
	["Keep {npc:4276} alive while he mines, below ground"] = "Пока {npc:4276} добывает руду под землёй, не дайте ему погибнуть",

	-- Step 22: Windshear Crag
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle · {area:1076} Webwinder Path
	["{npc:4080} and {npc:4077} camp on the {area:1076}, south-west of the mine."] = "К юго-западу от рудника проходит {area:1076}. Там разбили лагерь {npc:4080} и {npc:4077}.",

	-- Step 23: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle
	["His hut stands just north of {npc:4080} and {npc:4077}."] = "Его хижина стоит чуть севернее лагеря, где расположились {npc:4080} и {npc:4077}.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, внутри",

	-- Step 24: Ziz Fizziks
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, внутри",

	-- Step 25: Windshear Crag: kill these as you meet them
	-- {area:461} Windshear Crag
	["{area:461}: kill these as you meet them"] = "{area:461}: убивайте их по пути",
	-- {area:461} Windshear Crag
	["The Venture Co. clear the forest of {area:461}. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints."] = "Торговая компания вырубает лес ({area:461}). Лесорубы и лесозаготовители работают повсюду; операторы управляют крошшерами, у одного из них чертежи.",

	-- Step 26: Webwinder Path
	["Inside"] = "Внутри",

	-- Step 27: Night Elf Courier
	-- {area:1076} Webwinder Path · {npc:16458} Innkeeper Faralia · {area:467} Stonetalon Peak
	["West from the {area:1076} along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and {npc:16458} at {area:467}, at the end of the road north, takes them."] = "Точка отправления — {area:1076}. Идите по дороге на запад мимо склонов, где гнездятся величавые виверны. На западной стороне склонов у дороги ждёт курьер. Его припасы выпадают с величавых виверн. Отнесите их на север до конца дороги. Там находится {area:467}, а припасы примет {npc:16458}.",

	-- Step 28: The Pridewings
	["The Pridewings"] = "Величавые виверны",
	-- {npc:5928} Sorrow Wing
	-- plural, as words: Pridewing Wyverns = {npc:4012} Pridewing Wyvern
	["Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road.\nCareful: {npc:5928}, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone."] = "Величавые виверны (21–22) и величавые консорты (22–23) гнездятся на склонах по обе стороны дороги, а величавые небесные охотники (23–24) — чуть дальше к северо-востоку. Ядовитые железы и припасы курьера выпадают с любой из этих виверн. Начните с консортов рядом с курьером и двигайтесь обратно вдоль дороги.\nОсторожно: над склонами виверн и дорогой на север летает {npc:5928}, редкая элитная виверна (27). Не трогайте её.",

	-- Step 29: Stonetalon Peak
	-- {area:467} Stonetalon Peak · {npc:3994} Keeper Albagorm · {npc:16458} Innkeeper Faralia
	["North along the road to {area:467}: {npc:3994} stands by the flight master, {npc:16458} in the inn just west of them."] = "Идите на север по дороге. Впереди — {area:467}. У распорядителя полетов стоит {npc:3994}, а в таверне чуть западнее них — {npc:16458}.",
	-- {npc:16458} Innkeeper Faralia
	["{npc:16458}, in the inn"] = "{npc:16458}, в таверне",

	-- Step 30: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "Летите сюда: {area:415}",
	-- {area:467} Stonetalon Peak
	["{area:467} flight master"] = "Распорядитель полетов — {area:467}",

	-- Step 31: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845} stands by the flight master where you land."] = "{npc:3845} стоит у распорядителя полетов там, где вы приземлитесь.",

	-- Step 32: The Foulweald
	["The Foulweald"] = "Гиблая Чаща",
	-- {area:415} Astranaar
	["South-east from {area:415}, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner.\nCareful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time."] = "Точка отправления — {area:415}. Идите на юго-восток, держась южнее дороги. В лесу живут фурболги из племени Гиблой Чащи. В северо-западной части леса дозорный и урсы охраняют Логово.\nОсторожно: дозорный и урсы (24–25) стоят у Логова вместе. Выманивайте их по одному.",

	-- Step 33: Gleaming Crescent Pendant
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	-- plural, as words: Shadethicket Bark Rippers = {npc:3784} Shadethicket Bark Ripper
	["South-east of the Foulweald, the {object:669176} lies in the grass: {npc:3961}, in {area:415}'s inn, takes it.\nCareful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up."] = "К юго-востоку от фурболгов из племени Гиблой Чащи в траве лежит {object:669176}. Пункт назначения — {area:415}: в таверне подвеску примет {npc:3961}.\nОсторожно: в нескольких шагах от подвески стоят два кородера из чащобы (26–27). Прежде чем подобрать подвеску, выманите их по одному.",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}: для NPC {npc:3961} ({area:415})",

	-- Step 34: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at the {area:420} on the east shore of {area:421}, where Befouled Water Elementals (23-25) wade. {npc:12759}, a level 27 water elemental, walks the west shore among them."] = "Вас ждёт {npc:3885}. Ориентир — {area:420} на восточном берегу водоёма {area:421}. На мелководье бродят осквернённые элементали воды (23–25). На западном берегу среди них ходит {npc:12759}, элементаль воды 27-го уровня.",
	["Underwater"] = "Под водой",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "Убивайте элементалей ради 5 неповрежденных браслетов элементаля, затем используйте {item:5456}",

	-- Step 35: Dal Bloodclaw
	-- {area:421} Mystral Lake · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["North from {area:421}, past {area:415}'s east side, to the Thistlefur camp: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone."] = "Точка отправления — {area:421}. Идите на север к лагерю племени Колючего Меха, оставив {area:415} к западу от себя. Фурболгами в лагере командует {npc:3987}. Затем возвращайтесь на юг. Ваша цель — {area:415}.\nОсторожно: Дал 25-го уровня. Когда вы его выманиваете, ближайшие фурболги обычно тоже вступают в бой. Сначала убейте тех, кто стоит на его пути, чтобы сразиться с ним один на один.",

	-- Step 36: Astranaar
	-- {npc:3987} Dal Bloodclaw · {area:415} Astranaar · {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn
	["South from {npc:3987}'s camp to {area:415}: {npc:3691} and {npc:3961} are in the inn, the flight master at the west end."] = "Идите на юг от лагеря, которым командует {npc:3987}. Ваша цель — {area:415}. В таверне вас ждут {npc:3691} и {npc:3961}, а на западной окраине — распорядитель полетов.",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}, в таверне",

	-- Step 37: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Летите сюда: {area:442}",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "Распорядитель полетов: {area:415}",

	-- Step 38: Terenthis
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master, at the east end of the main street. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock."] = "{npc:3693} стоит рядом с распорядителем полетов, в восточном конце главной улицы. Задания {quest:990} еще нет? Подождите минуту после сдачи: {npc:3694} подходит к NPC {npc:3693} вскоре после того, как сдано задание на сопровождение Волкора. Также ее можно найти, сменив слой. Затем возвращайтесь на запад к причалу.",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}: сопровождение Волкора в конце гайда по зоне {zone:1439}",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar · {zone:1440} Ashenvale
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415} on your next {zone:1440} visit"] = "{npc:3694}, когда придет: {quest:990}, для NPC {npc:3691} в {area:415} при следующем визите в зону {zone:1440}",

	-- Step 39: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Корабль: {area:150}",

	-- Step 40: To Menethil Harbor
	-- {area:150} Menethil Harbor
	["To {area:150}"] = "В место {area:150}",

	-- Step 41: Menethil Harbor
	-- {npc:1242} Karl Boran · {npc:2094} James Halloran · {npc:2086} Valstag Ironjaw · {npc:1239} First Mate Fitzsimmons · {npc:1480} Caitlin Grassman · {npc:2111} Sida · {npc:2096} Tarrel Rockweaver
	["Off the boat, walk up the pier: {npc:1242} on the pier, {npc:2094} by the docks to the north, {npc:2086} in the keep, the inn ({npc:1239}) east of it with {npc:1480} and {npc:2111} beside it, {npc:2096} by the north gate on the way out east."] = "Сойдите с корабля и пройдите по пирсу. На пирсе стоит {npc:1242}, у доков к северу — {npc:2094}, в крепости — {npc:2086}. К востоку от крепости находится таверна: внутри — {npc:1239}, рядом с таверной — {npc:1480} и {npc:2111}. По пути на восток у северных ворот вас ждёт {npc:2096}.",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}, на пирсе к северу от таверны",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, by the keep; inside"] = "{npc:2086}: внутри крепости",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}, в таверне",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}: a flagon of the inn's mead"] = "{npc:1239}: кружка медовухи из таверны",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}: продает {npc:1464}",
	-- {npc:1239} First Mate Fitzsimmons · {zone:1437} Wetlands
	["{npc:1239}: the Cursed Crew is for your next {zone:1437} visit, at about 29"] = "{npc:1239}: оставьте «Проклятую команду» на следующий визит в зону {zone:1437}, примерно на 29-м уровне",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}: he won't offer 305 while you carry it"] = "{npc:2096}: пока у вас это задание, он не предложит задание 305",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}, by the north gate"] = "{npc:2096}, у северных ворот",

	-- Step 42: Spoils of War
	-- {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["Timber and iron piles lie around the keep and along the harbor's walls. Careful: {npc:270589}, a level 31 elite, roams the {zone:1437}' shores and roads: if it comes by, give it room."] = "Груды бревен и железа лежат вокруг крепости и вдоль стен гавани. Осторожно: {npc:270589}, элитный противник 31-го уровня, бродит по берегам и дорогам ({zone:1437}): если он появится рядом, уступите ему дорогу.",

	-- Step 43: Bluegill Marsh
	-- {npc:1259} Gobbler
	-- plural, as words: Bluegill Murlocs = {npc:1024} Bluegill Murloc
	["Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; {npc:1259} walks with a pack in the middle of it."] = "Идите вдоль побережья на север из Гавани Менетилов. Болото полно мурлоков из племени Синежабрых; {npc:1259} бродит со стаей посреди него.",

	-- Step 44: Young crocolisks
	["Young crocolisks"] = "Молодые кроколиски",
	-- {zone:1437} Wetlands
	-- plural, as words: Young Wetlands Crocolisks = {npc:1417} Young Wetlands Crocolisk
	["From the marsh head east across the {zone:1437}. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Из болота идите на восток через зону {zone:1437}. Молодые болотные кроколиски прячутся в прудах к северу от раскопок.",

	-- Step 45: Whelgar's Excavation Site
	["The excavation site sits on the hill south of the road."] = "Раскопки находятся на холме к югу от дороги.",
	-- {npc:1076} Merrin Rockweaver
	["{npc:1076}, below ground"] = "{npc:1076}, под землей",

	-- Step 46: The raptor hills
	["The raptor hills"] = "Холмы ящеров",
	-- {npc:1021} Mottled Screecher
	-- plural, as words: Mottled Raptors = {npc:1020} Mottled Raptor · Mottled Screechers = {npc:1021} Mottled Screecher
	["Mottled Raptors and Screechers roam the hills west of the excavation site.\nCareful: Once a {npc:1021} drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight."] = "На холмах к западу от раскопок бродят крапчатые ящеры и крапчатые крикуны.\nОсторожно: {npc:1021} зовёт на помощь существ в радиусе 20 м, когда у него остаётся 30% здоровья. Крапчатые крикуны часто ходят по трое, а на их зов в бой могут вступить и другие ящеры.",
	-- {npc:1021} Mottled Screecher · {npc:270589} Nightveiled Rotheap
	["{npc:1021}; careful: {npc:270589}, a level 31 elite, roams these hills"] = "{npc:1021}; осторожно: по этим холмам бродит {npc:270589}, элитный противник 31-го уровня",

	-- Step 47: Ormer Ironbraid
	-- {npc:1078} Ormer Ironbraid · {zone:1437} Wetlands
	["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 29"] = "{npc:1078}: оставьте крупных ящеров в долине к западу от раскопок на следующий визит в зону {zone:1437}, примерно на 29-м уровне",

	-- Step 48: The Green Belt
	-- {npc:2093} Einar Stonegrip · {npc:1244} Rethiel the Greenwarden
	["{npc:2093} camps by the road; {npc:1244} stands farther east, by the river."] = "{npc:2093} стоит лагерем у дороги; {npc:1244} стоит восточнее, у реки.",

	-- Step 49: Thelgen Rock
	-- {area:1021} Thelgen Rock
	-- plural, as words: Cave Stalkers = {npc:4040} Cave Stalker · Leech Stalkers = {npc:1111} Leech Stalker · Highland Lurkers = {npc:260804} Highland Lurker
	["Cave Stalkers and Leech Stalkers fill {area:1021}, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites."] = "Пещерные ловцы и ловцы-кровопийцы заполняют {area:1021}, пещеру к юго-востоку от раскопок. Осторожно: среди них по той же пещере ходят горные скрытни и ужасы, элитные противники 28-го уровня: выманивайте ловцов по одному и держитесь подальше от элитных.",

	-- Step 50: The Algaz Gauntlet
	-- {area:1021} Thelgen Rock · {area:836} Dun Algaz · {npc:2086} Valstag Ironjaw · {area:2103} Menethil Keep
	-- plural, as words: Dragonmaw Scouts = {npc:2103} Dragonmaw Scout
	["South from {area:1021} to the {area:836} pass for Dragonmaw Scouts and Grunts (19-21), then head north-east to the Mosshide gnolls. {npc:2086} takes the hand-in back in {area:2103}."] = "Отправляйтесь на юг: начальная точка — {area:1021}, цель — перевал {area:836}. Там убейте разведчиков и рубак клана Драконьей Пасти (19–21), затем идите на северо-восток к гноллам из стаи Мохошкуров. Вернитесь в крепость: место сдачи — {area:2103}, задание принимает {npc:2086}.",
	-- {area:836} Dun Algaz
	["Traverse {area:836}"] = "Пройдите через перевал {area:836}",

	-- Step 51: The Mosshide gnolls
	["The Mosshide gnolls"] = "Гноллы из стаи Мохошкуров",
	-- {area:1025} The Green Belt
	-- plural, as words: Mosshide Gnolls = {npc:1007} Mosshide Gnoll
	["Mosshide Gnolls and Mongrels hold the hills south-east of the {area:1025}."] = "Гноллы и полукровки из стаи Мохошкуров удерживают холмы к юго-востоку от места {area:1025}.",

	-- Step 52: Rethiel the Greenwarden
	-- {area:309} Ironbeard's Tomb · {npc:1244} Rethiel the Greenwarden · {zone:1437} Wetlands
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["Its flint comes from the Mosshide Fenrunners on the way to {area:309}; {npc:1244} takes it on your next {zone:1437} visit"] = "По пути к месту {area:309} соберите кремень с болотников из стаи Мохошкуров. Когда снова будете в зоне {zone:1437}, его примет {npc:1244}",

	-- Step 53: Ironbeard's Tomb
	-- {npc:1244} Rethiel the Greenwarden · {area:309} Ironbeard's Tomb · {area:205} Dun Modr · {item:3349} Sida's Bag · {area:1025} The Green Belt
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Monstrous Oozes = {npc:1033} Monstrous Ooze · Crimson Oozes = {npc:1031} Crimson Ooze · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["North-west from {npc:1244}: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of {area:309} drop flint, almost every one. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Careful: Black and Crimson Oozes also drop {item:3349}. Pull those instead of fighting the larger Monstrous Oozes (25–26).\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244} and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "От места, где стоит {npc:1244}, идите на северо-запад. У реки, к юго-западу от места {area:309}, кремень падает почти с каждого болотника и зверолова из стаи Мохошкуров (22–24). Внутри {area:309} полно черных, багровых и чудовищных слизнюков. Гробница чуть западнее дороги на {area:205}, к северу от лагеря Эйнара. Учтите: с черных и багровых слизнюков тоже падает {item:3349}. Выманивайте их и не связывайтесь с более крупными чудовищными слизнюками (25–26).\nОсторожно: по зоне {area:1025}, там, где стоит {npc:1244}, и севернее бродят разъяренные гнилокогти (25–26). Пересеките эту зону и выйдите к реке, не ищите здесь кремень. На холмах к северо-западу от лагеря болотников стоят громилы, мистики и вожаки из стаи Мохошкуров (24–27).",
	-- {item:2611} Crude Flint
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["{item:2611}: the Mosshide Fenrunners and Trappers by the river"] = "{item:2611}: болотники и звероловы из стаи Мохошкуров у реки",

	-- Step 54: Menethil
	["Menethil"] = "Гавань Менетилов",
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2096} Tarrel Rockweaver · {npc:2111} Sida · {npc:1480} Caitlin Grassman · {npc:2086} Valstag Ironjaw · {npc:2094} James Halloran · {npc:1242} Karl Boran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road into Menethil: {npc:2096} by the road in at the north gate, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "Если ваш дом — {area:2104}, используйте камень возвращения: пункт назначения — {area:150}. Иначе идите по дороге на запад в Гавань Менетилов. У дороги при входе через северные ворота стоит {npc:2096}, в таверне — {npc:2111} и {npc:1480}, в крепости — {npc:2086}, на западной стороне у доков — {npc:2094}, на причале к северу от таверны — {npc:1242}.",
	-- {npc:1480} Caitlin Grassman
	["{npc:1480}, inside"] = "{npc:1480}, внутри",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, in the keep"] = "{npc:2086}, в крепости",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier"] = "{npc:1242} – на пристани",

	-- Step 55: Valstag Ironjaw
	-- {npc:2086} Valstag Ironjaw · {area:2103} Menethil Keep · {quest:98197} Spoils of War
	["{npc:2086} stands inside {area:2103}, right beside your {quest:98197} hand-in."] = "{npc:2086} стоит внутри {area:2103}, прямо у места сдачи задания «{quest:98197}».",

	-- Step 56: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Лететь в {area:1537}",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn: you have both flight paths since your first trip east."] = "{npc:1571} — распорядитель полетов у таверны в Гавани Менетилов. Оба маршрута полета у вас открыты с первого похода на восток.",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "Распорядитель полетов: {area:150}",

	-- Step 57: Ironforge
	-- {object:32372} Great Forge · {npc:4081} Lomac Gearstrip · {object:171524} Tinker Town · {area:2257} Deeprun Tram
	["The gryphons land in the {object:32372}. {npc:4081} stands in {object:171524}, east of it, by the {area:2257}."] = "Место посадки грифонов — {object:32372}. К востоку от кузни находится {object:171524}. Там, рядом с {area:2257}, стоит {npc:4081}.",
	-- {item:4371} Bronze Tube · {area:42} Darkshire · {npc:5175} Gearcutter Cogspinner · {npc:4081} Lomac Gearstrip
	["{item:4371}, for Look to the Stars in {area:42}: {npc:5175}, beside {npc:4081}, sometimes has one"] = "{item:4371} нужна для задания «Взгляни на звезды» в городке {area:42}. Ею иногда торгует {npc:5175}, рядом стоит {npc:4081}",
	-- {item:5352} Book: The Powers Below · {zone:1439} Darkshore · {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["Only with {item:5352} from {zone:1439}: {npc:2786}, the {object:32383}"] = "Только если у вас есть {item:5352} из зоны {zone:1439}: {npc:2786}, {object:32383}",

	-- Step 58: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Пока вы здесь: выучите {spell:197} у {npc:11865} ({object:32359}, 10 серебра); двуручное оружие быстрее всего прокачивает воина.",

	-- Step 59: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Пока вы здесь: выучите {spell:199} у {npc:11865} ({object:32359}, 10 серебра); двуручное оружие быстрее всего прокачивает воина.",

	-- Step 60: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "Пока вы здесь: выучите {spell:197} у {npc:11865} ({object:32359}, 10 серебра); двуручное оружие быстрее всего прокачивает паладина.",

	-- Step 61: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Поезд до {zone:1453}",

	-- Step 62: Sprite Jumpsprocket
	-- {quest:92748} Explosive Consultation · {zone:1432} Loch Modan · {object:28027} Dwarven District · {npc:11026} Sprite Jumpsprocket
	["Still carrying {quest:92748} (you used your Hearthstone at the end of {zone:1432})? The tram comes in at the {object:28027}, where {npc:11026} stands."] = "Задание {quest:92748} еще у вас (вы использовали камень возвращения в конце гайда по зоне {zone:1432})? Поезд прибывает в район {object:28027}, где стоит {npc:11026}.",

	-- Step 63: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1432} Loch Modan
	["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of the {zone:1432} guide; this is for a character still carrying it.)"] = "Остановка поезда — {object:28027}. Идите на запад: ваша цель — {object:2098}. На восточной стороне площади стоит {npc:1646}. (По маршруту его письмо сдают в конце гайда «{zone:1432}». Этот шаг нужен, только если письмо еще у вас.)",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: письмо Тандриса из места {area:442}",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine · {zone:1437} Wetlands
	["For {npc:3649}, back in {area:442} (the {zone:1437} guide)"] = "Получатель — {npc:3649}, место сдачи — {area:442} (гайд «{zone:1437}»)",

	-- Step 64: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "Письмо Тандриса уже у NPC {npc:1646}: его ответ ждет на восточной стороне места {object:2098}.",

	-- Step 65: Cathedral Square
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:376} High Priestess Laurena
	["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:376} is in the Cathedral of Light."] = "Остановка поезда — {object:28027}. Идите на запад: ваша цель — {object:2098}. В Соборе Света вас ждет {npc:376}.",
	-- {npc:376} High Priestess Laurena · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}: сдается NPC {npc:11406} ({zone:1455}), позже",
	-- {npc:376} High Priestess Laurena · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}: сдается NPC {npc:258785} ({zone:1455}), позже",
	-- {npc:376} High Priestess Laurena · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}: сдается NPC {npc:11401} ({zone:1457}), позже",

	-- Step 66: Master Mathias Shaw
	-- {object:2100} Old Town
	["Mathias Shaw is at SI:7 in {object:2100}, south of the Keep."] = "Матиас Шоу находится в штабе ШРУ, район {object:2100}, к югу от крепости.",
	-- {npc:332} Master Mathias Shaw · {npc:7024} Agent Kearnen · {zone:1436} Westfall · {zone:1431} Duskwood
	["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}'s second loop"] = "Задание дает {npc:332}, принимает {npc:7024} в зоне {zone:1436}. Сдайте в конце второго круга по зоне {zone:1431}",

	-- Step 67: Collin Mauren
	-- {object:2164} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{object:2164} is in the {object:2101}. Warlocks: {npc:6122} is in its cellar."] = "{object:2164} находится здесь: {object:2101}. Чернокнижникам: {npc:6122} – в его подвале.",
	-- {npc:6122} Gakin the Darkbinder · {npc:6244} Takar the Seer · {zone:1413} Barrens
	["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}: сдается NPC {npc:6244} ({zone:1413}), позже",

	-- Step 68: Trade District
	-- {zone:1453} Stormwind · {zone:1431} Duskwood
	["Next: training in {zone:1453}, then the road east through Elwynn and south to {zone:1431}."] = "Дальше — обучение в городе {zone:1453}. Затем идите по дороге на восток через Элвиннский лес и на юг в зону {zone:1431}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north from the glaive (Druids: south along the road from {area:442}) to the {area:448}, where {npc:11218} sleeps beside Arbal. Take his quest: it gives you the {item:13536}. Use the horn to wake him and lead him south along the road to his bag at the southern edge of {zone:1439}; blow it again whenever he falls asleep. Then go on to {npc:11219} at {area:413}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "Возвращайтесь на север от глефы (друиды: на юг по дороге от места {area:442}) сюда: {area:448}, где рядом с Арбалом спит {npc:11218}. Возьмите его задание: оно дает вам предмет {item:13536}. Используйте рог, чтобы разбудить его, и ведите его на юг по дороге к его сумке на южной окраине зоны {zone:1439}; трубите в рог снова каждый раз, когда он засыпает. Затем идите к NPC {npc:11219} ({area:413}).\nОсторожно: на дороге нападают засады по три противника.",
	-- ["Back north through the {area:1276}: west of {area:421}, the stardust bushes grow among the ruins."] = "Назад на север через {area:1276}: к западу от места {area:421} среди руин растут кусты, покрытые звездной пылью.",
	-- ["Back to the Cathedral of Light: {npc:928} stands inside."] = "Вернитесь в Собор Света: {npc:928} стоит внутри.",
	-- ["Back west along the road from {npc:3916}, {area:415} is on the way to {npc:3664}: {npc:3894} is inside the building beyond the inn."] = "Назад на запад по дороге от NPC {npc:3916}: {area:415} по пути к NPC {npc:3664}. {npc:3894} в здании за таверной.",
	-- ["Black Oozes"] = "Черные слизнюки",
	-- ["Black Oozes creep through the marsh north of the {area:1025} road, west of {npc:2093}'s camp. Any ooze may hold {npc:2111}'s bag."] = "Черные слизнюки ползают по болоту к северу от дороги ({area:1025}), к западу от лагеря {npc:2093}. В любом слизнюке может оказаться сумка NPC {npc:2111}.",
	-- ["Cathedral of Light"] = "Собор Света",
	-- ["Dragonmaw camp"] = "Лагерь Драконьей Пасти",
	-- ["Escort Kerlonian to {area:413} in {zone:1440}."] = "Проводите Керлониана сюда: {area:413} ({zone:1440}).",
	-- ["Escort {npc:11218} to {area:413} in {area:331}."] = "Проводите NPC {npc:11218} сюда: {area:413} ({area:331}).",
	-- ["Fen Creepers"] = "Трясинные ползуны",
	-- ["Fen Creepers hide in the marsh pools north-west of the {area:1025}."] = "Трясинные ползуны прячутся в болотных прудах к северо-западу от места {area:1025}.",
	-- ["Follow the coast north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Идите вдоль побережья на север к {area:414}. {npc:3846} стоит лагерем на пляже; берег кишит нагами из клана Зловещего Хвоста.",
	-- ["Follow the road east to the {area:419}; {npc:3916} stands by the moonwell."] = "Идите по дороге на восток сюда: {area:419}; {npc:3916} стоит у лунного колодца.",
	-- ["Follow the road north to {area:205}, at the foot of the {area:881}. {npc:1071} stands in the dwarves' camp."] = "Идите по дороге на север сюда: {area:205}, у подножия моста ({area:881}). {npc:1071} стоит в лагере дворфов.",
	-- ["Follow the road south-east to {area:415}, on the island in the lake."] = "Идите по дороге на юго-восток сюда: {area:415}, на остров посреди озера.",
	-- ["For Bolvar Fordragon in {object:2117}: keep it"] = "Для Верховного лорда Болвара Фордрагона ({object:2117}): сохраните",
	-- ["For the giant crocolisks of the north coast, on your next visit"] = "Для огромных болотных кроколисков северного побережья, в следующий раз",
	-- ["For {npc:2228} in {area:271}: keep it"] = "Для NPC {npc:2228} ({area:271}): сохраните",
	-- ["From {area:17203} take the boat to {area:442}; {npc:3649} stands at the north end of the village. Then ride south along the road through {zone:1439}."] = "Из места {area:17203} плывите на корабле сюда: {area:442}; {npc:3649} стоит в северной части деревни. Затем скачите на юг по дороге через зону {zone:1439}.",
	-- ["Head west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Идите на запад к берегу озера ({area:441}). Труп Терониса лежит среди мурлоков из племени Соленой Слюны; с любого мурлока может выпасть {item:5463}.",
	-- ["Hearth to Menethil"] = "Камень возвращения: Гавань Менетилов",
	-- ["Hearthstone on cooldown? Ride back north through the {area:1276}."] = "Камень возвращения еще не готов? Скачите обратно на север через {area:1276}.",
	-- ["Kerlonian sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {zone:1440} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep."] = "Керлониан спит здесь: {area:448}, на юге зоны {zone:1439}. Используйте {item:13536}, чтобы разбудить его, и ведите его на юг по дороге в зону {zone:1440} к NPC {npc:11219} ({area:413}); трубите в рог снова каждый раз, когда он засыпает.",
	-- ["Mosshide Fenrunners and Mistweavers roam the riverbanks just west and south of {npc:1244}; almost every one drops flint."] = "Бегуны топей и туманоплеты из стаи Мохошкуров бродят по берегам реки чуть западнее и южнее {npc:1244}; почти с каждого падает кремень.",
	-- ["Mottled Raptors and Screechers roam the hills west of the excavation site."] = "Крапчатые ящеры и крикуны бродят по холмам к западу от раскопок.",
	-- ["Next: fly to {area:42}."] = "Далее: летите сюда: {area:42}.",
	-- ["Only if you looted {quest:337} in {zone:1431}"] = "Только если вы добыли {quest:337} в зоне {zone:1431}",
	-- ["Raptor valley"] = "Долина ящеров",
	-- ["Ride east along the {zone:1437} road, south through {area:836} into {zone:1432} and west through the tunnel into {zone:1426} to {area:1537}."] = "Скачите на восток по дороге ({zone:1437}), на юг через {area:836} в зону {zone:1432} и на запад через туннель в зону {zone:1426} сюда: {area:1537}.",
	-- ["South of the murlocs, {npc:3585} waits at the {area:416}."] = "К югу от мурлоков {npc:3585} ждет здесь: {area:416}.",
	-- ["Take the boat from {area:17203} to {area:442} and fly to {area:702}; {npc:11401} is in the Temple of the Moon. Then fly back to {area:442}."] = "Плывите на корабле из места {area:17203} сюда: {area:442} и летите сюда: {area:702}; {npc:11401} находится в Храме Луны. Затем летите обратно сюда: {area:442}.",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then fly to {area:702} (by way of {area:442})."] = "Плывите на корабле: {area:17203} → {area:442}. Соедините две половинки, чтобы получить предмет {item:15885}, и примените {spell:18960}: {npc:11802} находится здесь: {area:2361}. Затем летите сюда: {area:702} (через {area:442}).",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then {npc:11800} in {area:2361} flies Druids straight to {area:702}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Плывите на корабле: {area:17203} → {area:442}. Соедините две половинки, чтобы получить предмет {item:15885}, и примените {spell:18960}: {npc:11802} находится здесь: {area:2361}. Затем NPC {npc:11800} ({area:2361}) доставит друида прямо сюда: {area:702}. {npc:11802} стоит наверху в своем здании: поднимитесь внутри, Стрелка не различает этажи.",
	-- ["Take the portal up to the {area:1658}, then fly back to {area:442}."] = "Поднимитесь через портал сюда: {area:1658}, затем летите обратно сюда: {area:442}.",
	-- ["Take the {area:2257} from {object:171524} to {zone:1453}'s {object:28027}, then walk to the {object:2098}."] = "Сядьте на поезд ({area:2257}) в месте {object:171524} до места {object:28027} ({zone:1453}), затем идите сюда: {object:2098}.",
	-- ["The Bluegill hovels"] = "Хижины Синежабрых",
	-- ["The Dragonmaw camp lies south of the road, just west of the {area:1025}: Raiders, Swamprunners and Bonewarders. {npc:2092}'s quest in {zone:1426} needs level 28."] = "Лагерь Драконьей Пасти находится к югу от дороги, чуть западнее места {area:1025}: налетчики, болотные бегуны и костостражи. Для задания NPC {npc:2092} ({zone:1426}) нужен 28-й уровень.",
	-- ["The Foulweald furbolgs live in the woods south of the road, south-east of {area:415}. The Den Watcher and the Ursas guard the den."] = "Фурболги из племени Гиблой Чащи живут в лесу к югу от дороги, к юго-востоку (ориентир: {area:415}). Логово охраняют дозорный и ведмеди.",
	-- ["The bigger raptors hunt in the valley just west of the dig."] = "Крупные ящеры охотятся в долине чуть западнее раскопок.",
	-- ["The excavation site sits on the hill south of the road."] = "Раскопки находятся на холме к югу от дороги.",
	-- ["The raptor hills"] = "Холмы ящеров",
	-- ["The {area:1025}"] = "{area:1025}",
	-- ["Three containers in the murloc hovels, south to north: the {object:261}, then the {object:142151}, then the {object:259} at the north end."] = "Три контейнера в хижинах мурлоков, с юга на север: {object:261}, затем {object:142151}, затем {object:259} в северной части.",
	-- ["Venture Co. loggers"] = "Лесорубы Торговой компании",
	-- ["grind on Dragonmaw Raiders and Swamprunners at the Dragonmaw camp, {zone:1437}"] = "убивайте налетчиков и болотных бегунов из клана Драконьей Пасти в их лагере ({zone:1437})",
	-- ["{item:15885}: join the two halves"] = "{item:15885}: соедините две половинки",
	-- ["{npc:11218} sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {area:331} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep.\nCareful: Scripted ambushes of three mobs each attack along the road: furbolgs on the {zone:1439} stretch and undead nearer {area:413}."] = "{npc:11218} спит здесь: {area:448}, на юге зоны {zone:1439}. Используйте {item:13536}, чтобы разбудить его, и ведите его на юг по дороге в зону {area:331} к NPC {npc:11219} ({area:413}); трубите в рог снова каждый раз, когда он засыпает.\nОсторожно: на дороге нападают засады по три противника: фурболги на участке в зоне {zone:1439} и нежить ближе к месту {area:413}.",
	-- ["{npc:11406} and {npc:258785} are in the {object:32386}, in the {object:32362}."] = "{npc:11406} и {npc:258785} находятся здесь: {object:32386} ({object:32362}).",
	-- ["{npc:1242}: for {npc:2104} in the keep"] = "{npc:1242}: для NPC {npc:2104} в крепости",
	-- ["{npc:1242}: offered once {quest:286} (286) is handed in; for {npc:2104} in the keep"] = "{npc:1242}: доступно после сдачи задания {quest:286} (286); для NPC {npc:2104} в крепости",
	-- ["{npc:1440}, in the Royal Library"] = "{npc:1440}, в королевской библиотеке",
	-- ["{npc:1444}, in the {object:2098}"] = "{npc:1444}, {object:2098}",
	-- ["{npc:1573}, in the {object:32372}"] = "{npc:1573}, {object:32372}",
	-- ["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: письмо Тандриса из места {area:442}",
	-- ["{npc:2094}, by the north gate"] = "{npc:2094}, у северных ворот",
	-- ["{npc:2097}, by the north gate"] = "{npc:2097}, у северных ворот",
	-- ["{npc:2104} stands in {area:2103}, a short walk from {npc:1242}."] = "{npc:2104} стоит здесь: {area:2103}, недалеко от NPC {npc:1242}.",
	-- ["{npc:2104}, on the top floor of the keep"] = "{npc:2104}, на верхнем этаже крепости",
	-- ["{npc:3649}: Alexston's reply"] = "{npc:3649}: ответ Алекстона",
	-- ["{npc:3664} and his voidwalkers hold the {area:412} south of the shrine. Pull his guards first."] = "{npc:3664} и его демоны Бездны удерживают {area:412} к югу от святилища. Сначала выманите его стражей.",
	-- ["{npc:3693} stands by the flight master, at the east end of the main street; then back west to the dock."] = "{npc:3693} стоит у распорядителя полетов в восточном конце главной улицы; затем назад на запад к причалу.",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals wade in the lake. Careful: {npc:12759}, a level 27 water elemental, walks the lake among them; she drops the bracers too, but the small elementals are the safer kills at this level."] = "{npc:3885} стоит здесь: {area:420}, на восточном берегу места {area:421}. В озере бродят злобные элементали воды. Осторожно: среди них по озеру ходит {npc:12759}, элементаль воды 27-го уровня; с нее тоже падают наручи, но на этом уровне безопаснее убивать маленьких элементалей.",
	-- ["{npc:3987} (25) leads the Thistlefur furbolgs at the camp north of {area:415}. Clear his guards first, one at a time.\nCareful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone."] = "{npc:3987} (25) возглавляет фурболгов из племени Колючего Меха в лагере к северу от места {area:415}. Сначала перебейте его стражей по одному.\nОсторожно: фурболги рядом с ним обычно вступают в бой, когда вы его выманиваете. Если сначала перебить тех, что стоят на его пути, можно сразиться с ним один на один.",
	-- ["{npc:4201}, in the hut north of them"] = "{npc:4201}, в хижине к северу от них",
	-- ["{npc:4276} mines in the {area:2160} at the east end of the crag. Talk to him and fend off the Venture Co. raiders while he mines."] = "{npc:4276} добывает руду здесь: {area:2160}, в восточной части утеса. Поговорите с ним и отбивайтесь от налетчиков Торговой компании, пока он работает.",
	-- ["{npc:482}, the cheese shop in the {object:2096}"] = "{npc:482}, сырная лавка ({object:2096})",
	-- ["{npc:4959} and {npc:482}"] = "{npc:4959} и {npc:482}",
	-- ["{npc:4982}, in the Cathedral of Light"] = "{npc:4982}, в Соборе Света",
	-- ["{npc:5082}, Mikhail and Tapoke Jahn are all at Menethil's inn; Tapoke fights you when you talk to Mikhail, but gives up once beaten. {npc:1480} stands a short walk north-east of the inn.\n{npc:2104} stands on the top floor of {area:2103}."] = "{npc:5082}, Михаил и Тапок Ян находятся в таверне Гавани Менетилов; Тапок нападает, когда вы говорите с Михаилом, но сдается после поражения. {npc:1480} стоит недалеко к северо-востоку от таверны.\n{npc:2104} стоит на верхнем этаже здесь: {area:2103}.",
	-- ["{quest:1009} walks the northern tip of the {area:414} with Wrathtail guards."] = "{quest:1009} ходит по северной оконечности {area:414} со стражами из клана Зловещего Хвоста.",
	-- ["{zone:1455} priests"] = "Жрецы: {zone:1455}",
}
