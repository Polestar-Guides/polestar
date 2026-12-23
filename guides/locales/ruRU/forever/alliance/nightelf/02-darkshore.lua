-- Russian (ruRU): the guide forever/alliance/nightelf/02-darkshore (forever/alliance/nightelf/02-darkshore.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Auberdine
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.\nThe boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street."] = "Вы пропустили это при прошлом посещении этих мест по маршруту: теперь это идёт первым. Это быстро и открывает следующие задания.\nКорабль причаливает к западу от деревни. Распорядитель полетов стоит на холме к югу от таверны; дающие задания – вдоль главной улицы.",
	["The WANTED poster outside the inn"] = "Плакат «РАЗЫСКИВАЕТСЯ» у таверны",

	-- Step 2: The beach
	["The beach"] = "Пляж",
	-- {quest:983} Buzzbox 827 · {object:175207} Beached Sea Creature
	-- plural, as words: Tide Crawlers = {npc:2232} Tide Crawler · Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Tide Crawlers scuttle along the shore below the village; {quest:983} stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The {object:175207} lies on the shore just south of the village."] = "Прибрежные крабы снуют по берегу под деревней; {quest:983} стоит на пляже чуть южнее пристани. На мелководье плавают крепкозубы Темного берега. {object:175207} лежит на берегу чуть южнее деревни.",

	-- Step 3: Auberdine
	-- {npc:3649} Thundris Windweaver
	["{npc:3649}, north end of the village"] = "{npc:3649} – в северной части деревни",

	-- Step 4: Auberdine
	-- {npc:3666} Wizbang Cranktoggle
	["The boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street. {npc:3666} stands upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "Корабль причаливает к западу от деревни. Распорядитель полетов стоит на холме к югу от таверны; дающие задания расположены вдоль главной улицы. {npc:3666} находится на верхнем этаже таверны: поднимитесь по лестнице внутри, стрелка не различает этажи.",
	-- {npc:3666} Wizbang Cranktoggle
	["{npc:3666}, upstairs in the inn"] = "{npc:3666}, верхний этаж таверны",
	-- {npc:6737} Innkeeper Shaussiy
	["{npc:6737}, in the same inn"] = "{npc:6737} в той же таверне",

	-- Step 6: The skeletal turtle
	["The skeletal turtle"] = "Скелет черепахи",
	-- {item:12289} Sea Turtle Remains
	["{item:12289}, on the beach west of the docks; underwater"] = "{item:12289} – на пляже к западу от пристани; под водой",

	-- Step 7: Buzzbox 827
	-- {quest:983} Buzzbox 827
	-- plural, as words: Tide Crawlers = {npc:2232} Tide Crawler
	["Only if you still carry {quest:983}'s quest: the Tide Crawlers scuttle along the shore below the village, and {quest:983} stands on the beach just south of the docks."] = "Только если у вас еще есть задание {quest:983}: прибрежные крабы снуют по берегу под деревней, а {quest:983} стоит на пляже чуть южнее пристани.",
	-- plural, as words: Crawler Legs = {item:5385} Crawler Leg · Tide Crawlers = {npc:2232} Tide Crawler
	["Crawler Legs: the Tide Crawlers"] = "Лапы краба: прибрежные крабы",

	-- Step 8: Darkshore Threshers
	-- plural, as words: Darkshore Threshers = {npc:2185} Darkshore Thresher
	["Darkshore Threshers"] = "Крепкозубы Темных берегов",
	-- {quest:983} Buzzbox 827 · {area:452} Mist's Edge · {quest:1001} Buzzbox 411 · {quest:954} Bashal'Aran
	-- plural, as words: Thresher Eyes = {item:5412} Thresher Eye · Darkshore Threshers = {npc:2185} Darkshore Thresher
	["{quest:983} stands on the beach just south of the docks: once his crawler legs are in, he asks for Thresher Eyes. The Darkshore Threshers (12-14) swim in the shallows off the docks and up the shore to {area:452}; {quest:1001}, who takes the eyes, stands north of {quest:954} at the end of the first loop."] = "На пляже чуть южнее причалов стоит {quest:983}: сдайте лапки крабов, и он попросит глаза крепкозубов. Крепкозубы Темных берегов (12–14) плавают на мелководье у причалов и дальше вдоль берега до мыса ({area:452}). Глаза принимает {quest:1001} в конце первого круга, севернее руин ({quest:954}).",
	-- plural, as words: Thresher Eyes = {item:5412} Thresher Eye
	["Thresher Eyes; underwater"] = "Глаза крепкозубов; под водой",

	-- Step 9: Bears and the Blackwood camp
	["Bears and the Blackwood camp"] = "Медведи и лагерь Чернолесья",
	-- {area:442} Auberdine
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["Rabid Thistle Bears roam the hills south of {area:442}. Nothing at the furbolg camp needs killing yet."] = "Бешеные колючешерстные медведи бродят по холмам к югу от города {area:442}. В лагере фурболгов пока никого убивать не нужно.",
	-- {npc:3701} Tharnariun Treetender
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["the Rabid Thistle Bears nearest {npc:3701}"] = "Бешеные колючешерстные медведи, которые бродят ближе всего к месту, где стоит {npc:3701}.",

	-- Step 10: Ameth'Aran
	-- {npc:3639} Sentinel Tysha Moonblade · {npc:2178} Wailing Highborne · {npc:3667} Anaya Dawnrunner · {npc:270196} Jai'vhanel · {quest:4722} Beached Sea Turtle
	["{npc:3639} stands at the north edge of the ruins. Cursed, Writhing and {npc:2178} haunt them; {npc:3667}'s ghost walks among them, {npc:270196} the owl circles east of them. The two tablets lie in the ruins; a {quest:4722} lies on the shore west of them."] = "{npc:3639} стоит у северного края руин. Там обитают проклятые, терзаемые высокорожденные и {npc:2178}; среди них бродит призрак – {npc:3667}, к востоку кружит сова {npc:270196}. Обе скрижали лежат в руинах; {quest:4722} – на берегу к западу от них.",
	-- plural, as words: Highborne Relics = {item:5360} Highborne Relic
	["Highborne Relics"] = "Реликвии высокорожденных",
	-- {object:17188} Lay of Ameth'Aran
	["Read the {object:17188}"] = "Прочитайте: {object:17188}",
	-- {object:17189} Fall of Ameth'Aran
	["Read the {object:17189}"] = "Прочитайте: {object:17189}",

	-- Step 11: The red crystal
	["The red crystal"] = "Красный кристалл",
	-- {object:175524} Mysterious Red Crystal · {area:447} Ameth'Aran
	["The {object:175524} sits on a ledge in the mountains east of {area:447}."] = "{object:175524} находится на уступе в горах к востоку от руин {area:447}.",

	-- Step 12: Bashal'Aran
	-- {npc:3650} Asterion · {quest:954} Bashal'Aran · {quest:1001} Buzzbox 411 · {quest:4723} Beached Sea Creature
	-- plural, as words: Wild Grells = {npc:2190} Wild Grell · Vile Sprites = {npc:2189} Vile Sprite · Deth'ryll Satyrs = {npc:2212} Deth'ryll Satyr
	["North along the hills. {npc:3650} waits in the ruins of {quest:954}; Wild Grells and Vile Sprites fill them, Deth'ryll Satyrs the eastern edge. {quest:1001} stands by the road north-north-west of {npc:3650}; a {quest:4723} lies on the shore on the way to him."] = "Идите на север вдоль холмов. В руинах вас ждёт {npc:3650}; задание — «{quest:954}». В руинах полно диких греллей и злобных духов, а на восточной окраине водятся сатиры из племени Дет'рил. От места, где стоит {npc:3650}, идите на северо-северо-запад: у дороги стоит {quest:1001}. По пути на берегу лежат {quest:4723}.",
	-- plural, as words: Grell Earrings = {item:5336} Grell Earring
	["Grell Earrings"] = "Серьги грелля",
	-- {item:5338} Ancient Moonstone Seal
	-- plural, as words: Deth'ryll Satyrs = {npc:2212} Deth'ryll Satyr
	["{item:5338}: Deth'ryll Satyrs"] = "{item:5338}: сатиры из племени Дет'рилл",

	-- Step 13: Buzzbox 411
	-- {quest:4723} Beached Sea Creature · {quest:1001} Buzzbox 411 · {area:442} Auberdine
	-- plural, as words: Moonstalker Fangs = {item:5413} Moonstalker Fang
	["North-north-west of Asterion by the road, past the {quest:4723}: {quest:1001} wants Moonstalker Fangs next, from the second loop's hills. Then south-west down to {area:442}."] = "К северо-северо-западу от Астериона, у дороги за останками ({quest:4723}), стоит {quest:1001}. Следом он попросит клыки лунопардов: их добудете в холмах на втором круге. Затем спускайтесь на юго-запад в город {area:442}.",

	-- Step 14: Auberdine
	-- {npc:3693} Terenthis · {npc:3649} Thundris Windweaver
	["{npc:3693}: for {npc:3649}, at the north end of the village"] = "{npc:3693} даёт задание. Получатель — {npc:3649} на северной окраине деревни",
	-- {npc:3701} Tharnariun Treetender
	["{npc:3701}: the bears are on the loop ahead"] = "{npc:3701}: медведи встретятся на предстоящем круге",
	-- {npc:6301} Gorbold Steelhand · {zone:1439} Darkshore
	["{npc:6301}, on the way north: the bay wrecks, on your next {zone:1439} visit"] = "По пути на север вас ждёт {npc:6301}. Затонувшие корабли в бухте оставьте до следующего визита в зону «{zone:1439}»",
	-- {npc:3649} Thundris Windweaver · {area:445} Cliffspring Falls
	["{npc:3649}: his sample comes from the {area:445}, at the end of the next loop"] = "{npc:3649}: образец для него возьмите в конце следующего круга. Место — {area:445}",

	-- Step 15: Auberdine
	["Fill the tube at the moonwell in the village"] = "Наполните пробирку у лунного колодца в деревне",

	-- Step 16: Cerellean Whiteclaw
	-- {npc:3644} Cerellean Whiteclaw · {npc:3667} Anaya Dawnrunner · {area:447} Ameth'Aran · {zone:1439} Darkshore
	["{npc:3644} waits where the pier meets the shore. {npc:3667} (16), whose pendant he wants, walks {area:447}: from level 15 you take it after the second loop, else on your next {zone:1439} visit."] = "{npc:3644} ждёт у начала пирса, на берегу. Ему нужна подвеска, которую носит {npc:3667} (16). Она бродит по руинам ({area:447}). Если у вас уже 15-й уровень или выше, заберите подвеску после второго круга, иначе — в следующий визит в зону «{zone:1439}».",
	-- {npc:3644} Cerellean Whiteclaw
	["{npc:3644}, on the pier"] = "{npc:3644} – на пристани",

	-- Step 17: Rabid Thistle Bear on the way
	-- {npc:2164} Rabid Thistle Bear
	["{npc:2164} on the way"] = "{npc:2164} по пути",

	-- Step 18: Moonstalkers on the way
	["Moonstalkers on the way"] = "Лунопарды по пути",
	-- {area:442} Auberdine · {area:456} Cliffspring River
	-- plural, as words: Moonstalker Sires = {npc:2237} Moonstalker Sire
	["The Moonstalkers (14-15) roam the hills of the loop ahead, south of {area:442} and around the {area:456} at its end: any of them drops the fangs. Leave the Moonstalker Sires (17-18) and Matriarchs (19-20) south of the Grove."] = "На предстоящем круге лунопарды (14–15) встретятся в холмах к югу от города {area:442} и в конце круга у реки ({area:456}). Клыки выпадают с любого из них. Не трогайте лунопардов-самцов (17–18) и матриархов (19–20) к югу от рощи.",
	-- plural, as words: Moonstalker Fangs = {item:5413} Moonstalker Fang
	["Moonstalker Fangs"] = "Клыки лунопарда",

	-- Step 19: Blackwood furbolgs
	["Blackwood furbolgs"] = "Фурболги Чернолесья",
	-- {area:442} Auberdine
	-- plural, as words: Blackwood Pathfinders = {npc:2167} Blackwood Pathfinder · Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	-- was: ["Blackwood Pathfinders and Windtalkers hold the camp south-east of {area:442}.\nCareful: the Windtalkers (13-14) cast from range and the furbolgs stand in pairs: pull them one at a time."] = "Землепроходцы и говорящие с ветром из племени Чернолесья занимают лагерь к юго-востоку от места {area:442}.\nОсторожно: говорящие с ветром (13-14) атакуют издалека, а фурболги стоят парами: выманивайте их по одному."
	["Blackwood Pathfinders and Windtalkers hold the camp south-east of {area:442}; Rabid Thistle Bears roam the hills around it.\nCareful: the Windtalkers (13-14) cast from range and the furbolgs stand in pairs: pull them one at a time."] = "В лагере к юго-востоку от города {area:442} стоят следопыты и заклинатели ветра из племени Чернолесья. В холмах вокруг бродят бешеные колючешерстные медведи.\nОсторожно: заклинатели ветра (13–14) атакуют заклинаниями издалека, а фурболги стоят парами. Выманивайте их по одному.",

	-- Step 20: The southern beaches
	["The southern beaches"] = "Южные пляжи",
	-- {area:447} Ameth'Aran · {quest:4728} Beached Sea Creature · {area:450} Remtravel's Excavation
	-- plural, as words: Greymist Oracles = {npc:2207} Greymist Oracle
	["Follow the coast south past {area:447}: one {quest:4728} lies on the shore west of the Grove, another further south near {area:450}. Three more remains lie further south-west among Greymist Oracles and Tidehunters (18-20): the guide leaves them for the last loop, when you are closer to their level."] = "Идите вдоль побережья на юг мимо руин ({area:447}): одно существо ({quest:4728}) лежит на берегу к западу от Рощи, другое – южнее, рядом с местом {area:450}. Еще три останка лежат дальше на юго-западе среди оракулов и волноловов из племени Серой Мглы (18–20): гайд оставляет их на последний круг, когда вы будете ближе к их уровню.",

	-- Step 21: Onu
	-- {quest:952} Grove of the Ancients · {npc:3616} Onu · {npc:11218} Kerlonian Evershade
	-- plural, as words: Moonstalker Sires = {npc:2237} Moonstalker Sire
	["From the beached creature, head east to the {quest:952}. Watch for level 16 bears and level 17 Moonstalker Sires between the beach and the grove; go around them. {npc:3616} stands beside Arbal and the sleeping {npc:11218}."] = "От выброшенной на берег твари идите на восток. Ваша цель — {quest:952}. Между пляжем и рощей обходите медведей 16-го уровня и лунопардов-самцов 17-го уровня. {npc:3616} стоит рядом с Арбалом, там же спит {npc:11218}.",

	-- Step 22: Ameth'Aran
	-- {area:447} Ameth'Aran
	["The flame burns in the south of the {area:447} ruins, to the north."] = "К северу от вас — руины ({area:447}). Пламя горит в южной части руин.",

	-- Step 23: The red crystal
	["Back north-east into the mountains to the crystal."] = "Назад на северо-восток, в горы, к кристаллу.",

	-- Step 25: Bashal'Aran
	-- {npc:3650} Asterion · {area:456} Cliffspring River
	["North along the hills to {npc:3650}, then on north-east to the {area:456}."] = "Идите на север вдоль холмов, где вас ждёт {npc:3650}. Затем идите на северо-восток к реке ({area:456}).",

	-- Step 26: Cliffspring Falls
	-- {area:456} Cliffspring River · {npc:6788} Den Mother
	-- plural, as words: Encrusted Tide Crawlers = {npc:2233} Encrusted Tide Crawler
	["North-east up the {area:456} to the falls: fill the sampler at the water there. Moonstalkers (14-15) roam the hills around the river.\nCareful: Encrusted Tide Crawlers (17-20) line the shore below the falls and the {npc:6788}'s bears (18-19) lair in the hills south of them: keep to the river."] = "{area:456}: идите на северо-восток вверх по течению до водопада и наберите там воду в пробирку. В холмах вокруг реки бродят лунопарды (14–15).\nОсторожно: вдоль берега ниже водопада стоят панцирные приливные крабы (17–20), а в холмах к югу от них обитают медведи (18–19), с которыми живёт {npc:6788}. Держитесь реки.",
	-- {item:12349} Cliffspring River Sample
	["{item:12349}, at the waterfall"] = "{item:12349} – у водопада",

	-- Step 27: Buzzbox 323
	-- {quest:1002} Buzzbox 323 · {object:17185} Buzzbox 525 · {zone:1439} Darkshore
	["{quest:1002} stands on the hill above the falls. He offers {object:17185} next: its bears are far south, for your next {zone:1439} visit."] = "{quest:1002} стоит на холме над водопадом. Следом будет {object:17185}. Медведи для этого задания далеко на юге — оставьте их до следующего визита в зону {zone:1439}.",
	-- plural, as words: Moonstalker Fangs = {item:5413} Moonstalker Fang
	["Moonstalker Fangs: the Moonstalkers around the river"] = "Клыки лунопарда: добывайте с лунопардов у реки",

	-- Step 28: Beached Sea Turtle
	-- {quest:4725} Beached Sea Turtle · {quest:954} Bashal'Aran · {area:442} Auberdine
	-- plural, as words: Reef Crawlers = {npc:2235} Reef Crawler · Greymist Warriors = {npc:2205} Greymist Warrior
	["West along the north shore: the {quest:4725} lies on the beach north of {quest:954}, among Reef Crawlers and Greymist Warriors (15). Then south-west down to {area:442}."] = "Идите на запад вдоль северного берега. {quest:4725} лежат на пляже к северу от руин {quest:954}, среди рифовых крабов и воинов из племени Серой Мглы (15). Затем спускайтесь на юго-запад в городок {area:442}.",

	-- Step 29: Auberdine
	-- {npc:3649} Thundris Windweaver · {npc:1646} Baros Alexston · {zone:1453} Stormwind
	["{npc:3649}: for {npc:1646} in {zone:1453}, on the walk from the boat"] = "{npc:3649} даёт задание. Получатель — {npc:1646} в городе {zone:1453}, по пути от корабля",

	-- Step 30: Thundris Windweaver
	-- {npc:3649} Thundris Windweaver · {quest:4763} The Blackwood Corrupted · {zone:1439} Darkshore
	["From level 15 {npc:3649} also has {quest:4763}: its samples come from the northern Blackwood camp on your next {zone:1439} visit. Fill its bowl at the moonwell as you walk south through the village."] = "С 15-го уровня {npc:3649} также даёт задание «{quest:4763}». Образцы соберите в северном лагере фурболгов Чернолесья при следующем визите в зону {zone:1439}. Когда пойдёте на юг через деревню, наполните чашу в лунном колодце.",

	-- Step 31: Elisa Steelhand
	["talk to the trainer"] = "поговорите с учителем",

	-- Step 32: Kurdram Stonehammer
	-- {npc:6297} Kurdram Stonehammer · {npc:6300} Elisa Steelhand · {quest:97948} Camping 101: Mining
	["{npc:6297}, beside {npc:6300}: {quest:97948}"] = "{npc:6297}, рядом с NPC {npc:6300}: {quest:97948}",

	-- Step 33: Jenna Lemkenilli
	-- {npc:11037} Jenna Lemkenilli · {npc:6300} Elisa Steelhand · {quest:97941} Camping 101: Engineering
	["{npc:11037}, beside {npc:6300}: {quest:97941}"] = "{npc:11037}, рядом с NPC {npc:6300}: {quest:97941}",

	-- Step 34: Auberdine
	-- {npc:3657} Sentinel Elissa Starbreeze · {npc:3693} Terenthis · {area:444} Tower of Althalaxx · {zone:1439} Darkshore
	["{npc:3657}, beside {npc:3693}: for Balthule at the {area:444}, on your next {zone:1439} visit"] = "{npc:3657} стоит рядом с NPC {npc:3693} и даёт задание для Балтулы. При следующем визите в зону {zone:1439} найдите его у места {area:444}.",
	-- {npc:3701} Tharnariun Treetender · {npc:6788} Den Mother · {zone:1439} Darkshore
	["{npc:3701}: the {npc:6788}, on your next {zone:1439} visit"] = "{npc:3701} даёт задание. Ваша цель при следующем визите в зону {zone:1439} — {npc:6788}",
	-- {npc:3583} Barithras Moonshade · {area:445} Cliffspring Falls · {zone:1439} Darkshore
	["{npc:3583}: the cave by the {area:445}, on your next {zone:1439} visit"] = "{npc:3583} даёт задание. При следующем визите в зону {zone:1439} зайдите в пещеру рядом с местом {area:445}.",

	-- Step 35: Auberdine Moonwell
	-- {item:12346} Empty Cleansing Bowl · {npc:10219} Gwennyth Bly'Leggonde
	["Fill the {item:12346} at the moonwell in the middle of the village before heading south to {npc:10219}."] = "У лунного колодца в центре деревни используйте предмет «{item:12346}», чтобы наполнить чашу. Затем идите на юг, где вас ждёт {npc:10219}.",
	-- {item:12347} Filled Cleansing Bowl · {item:12346} Empty Cleansing Bowl · {object:174795} Auberdine Moonwell
	["{item:12347}: fill the {item:12346} at the {object:174795}"] = "{item:12347}: наполните предмет «{item:12346}» водой из объекта {object:174795}.",

	-- Step 37: Anaya's Pendant
	-- {area:447} Ameth'Aran · {item:5382} Anaya's Pendant · {npc:3667} Anaya Dawnrunner · {npc:2184} Lady Moongazer
	["From level 15: south-east to the {area:447} ruins for {item:5382} before the boat.\nCareful: {npc:3667} (16) walks the ruins: pull her on her own at full health. {npc:2184}, a rare (17), also walks the ruins: leave her be."] = "С 15-го уровня: перед посадкой на корабль сходите на юго-восток в руины {area:447}. Ваша цель — {item:5382}.\nОсторожно: по руинам ходит {npc:3667} (16). Выманите её одну, когда у вас полное здоровье. Там же бродит {npc:2184} — редкий противник (17). Не трогайте её.",
	-- {item:5382} Anaya's Pendant · {npc:3667} Anaya Dawnrunner
	["{item:5382}: {npc:3667}'s ghost walks the ruins"] = "{item:5382}: по руинам бродит призрак — {npc:3667}",

	-- Step 38: Cerellean Whiteclaw
	-- {npc:3644} Cerellean Whiteclaw
	-- was: ["{npc:3644}, where the pier meets the shore, on the way to the boat"] = "{npc:3644}, там, где пирс выходит на берег, по пути к кораблю"
	["{npc:3644} waits where the pier meets the shore, on the way to the boat."] = "По пути на корабль вас ждёт {npc:3644} — у начала причала, со стороны берега.",

	-- Step 39: Boat to Stormwind Harbor
	-- {area:17203} Stormwind Harbor
	["Boat to {area:17203}"] = "Корабль: {area:17203}",

	-- Step 40: Manifest Clerk Philmor
	-- {npc:268511} Manifest Clerk Philmor · {npc:483} Elaine Trias · {object:2096} Trade District
	["Off the boat, {npc:268511} stands on the harbor: his shipment goes to {npc:483}' cheese shop in the {object:2096}, beside the flight master."] = "Сойдите с корабля: в гавани стоит {npc:268511}. Доставьте его груз в сырную лавку рядом с распорядителем полетов. Хозяйка — {npc:483}, район — {object:2096}.",

	-- Step 41: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Распорядитель полетов: {zone:1453}",
	-- {npc:483} Elaine Trias
	["{npc:483}, in her cheese shop"] = "{npc:483} — в своей сырной лавке",
	-- {object:460004} Gatehouse Door (no name in this language: may be words)
	["Up the stairs in her shop: leave the shipment at the {object:460004}"] = "Поднимитесь по лестнице в лавке и оставьте груз у двери: {object:460004}",

	-- Step 42: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {object:2096} Trade District · {zone:1436} Westfall · {npc:3649} Thundris Windweaver · {area:442} Auberdine
	["{npc:1646} stands in {object:2098}, west of the {object:2096}: his compass is in his old house in {zone:1436}, on the way. His reply to {npc:3649} goes back to {area:442} with you."] = "Вас ждёт {npc:1646}. Место — {object:2098}, западнее района {object:2096}. Его компас лежит в его старом доме в зоне {zone:1436}, вам по пути. Возьмите ответ с собой: в городке {area:442} его ждёт {npc:3649}.",
	-- {npc:1646} Baros Alexston · {npc:3649} Thundris Windweaver
	["{npc:1646}: {npc:3649}'s letter"] = "{npc:1646} ждёт письмо. Отправитель — {npc:3649}",
	-- {npc:1646} Baros Alexston · {quest:97926} Making Do · {npc:3649} Thundris Windweaver · {zone:1439} Darkshore
	["{npc:1646}: {quest:97926}, for {npc:3649} on your next {zone:1439} visit"] = "{npc:1646} даёт задание «{quest:97926}». При следующем визите в зону {zone:1439} вас ждёт {npc:3649}",

	-- Step 43: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Раз уж вы здесь: изучите {spell:202} у NPC {npc:11867} ({object:2096}, 10 серебра); с двуручным оружием воин качается быстрее всего.",

	-- Step 44: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Раз уж вы здесь: изучите владение мечами у NPC {npc:11867} ({object:2096}, 10 серебра); с мечом в правой руке разбойник стабильно качается.",

	-- Step 45: Druid trainer
	["Druid trainer"] = "Учитель друидов",
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {area:87} Goldshire
	["{npc:5504} in {zone:1453}; {area:87} has no druid trainer"] = "{npc:5504} – {zone:1453}; в {area:87} нет учителя друидов",

	-- Step 47: Class trainer
	["Class trainer"] = "Учитель классовых навыков",

	-- Step 48: Shaman trainer
	["Shaman trainer"] = "Учитель шаманов",
	-- {npc:257446} Teo Hammerstorm · {zone:1426} Dun Morogh · {area:87} Goldshire
	["{npc:257446} in {zone:1426}; {area:87} has no shaman trainer"] = "{npc:257446} ({zone:1426}); {area:87}: учителя шаманов нет",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north to {area:447}: the flame burns in the south of the ruins."] = "Обратно на север в {area:447}: пламя горит в южной части руин.",
	-- ["Blackwood Pathfinders and Windtalkers hold the camp south-east of {area:442}."] = "Землепроходцы и заклинатели ветра из племени Чернолесья занимают лагерь к юго-востоку (ориентир: {area:442}).",
	-- ["Blackwood Pathfinders and Windtalkers hold the camp south-east of {area:442}.\nCareful: the Windtalkers (13-14) cast from range and the furbolgs stand in pairs: pull them one at a time."] = "Землепроходцы и говорящие с ветром из племени Чернолесья занимают лагерь к юго-востоку от места {area:442}.\nОсторожно: говорящие с ветром (13-14) атакуют издалека, а фурболги стоят парами: выманивайте их по одному.",
	-- ["Climb the eastern mountains east of {area:447}; the {object:175524} sits on a ledge."] = "Поднимитесь в горы к востоку (ориентир: {area:447}); {object:175524} лежит на уступе.",
	-- ["Into {area:148}"] = "Путь в {area:148}",
	-- ["North along the hills to {npc:3650}, then west down to {area:442}."] = "На север вдоль холмов к NPC {npc:3650}, затем на запад вниз в {area:442}.",
	-- ["Rabid Thistle Bears roam the hills south of {area:442}: use {item:7586} on one to capture it. Then walk up to the furbolg camp just east of them: nothing to kill yet."] = "Бешеные косолапы бродят по холмам к югу от {area:442}: используйте {item:7586} на одном из них, чтобы поймать его. Затем поднимитесь к лагерю фурболгов чуть восточнее: пока никого убивать не нужно.",
	-- ["The boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street."] = "Корабль причаливает к западу от деревни. Распорядитель полетов стоит на холме к югу от таверны; дающие задания – вдоль главной улицы.",
	-- ["{item:5382}: {npc:3667}, level 16; pull her away from the Highborne"] = "{item:5382}: {npc:3667}, 16-й уровень; выманите ее подальше от высокорожденных",
	-- ["{npc:3644}, on the pier"] = "{npc:3644}, на пирсе",
	-- ["{npc:3644}, where the pier meets the shore, on the way to the boat"] = "{npc:3644}, там, где пирс выходит на берег, по пути к кораблю",
}
