-- Russian (ruRU): the guide forever/alliance/40-50/06-searing-gorge (forever/alliance/40-50/06-searing-gorge.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "В таверну: {zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {area:144} Thelsamar
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn for the short gryphon flight to {area:144}."] = "Место привязки камня возвращения — {zone:1455} (вы привязали его там по гайду «{zone:1425}»). Вернитесь по камню в таверну, а затем летите на грифоне в {area:144} — это недалеко.",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "Таверна: {zone:1455}",

	-- Step 2: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Летите сюда: {area:144}",

	-- Step 3: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "В зону {zone:1427}",

	-- Step 4: Searing Gorge
	["The Grimesilt outhouse"] = "Нужник Карьера Грязнули",

	-- Step 5: The Grimesilt outhouse
	-- {area:144} Thelsamar · {zone:1418} Badlands · {area:340} Kargath · {zone:1427} Searing Gorge · {area:247} Grimesilt Dig Site · {item:4306} Silk Cloth
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:144} ride south into the {zone:1418}, then west past the Horde town of {area:340} (give it room) and up the trail into {zone:1427}: the {area:247} is just inside, in the south-east. The prisoner in the wooden outhouse wants 15 {item:4306} and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one."] = "Из места {area:144} езжайте на юг в {zone:1418}, затем на запад мимо ордынского городка {area:340} (обойдите его стороной) и вверх по тропе: {zone:1427}. {area:247} – сразу за входом, на юго-востоке. Пленнику в деревянном нужнике нужны 15 шт. {item:4306} и восемь убитых геологов из клана Черного Железа с карьера вокруг. Нужник также открывается ключом, если вы его нашли.",

	-- Step 6: The Grimesilt outhouse
	-- {quest:4450} Ledger from Tanaris · {item:11727} Goodsteel Ledger
	["{quest:4450}: {item:11727} right beside the outhouse"] = "{quest:4450}: {item:11727} лежит прямо у уборной",

	-- Step 7: Glassweb Spiders
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider
	["Glassweb Spiders"] = "Стеклопауки",
	-- {area:247} Grimesilt Dig Site
	-- plural, as words: Glassweb Spiders = {npc:5856} Glassweb Spider · Solid Crystal Leg Shafts = {item:11725} Solid Crystal Leg Shaft
	["Sweep the south-eastern hills just outside the {area:247} for Glassweb Spiders (43-45) until you have 20 Solid Crystal Leg Shafts."] = "Прочешите юго-восточные холмы сразу за карьером ({area:247}). Убивайте стеклопауков (43–45), пока не соберёте 20 прочных хрустальных стержней.",

	-- Step 8: Dorius Stonetender
	-- {area:247} Grimesilt Dig Site · {area:1959} Dustfire Valley · {object:175704} Singed Letter
	["Dorius stands by the road beside the {area:247}. The escort runs north-east to {area:1959}, and the {object:175704} he leaves on the road takes the hand-in."] = "Дориус стоит у дороги рядом с карьером ({area:247}). Сопроводите его на северо-восток, в долину ({area:1959}). На дороге останется {object:175704} — нажмите на него, чтобы сдать задание.",
	-- {npc:8256} Curator Thorius · {zone:1455} Ironforge
	["For {npc:8256} in {zone:1455}, at the end of this guide"] = "Для NPC {npc:8256} ({zone:1455}), в конце этого гайда",

	-- Step 9: Thorium Point
	-- {area:1446} Thorium Point
	["Ride west along the north of the Gorge to {area:1446}, the scaffolded camp on the north-west rim."] = "Езжайте на запад вдоль северной части ущелья: {area:1446} – лагерь с лесами на северо-западном краю.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "Доска: {object:179827}",

	-- Step 11: Zamael Lunthistle
	-- {npc:8436} Zamael Lunthistle · {area:1442} Firewatch Ridge · {area:1446} Thorium Point · {npc:8282} Highlord Mastrogonde · {quest:3377} Prayer to Elune
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:8436} stands inside the Twilight camp at {area:1442}, west of {area:1446}, among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites), with {npc:8282} (level 51, rare elite) beside him: {quest:3377} needs a group of 4. Skip it if you are alone."] = "Это элитные противники: лучше собраться в группу, поищите, с кем пойти. {npc:8436} стоит в лагере Сумеречного Молота ({area:1442}), к западу от места {area:1446}, среди стражей огня, идолопоклонников и геомантов из культа Сумеречного Молота (элитные противники 48-49 уровня), а рядом с ним – {npc:8282} (51-й уровень, редкий элитный): для задания «{quest:3377}» нужна группа из 4 человек. Если вы один, пропустите его.",

	-- Step 14: Prayer to Elune: the page
	-- {quest:3378} Prayer to Elune
	["{quest:3378}: the page"] = "{quest:3378}: страница",
	-- {npc:8436} Zamael Lunthistle · {quest:3378} Prayer to Elune
	["The Twilight elites of {npc:8436}'s camp drop the {quest:3378} page, about one in five: keep the group together here until one drops."] = "В лагере, где стоит {npc:8436}, убивайте элитных культистов Сумеречного Молота. Примерно с каждого пятого падает страница для задания «{quest:3378}». Держитесь группой, пока она не выпадет.",

	-- Step 15: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "{npc:8479} стоит на краю Котлована, к югу от места {area:1446}. Выслушайте его историю.",

	-- Step 18: Heavy War Golems: Cauldron rim
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems: Cauldron rim"] = "Тяжелые боевые големы: край Котлована",
	-- {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart · {npc:14621} Overseer Maltorius
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the Cauldron rim and floor. They also drop {item:10511}.\nCareful: pull one at a time. Watch for {npc:8283} on the rim and Dark Iron Sentries, {npc:14621} and Scald below."] = "Тяжелые боевые големы патрулируют край и дно Котлована. С них также падает {item:10511}.\nОсторожно: выманивайте их по одному. На краю ходит {npc:8283}, а внизу — часовые из клана Черного Железа, {npc:14621} и Опалитель.",

	-- Step 19: Magma and Blazing Elementals
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental
	["Magma and Blazing Elementals"] = "Элементали магмы и пылающие элементали",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals drop Hearts of Flame on the lava flats east of the Cauldron.\nCareful: watch for patrolling Infernus Siege Giants and the elites at the {area:1443}."] = "На лавовых равнинах к востоку от Котлована с элементалей магмы и пылающих элементалей падают сердца пламени.\nОсторожно: следите за патрульными осадными великанами Инфернуса и элитными противниками в области «{area:1443}».",

	-- Step 21: Dark Iron Taskmasters
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Dark Iron Taskmasters"] = "Надсмотрщики из клана Черного Железа",
	-- {area:1443} Slag Pit
	["Pull Taskmasters (46-47) singly on the open ledges around the Cauldron first; if you still need a few, take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "Сначала выманивайте надсмотрщиков (46–47) по одному на открытых уступах вокруг Котлована. Если не хватит, спуститесь на подъемнике (платформы на лесах). Внизу, в области «{area:1443}», стоят еще четверо.",

	-- Step 22: Dark Iron Slavers
	-- plural, as words: Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	["Dark Iron Slavers"] = "Поработители из клана Черного Железа",
	["Careful: Slavers (44-45) can net you and call allies within 15 yards. A Taskmaster or Steamsmith may stand beside one: wait for a clean solo pull from the outer edges."] = "Осторожно: поработители (44–45) могут поймать вас в сеть и позвать союзников в радиусе 15 м. Рядом может стоять надсмотрщик или кузнец-паровой механик. Дождитесь момента, когда сможете с края выманить одного поработителя.",

	-- Step 23: The furnaces and southern ridges
	["The furnaces and southern ridges"] = "Печи и южные гребни",
	-- {item:18959} Smithing Tuyere · {item:11818} Grimesilt Outhouse Key
	["The Steamsmiths at the furnaces carry the {item:18959}; the Lookouts on the south-eastern ridge around 52.5,58.4 carry the Spyglass (keep clear of the level 48 elite Dark Iron Sentries by the four sentry towers and any patrolling siege giant). Keep the {item:11818} if a dwarf drops it."] = "С кузнецов-паровых механиков у печей падает {item:18959}, а с дозорных на юго-восточном гребне (около 52.5,58.4) — подзорная труба. Держитесь подальше от элитных часовых из клана Черного Железа 48-го уровня у четырех сторожевых башен и обходите патрульных осадных великанов. Если с дворфа выпадет {item:11818}, оставьте ключ у себя.",

	-- Step 24: Thorium Plated Daggers
	-- plural, as words: Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Thorium Plated Daggers"] = "Кинжалы с ториевым покрытием",
	-- {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith · Thorium Plated Daggers = {item:10551} Thorium Plated Dagger
	["Dark Iron Steamsmiths at the surface furnaces carry Thorium Plated Daggers as well as the {item:18959}. Pull from the outside of the camp."] = "С кузнецов-паровых механиков из клана Черного Железа у печей на поверхности падают кинжалы с ториевым покрытием, а также {item:18959}. Выманивайте кузнецов снаружи, не заходя в лагерь.",

	-- Step 26: Searing Lava Spiders
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Searing Lava Spiders"] = "Опаляющие лавовые пауки",
	-- plural, as words: Searing Lava Spiders = {npc:5858} Searing Lava Spider
	["Hunt Searing Lava Spiders on the lava plateaus.\nCareful: pull one at a time and watch for Smoldar and the Anvilrage elites."] = "Охотьтесь на обжигающих лавовых пауков на лавовых плато.\nОсторожно: выманивайте пауков по одному и следите, не приближаются ли Смолдар и элитные бойцы из клана Ярости Горна.",

	-- Step 27: Weathered Etching
	-- {object:441061} Weathered Etching (no name in this language: may be words) · {npc:7506} Bloodmage Lynnore · {area:1438} Nethergarde Keep · {npc:8282} Highlord Mastrogonde · {area:1442} Firewatch Ridge
	-- plural, as words: Twilight Geomancers = {npc:5862} Twilight Geomancer
	["Just west of the lava plateaus, examine the {object:441061} on the western slope: its note hands in to {npc:7506} on the road out of {area:1438} at the end of this guide.\nCareful: Twilight Geomancers (49-50, elite) and {npc:8282} (51, rare elite) hold {area:1442} just north-east of the etching: approach from the lava slope and pull back west if a patrol nears."] = "Чуть западнее лавовых плато, на западном склоне, есть надпись: {object:441061}. Осмотрите ее. Записку сдайте в конце гайда: на дороге из области «{area:1438}» вас ждет {npc:7506}.\nОсторожно: чуть северо-восточнее надписи находится {area:1442}. Там стоят элитные геоманты из культа Сумеречного Молота (49–50) и {npc:8282} (51, редкая элита). Подходите с лавового склона и отступайте на запад, если приблизится патруль.",

	-- Step 30: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: убивайте их по пути",
	-- {area:1443} Slag Pit · {npc:14621} Overseer Maltorius
	-- plural, as words: Incendosaurs = {npc:9318} Incendosaur
	["{area:1443} opens in the north of the Cauldron. The Secret Plans lie on its upper ledge; Incendosaurs swim in the lava pools further in, so pull them to the edge. Stay clear of {npc:14621} and his elite guards deep inside."] = "{area:1443} открывается на севере Котлована. Тайные планы лежат на его верхнем уступе; пламезавры плавают в лавовых озерах дальше внутри, так что выманивайте их к краю. Держитесь подальше от NPC {npc:14621} и его элитной стражи в глубине.",
	-- {item:18922} Secret Plans: Fiery Flux
	["{item:18922}; below ground"] = "{item:18922}; под землей",

	-- Step 31: Searing Gorge: kill these as you meet them
	-- {npc:14621} Overseer Maltorius
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:14621} is a level 50 elite: most classes solo it at level 52, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Это элитные противники: лучше найдите напарников. {npc:14621} — элита 50-го уровня. На 52-м уровне большинство классов справится в одиночку, но вам может понадобиться помощь. Если вы одни, пропустите: недостающий опыт наберете на противниках дальше по маршруту.",

	-- Step 34: The Flame's Casing
	-- {npc:5860} Twilight Dark Shaman
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:5860} (level 50 elite) needs a group of 3. Skip it if you are alone: the route has you grind the XP back."] = "Это элитные противники: лучше найдите напарников. Для боя с целью «{npc:5860}» (элита 50-го уровня) нужна группа из 3 игроков. Если вы одни, пропустите: недостающий опыт наберете на противниках дальше по маршруту.",

	-- Step 36: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "Еще раз выслушайте историю NPC {npc:8479}.",

	-- Step 37: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "Задание «{quest:3453}» лежит на земле у ног NPC {npc:8479}; задание «{quest:3462}» стоит рядом с ним.",
	-- {quest:3462} Squire Maltrake · {area:1446} Thorium Point
	["{quest:3462}: hand it in on the way back to {area:1446}"] = "{quest:3462}: сдайте по пути обратно в {area:1446}",

	-- Step 38: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Сторожевые жаровни",
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["The four Sentry Braziers sit along the rim of the Cauldron, from the south-west round to the south-east."] = "Четыре сторожевые жаровни стоят вдоль края Котлована, от юго-запада до юго-востока.",

	-- Step 39: Margol's Horn
	-- {quest:3181} The Horn of the Beast
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:3181} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Это элитные противники: найдите напарника. Для задания «{quest:3181}» нужна группа из 2 игроков. Если вы одни, пропустите: недостающий опыт наберете на противниках дальше по маршруту.",
	["Below ground"] = "Под землей",

	-- Step 41: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8509} and the dragonflight's hoard are beside {npc:8479}, on the rim south of {area:1446}."] = "{npc:8509} и сокровищница драконов находятся рядом с NPC {npc:8479}, на краю к югу от места {area:1446}.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} it gives holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "В сокровищнице ({object:149502}), которую он откроет, лежит {item:10575}: сохраните для NPC {npc:9459} ({zone:1428})",

	-- Step 43: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Лететь в {area:1537}",
	-- {area:1446} Thorium Point
	["{area:1446} flight master"] = "Распорядитель полетов: {area:1446}",

	-- Step 44: Hall of Explorers
	-- {npc:8256} Curator Thorius · {area:1443} Slag Pit
	["{npc:8256} (skip Dwarven Justice back into the {area:1443})"] = "{npc:8256} (пропустите «Дворфийское правосудие»: оно ведет обратно в область «{area:1443}»)",
	-- {npc:9616} Laris Geardawdle · {zone:1448} Felwood
	["{npc:9616}: the oozes are in {zone:1448}, keep it"] = "{npc:9616}: слизни водятся в локации {zone:1448}, сохраните задание",

	-- Step 45: Mystic Ward
	-- {zone:1447} Azshara
	["Four rune rubbings in {zone:1447}: keep it"] = "Четыре оттиска рун в локации {zone:1447}: сохраните задание",

	-- Step 46: Mystic Ward: Azshara class errands
	-- {object:32362} Mystic Ward · {zone:1447} Azshara
	["{object:32362}: {zone:1447} class errands"] = "{object:32362}: классовые поручения для зоны «{zone:1447}»",
	-- {npc:11406} High Priest Rohan · {zone:1447} Azshara
	["{npc:11406}: for Ogtinc in {zone:1447}, keep it"] = "{npc:11406}: для Огтинка (зона {zone:1447}), сохраните",
	-- {npc:7312} Dink · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara
	["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, keep it"] = "{npc:7312}, учитель магов: оставьте задание в журнале. Вас ждет {npc:8395} в зоне «{zone:1447}»",

	-- Step 47: Class trainer
	["Class trainer"] = "Учитель классовых навыков",

	-- Step 48: Xiggs Fuselighter
	-- {object:32359} Military Ward
	["Xiggs waits in the {object:32359}."] = "Ксиггс ждет в районе {object:32359}.",

	-- Step 49: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "Летите в {area:1438}",
	-- {zone:1455} Ironforge · {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows
	["Fly straight down from {zone:1455} to {area:1438} for the {zone:1419} hand-ins and {zone:1435} on your way to Kalimdor."] = "Летите прямо на юг: пункт вылета — {zone:1455}, пункт назначения — {area:1438}. По пути в Калимдор сдайте задания в зоне «{zone:1419}» и посетите зону «{zone:1435}».",
	-- {zone:1455} Ironforge
	-- was: ["{zone:1455} flight master"] = "Распорядитель полетов: {zone:1455}"
	["{zone:1455} flight master"] = "{zone:1455}: распорядитель полетов",

	-- Step 50: Lieutenant Connar
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil · {zone:1419} Blasted Lands
	["{npc:266524} stands inside {area:1438} where the gryphon lands (leave his {area:1440} follow-up for the later {zone:1419} pass at 55+)."] = "{npc:266524} стоит в области «{area:1438}», на месте посадки грифона. Следующее его задание в области «{area:1440}» оставьте до следующего посещения зоны «{zone:1419}» на уровне 55+.",

	-- Step 51: Bloodmage Lynnore
	-- {area:1438} Nethergarde Keep · {zone:1435} Swamp of Sorrows · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands
	["On the ride north out of {area:1438} toward the {zone:1435}, stop by {npc:7506} at the camp beside the northern road (leave Chains That Bind for the later {zone:1419} pass)."] = "Выезжайте из области «{area:1438}» на север в сторону зоны «{zone:1435}». Остановитесь в лагере у северной дороги: там стоит {npc:7506}. Задание «Связующие цепи» оставьте до следующего посещения зоны «{zone:1419}».",

	-- Step 52: Jarquia
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:9916} Jarquia · {item:11723} Goodsteel's Balanced Flameberge
	["Ride north out of {zone:1419} and east to the {zone:1435} coast around 91.2,65.4: kill {npc:9916} (level 46) for {item:11723}."] = "Выезжайте из зоны «{zone:1419}» на север, затем поверните на восток к побережью зоны «{zone:1435}». Около 91.2,65.4 вас ждет {npc:9916} (46-й уровень). Убейте ее. Добыча: {item:11723}.",

	-- Step 53: A Soggy Scroll
	-- {zone:1435} Swamp of Sorrows · {object:2553} A Soggy Scroll
	["Ride west across the {zone:1435} to the bridge at the western border (22.7,48.1): {object:2553} sits under the bridge."] = "Езжайте на запад через зону «{zone:1435}» до моста на западной границе (22.7,48.1). Под мостом лежит {object:2553}.",

	-- Step 54: A Soggy Scroll
	-- {quest:624} Cortello's Riddle · {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["{quest:624}: {object:2555} in {zone:1445}, next guide"] = "{quest:624}: в следующем гайде вас ждет {object:2555} в зоне «{zone:1445}»",

	-- Step 55: Darkshire
	-- {zone:1430} Deadwind Pass · {area:42} Darkshire · {area:150} Menethil Harbor
	["Ride west through {zone:1430} to {area:42} for the flight to {area:150}."] = "Езжайте на запад через зону «{zone:1430}». Следующая остановка — {area:42}, оттуда летите в пункт «{area:150}».",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "Распорядитель полетов: {area:42}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Carry the {object:149047} south along the rim of the Cauldron and light the four Sentry Braziers, from the south-west round to the south-east."] = "Несите предмет {object:149047} на юг вдоль края Котлована и зажгите четыре сторожевые жаровни, с юго-запада по кругу до юго-востока.",
	-- ["Dorius stands by the road beside the {area:247}. Escort him north-east to {area:1959} and keep him alive; when it is over, read the {object:175704} he leaves on the road."] = "Дориус стоит у дороги рядом с местом {area:247}. Сопроводите его на северо-восток ({area:1959}) и сохраните ему жизнь; когда все закончится, прочтите {object:175704}, который он оставит на дороге.",
	-- ["For {npc:8256} in {area:1537}, later"] = "Для NPC {npc:8256} ({area:1537}), позже",
	-- ["Golems and elementals"] = "Големы и элементали",
	-- ["Greater Lava Spiders"] = "Большие лавовые пауки",
	-- ["Heavy War Golems patrol the floor of the Cauldron below Velarok; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Тяжелые боевые големы патрулируют дно Котлована под Велароком; среди них плавают элементали магмы. Масло падает с големов и элементалей, сердца – с элементалей.",
	-- ["Heavy War Golems patrol the floor of the Cauldron below {npc:8479}; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts."] = "Тяжелые боевые големы патрулируют дно Котлована под NPC {npc:8479}; среди них плавают элементали магмы. Масло падает с големов и элементалей, сердца – с элементалей.",
	-- ["Listen to Velarok's story once more."] = "Еще раз выслушайте историю Веларока.",
	-- ["Taskmasters and Slavers drive the slaves all over the Cauldron, and any of them can carry a {item:10551}. The Steamsmiths work at the furnaces in the middle (the {item:18959}), the Lookouts stand on the southern ridges (the Spyglass). Any {object:147516} may drop the {item:11818}: keep it.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee."] = "Надсмотрщики и поработители гоняют рабов по всему Котловану, и у любого из них может быть {item:10551}. Кузнецы работают у печей в центре ({item:18959}), наблюдатели стоят на южных гребнях (подзорная труба наблюдателя). С любого противника ({object:147516}) может выпасть {item:11818}: сохраните его.\nОсторожно: поработители из клана Черного Железа (45-46-й уровень), когда их выманивают, зовут на помощь союзников в пределах 15 ярдов, бросают сеть с расстояния до 15 ярдов и применяют кровопускание в ближнем бою.",
	-- ["The night elf stands alone west of {area:1446}. Hear his story."] = "Ночной эльф стоит один к западу от места {area:1446}. Выслушайте его историю.",
	-- ["The prisoner's next task, Ledger from {zone:1446}, sends you to the {zone:1435} and {zone:1445}: skip it."] = "Следующее задание пленника, «Учетная книга из Танариса» ({zone:1446}), ведет в {zone:1435} и {zone:1445}: пропустите.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to Velarok."] = "Пауки бродят по плато и лавовым озерам к югу от NPC {npc:8436}, по пути к Велароку.",
	-- ["The spiders roam the plateaus and lava pools south of {npc:8436}, on the way to {npc:8479}."] = "Пауки бродят по плато и лавовым озерам к югу от NPC {npc:8436}, по пути к NPC {npc:8479}.",
	-- ["To {zone:1455}"] = "В таверну: {zone:1455}",
	-- ["Velarok Windblade"] = "Веларок Клинок Ветра",
	-- ["Velarok stands on the rim of the Cauldron, south of {area:1446}. Listen to his story."] = "Веларок стоит на краю Котлована, к югу от места {area:1446}. Выслушайте его историю.",
	-- ["With your group, look for Taskmasters on the open ledges first. Last stop, if you still need some: take the lift (the scaffold cars) down into the {area:1443} below, where four more stand."] = "С группой сначала ищите надсмотрщиков на открытых уступах. Последняя остановка, если еще нужно: спуститесь на подъемнике (вагонетки на лесах) вниз, в место {area:1443}, где стоят еще четверо.",
	-- ["grind on {npc:5839}"] = "убивайте: {npc:5839}",
	-- ["grind on {npc:5844}"] = "убивайте: {npc:5844}",
	-- ["grind on {npc:9318}"] = "убивайте: {npc:9318}",
	-- ["{npc:6734}: the last guide hearths you here, so this usually ticks at once"] = "{npc:6734}: предыдущий гайд возвращает вас сюда камнем возвращения, так что это обычно отмечается сразу",
	-- ["{npc:8509} and the dragonflight's hoard are beside Velarok, on the rim south of {area:1446}."] = "{npc:8509} и сокровищница драконов стоят рядом с Велароком, на краю к югу от места {area:1446}.",
	-- ["{object:147516} dwarves"] = "Дворфы: {object:147516}",
	-- ["{quest:3453} lies on the ground at Velarok's feet; {quest:3462} stands beside him."] = "Задание «{quest:3453}» лежит на земле у ног Веларока; задание «{quest:3462}» стоит рядом с ним.",
	-- ["{zone:1455} flight master"] = "Распорядитель полетов: {zone:1455}",
}
