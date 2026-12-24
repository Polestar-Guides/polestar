-- Russian (ruRU): the guide forever/reputation/darnassus (forever/reputation/darnassus.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Darnassus Reputation"] = "Репутация: Дарнасс",
	-- {item:11040} Morrowgrain · {zone:1438} Teldrassil · {zone:1439} Darkshore
	["Cloth, {item:11040} and the {zone:1438} and {zone:1439} hubs: the quests pay most while you level."] = "Ткань, {item:11040} и центры заданий (зоны: {zone:1438} и {zone:1439}): во время прокачки больше всего дают задания.",
	-- {faction:69} Darnassus
	["Exalted with {faction:69}: in Classic, other races may buy the nightsabers"] = "Превознесение ({faction:69}): в Classic другие расы могут покупать ночных саблезубов",
	-- {quest:3803} Morrowgrain to Darnassus · {item:11040} Morrowgrain
	["{quest:3803}: 50 reputation for every 10 {item:11040}, as often as you like"] = "{quest:3803}: 50 репутации за каждые 10 шт. ({item:11040}), сколько угодно раз",
	-- {faction:69} Darnassus · {zone:1438} Teldrassil · {zone:1439} Darkshore
	["About 3,700 {faction:69} reputation from low-level quests in {zone:1438} and {zone:1439}"] = "Около 3700 репутации ({faction:69}) за задания низкого уровня (зоны: {zone:1438} и {zone:1439})",

	-- Step 1: Raedon Duskstriker, the cloth quartermaster
	-- {npc:14725} Raedon Duskstriker
	["{npc:14725}, the cloth quartermaster"] = "{npc:14725} — интендант по сбору тканей",
	-- {npc:14725} Raedon Duskstriker · {faction:69} Darnassus · {area:1659} Craftsmen's Terrace · {item:14047} Runecloth · {quest:7801} Additional Runecloth · {area:1662} Tradesmen's Terrace · {zone:1438} Teldrassil · {zone:1439} Darkshore · {zone:1440} Ashenvale · {area:188} Shadowglen · {area:186} Dolanaar · {area:442} Auberdine · {quest:4183} The True Masters · {zone:1428} Burning Steppes · {item:11040} Morrowgrain · {zone:1453} Stormwind · {zone:1455} Ironforge
	["{npc:14725} takes cloth for {faction:69}; he stands in the {area:1659}, in the north-east of {faction:69}, by the tailors. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:7801} pays 50 for every 20 {item:14047}, as often as you like. The Auction House in the {area:1662} is the quickest source of cloth. Forever pays low-level quests in full at any level, so {zone:1438}, {zone:1439} and {zone:1440} pay full reputation whenever you do them. After Wool come the optional hubs, best rate first: {area:188} (about 35 a minute), {area:186} (28) and {area:442} (23), then Silk, Mageweave and {item:14047}, {quest:4183} in the {zone:1428}, {item:11040} (a second repeatable turn-in), and {quest:7801} to Exalted. Every {faction:69} gain also gives a quarter as much to {zone:1453}, {zone:1455} and the Gnomeregan Exiles, except quests in the level 1-10 start areas. Legacy Diplomat adds up to 10% to every gain."] = "{npc:14725} принимает ткань за репутацию с фракцией «{faction:69}». Он стоит рядом с портными в районе «{area:1659}», на северо-востоке города ({faction:69}). За каждое из четырёх первых пожертвований по 60 штук дают по 150 репутации один раз: шерсть, шёлк, магическая ткань и {item:14047}. После пожертвования «{item:14047}» откроется задание «{quest:7801}»: каждая партия ткани ({item:14047}) из 20 штук даёт 50 репутации без ограничений. Быстрее всего купить ткань на аукционе в районе «{area:1662}». На Forever задания низкого уровня дают полную репутацию на любом уровне. Это касается и заданий в зонах {zone:1438}, {zone:1439} и {zone:1440}, когда бы вы их ни выполнили. После шерсти по желанию выполните задания в трёх местах, начиная с самого выгодного: {area:188} (около 35 репутации в минуту), {area:186} (28) и {area:442} (23). Затем сдайте шёлк, магическую ткань и {item:14047}, выполните задание «{quest:4183}» в зоне «{zone:1428}», сдайте {item:11040} (второе повторяемое задание) и повторяйте «{quest:7801}» до превознесения. Каждый прирост репутации с фракцией «{faction:69}» даёт ещё по четверти этой суммы трём фракциям: {zone:1453}, {zone:1455} и Изгнанники Гномрегана. Исключение — задания в начальных зонах 1–10-го уровней. «Дипломат наследия» увеличивает каждый прирост максимум на 10%.",
	-- {item:2592} Wool Cloth · {zone:1439} Darkshore · {zone:1440} Ashenvale
	["{item:2592}: furbolgs, satyrs and naga in {zone:1439} and {zone:1440}"] = "{item:2592}: фурболги, сатиры и наги в зонах {zone:1439} и {zone:1440}",

	-- Step 2: Shadowglen
	-- {zone:1438} Teldrassil · {area:256} Aldrassil
	["Optional: the Night Elf start glade in north-east {zone:1438}, about 1,050 reputation in 30 minutes at 60. The givers stand around {area:256}, the great tree. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "По желанию: стартовая поляна ночных эльфов на северо-востоке зоны «{zone:1438}». На 60-м уровне можно получить около 1 050 репутации за 30 минут. Задания дают вокруг великого дерева {area:256}. На Forever эти старые задания дают полную репутацию на любом уровне. Если не хотите здесь задерживаться, пропустите этот шаг.",

	-- Step 3: Shadowglen: the glade and the spider den
	-- {area:188} Shadowglen
	["{area:188}: the glade and the spider den"] = "{area:188}: поляна и паучье логово",
	-- {area:256} Aldrassil · {item:3297} Fel Moss · {npc:8584} Iverron
	["The nightsabers and boars roam the glade; the grells around {area:256} drop the {item:3297}; the totems stand in the furbolg camp north-west of the tree; the Webwood spiders live in the cave north of the glade. {npc:8584} waits outside that cave."] = "По поляне бродят ночные саблезубы и кабаны. Вокруг дерева {area:256} обитают грелли, с них выпадает {item:3297}. Тотемы стоят в лагере фурболгов к северо-западу от дерева. Пауки чащобы живут в пещере к северу от поляны. Снаружи у входа ждёт {npc:8584}.",

	-- Step 4: Shadowglen: first hand-in
	-- {area:188} Shadowglen
	["{area:188}: first hand-in"] = "{area:188}: первая сдача заданий",

	-- Step 5: Shadowglen: the egg and the antidote
	-- {area:188} Shadowglen
	["{area:188}: the egg and the antidote"] = "{area:188}: яйцо и противоядие",
	-- {quest:917} Webwood Egg · {item:10640} Webwood Ichor
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	["The {quest:917} lies at the back of the spider cave; the mushrooms grow by the trees, the lilies by the pools, and the {item:10640} drops from the Webwood Lurkers."] = "В глубине паучьей пещеры лежит {quest:917}. Грибы растут у деревьев, лилии — у водоёмов, а с чащобных тенетников падает {item:10640}.",

	-- Step 6: Shadowglen: last hand-in
	-- {area:188} Shadowglen
	["{area:188}: last hand-in"] = "{area:188}: последняя сдача",
	-- {npc:8584} Iverron
	["{npc:8584}, outside the spider cave"] = "{npc:8584}, снаружи у паучьей пещеры",

	-- Step 7: Dolanaar
	-- {faction:69} Darnassus · {npc:2151} Moon Priestess Amara
	["Optional: the village on the road to {faction:69}, about 1,250 reputation in 45 minutes at 60. Forever pays these old quests in full at any level. Skip this step to skip the hub.\n{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "Необязательно: деревня по пути в город {faction:69}. На 60-м уровне здесь можно набрать около 1250 очков репутации за 45 минут. На Forever эти старые задания дают полную репутацию на любом уровне. Чтобы обойти деревню, пропустите этот шаг.\n{npc:2151} патрулирует дорогу к западу от деревни. Если её нет там, куда указывает стрелка, идите по дороге, пока не встретите её.",

	-- Step 8: Dolanaar: Denalan and the lake
	-- {area:186} Dolanaar · {npc:2080} Denalan
	["{area:186}: {npc:2080} and the lake"] = "{area:186}: {npc:2080} и озеро",
	-- {npc:2080} Denalan · {area:259} Lake Al'Ameth · {npc:2107} Gaerolas Talvethren · {area:260} Starbreeze Village · {area:186} Dolanaar
	["{npc:2080} tends his garden on the south-east shore of {area:259}; {npc:2107} stands upstairs in a house in {area:260}, east of {area:186}: go up inside, the arrow cannot tell the floors apart."] = "{npc:2080} ухаживает за своим садом на юго-восточном берегу (место: {area:259}); {npc:2107} стоит на верхнем этаже дома (место: {area:260}, к востоку от {area:186}): поднимитесь внутри дома, Стрелка не различает этажи.",

	-- Step 9: Dolanaar: the woods around the village
	-- {area:186} Dolanaar
	["{area:186}: the woods around the village"] = "{area:186}: лес вокруг деревни",
	-- {faction:69} Darnassus · {npc:2038} Lord Melenas · {area:258} Fel Rock · {npc:2107} Gaerolas Talvethren
	-- plural, as words: Gnarlpine Ambushers = {npc:2152} Gnarlpine Ambusher
	["The timberlings by the lake drop seeds and sprouts; the Gnarlpine Ambushers lurk on the road west to {faction:69}; {npc:2038} waits deep in {area:258}, north-west of the village; the dreamcatcher lies in the furbolg camp east of the village, by {npc:2107}; the Nightsabers west of the village carry the pelts."] = "С древесников у озера падают семена и ростки. На дороге, ведущей на запад в город {faction:69}, прячутся засадники из племени Кривой Сосны. К северо-западу от деревни находится {area:258}; в глубине пещеры вас ждёт {npc:2038}. Ловец снов лежит в лагере фурболгов к востоку от деревни, рядом с ним — {npc:2107}. Шкуры добывайте с ночных саблезубов к западу от деревни.",

	-- Step 10: Dolanaar: first hand-in
	-- {area:186} Dolanaar
	["{area:186}: first hand-in"] = "{area:186}: первая сдача",
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "{npc:2151} патрулирует дорогу к западу от деревни: если ее нет у стрелки, идите по дороге, пока не встретите ее.",

	-- Step 11: Dolanaar: the Ban'ethil Barrow Den's entrance
	-- {area:186} Dolanaar · {area:262} Ban'ethil Barrow Den
	["{area:186}: the {area:262}'s entrance"] = "{area:186}: вход в обитель {area:262}",

	-- Step 12: Dolanaar: the relics and Ferocitas
	-- {area:186} Dolanaar
	["{area:186}: the relics and Ferocitas"] = "{area:186}: реликвии и Фероситас",
	-- {area:262} Ban'ethil Barrow Den · {area:186} Dolanaar
	-- plural, as words: Gnarlpine Mystics = {npc:7235} Gnarlpine Mystic
	["The four relics of Wakening lie in the {area:262}, south-west of {area:186}; Ferocitas and the Gnarlpine Mystics camp east of the village."] = "{area:262}: здесь лежат четыре реликвии Пробуждения. Обитель находится к юго-западу от деревни {area:186}. Фероситас и мистики из племени Кривой Сосны разбили лагерь к востоку от деревни.",
	-- {item:8050} Tallonkai's Jewel · {quest:2459} Ferocitas the Dream Eater
	["{item:8050}, from {quest:2459}"] = "{item:8050}: {quest:2459}",

	-- Step 13: Dolanaar: Ursal the Mauler
	-- {quest:486} Ursal the Mauler · {area:478} Pools of Arlithrien · {zone:1438} Teldrassil
	["{quest:486}, a big bear, roams the {area:478} in south-west {zone:1438}."] = "{quest:486} — большой медведь. Он бродит в местности {area:478} на юго-западе зоны {zone:1438}.",

	-- Step 14: Auberdine
	-- {area:442} Auberdine · {zone:1439} Darkshore · {area:702} Rut'theran Village
	["Optional: {area:442} in {zone:1439}, a boat trip from {area:702}, about 1,400 reputation in an hour at 60. The givers stand along the town's street and pier. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "Необязательно: {area:442}, зона {zone:1439}. Садитесь на корабль у причала {area:702}. На 60-м уровне здесь можно набрать около 1400 очков репутации за час. Задания дают на улице города и на причале. На Forever эти старые задания дают полную репутацию на любом уровне. Чтобы обойти город, пропустите этот шаг.",

	-- Step 15: Auberdine: the coast and the woods
	-- {area:442} Auberdine
	["{area:442}: the coast and the woods"] = "{area:442}: побережье и лес",
	-- {area:445} Cliffspring Falls
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["The furbolg camp and the Rabid Thistle Bears are in the woods south of town, and the bones lie on the beach south of town. The relics come from the Highborne ghosts of the Ruins of Ameth'Aran to the south-east, where Anaya's ghost also walks, and the mushrooms grow in the {area:445} cave to the north-east."] = "К югу от города в лесу найдите лагерь фурболгов и бешеных колючешерстных медведей, а на пляже — кости. Реликвии падают с призраков высокорождённых в руинах Амет'Арана к юго-востоку от города. Там же бродит призрак Анайи. Грибы растут в пещере на северо-востоке, в местности {area:445}.",
	["the corrupt furbolg camp south of town"] = "лагерь оскверненных фурболгов к югу от городка",
	-- {npc:2164} Rabid Thistle Bear · {item:7586} Tharnariun's Hope · {npc:3701} Tharnariun Treetender
	["{npc:2164}: use {item:7586} on it and lead it back to {npc:3701}"] = "{npc:2164}: примените к нему предмет «{item:7586}» и отведите медведя обратно туда, где ждёт {npc:3701}",
	-- {npc:2164} Rabid Thistle Bear
	["Capture a {npc:2164}"] = "Поймайте медведя: {npc:2164}",
	-- {quest:954} Bashal'Aran
	["the blue aura in the ruins of {quest:954}"] = "{quest:954}: синее сияние в руинах",

	-- Step 16: Auberdine: first hand-in
	-- {area:442} Auberdine
	["{area:442}: first hand-in"] = "{area:442}: первая сдача",

	-- Step 17: Auberdine: the furbolgs, the bears and the grells
	-- {area:442} Auberdine
	["{area:442}: the furbolgs, the bears and the grells"] = "{area:442}: фурболги, медведи и грелли",
	-- {quest:955} Bashal'Aran
	["The Blackwood furbolgs camp south of town; the grells of {quest:955}, east of town, drop the earrings; the sea turtle remains lie on the beach west of town."] = "Лагерь фурболгов из племени Чёрной Лапы находится к югу от города. К востоку от города расположен {quest:955}: с местных греллей падают серьги. Останки морской черепахи лежат на пляже к западу от города.",

	-- Step 18: Auberdine: second hand-in
	-- {area:442} Auberdine
	["{area:442}: second hand-in"] = "{area:442}: вторая сдача",

	-- Step 19: Auberdine: the seal, the Den Mother and the pelts
	-- {area:442} Auberdine · {npc:6788} Den Mother
	["{area:442}: the seal, the {npc:6788} and the pelts"] = "{area:442}: печать, {npc:6788} и шкуры",
	-- {item:5338} Ancient Moonstone Seal · {quest:956} Bashal'Aran · {npc:6788} Den Mother · {zone:1439} Darkshore
	-- plural, as words: Moonstalker Sires = {npc:2237} Moonstalker Sire
	["The {item:5338} drops from the satyrs of {quest:956}. The {npc:6788} lairs north-east of {quest:956}, and Moonstalker Sires and Matriarchs roam southern {zone:1439}."] = "{quest:956}: с местных сатиров падает {item:5338}. К северо-востоку от руин {quest:956} обитает {npc:6788}. Взрослые лунопарды и лунопарды-матриархи бродят на юге зоны {zone:1439}.",
	["the seal at the ancient flame"] = "Печать у древнего пламени",

	-- Step 20: A Donation of Silk
	-- {item:4306} Silk Cloth · {zone:1440} Ashenvale
	["{item:4306} drops from humanoids level 23 to 40: the satyrs and furbolgs of {zone:1440}, the Thistlefur and Foulweald camps, the Grimtotem of Stonetalon."] = "{item:4306} падает с гуманоидов 23–40-го уровней: в зоне {zone:1440} — с сатиров и фурболгов (лагеря племён Колючего Меха и Гиблой Чащи), в Когтистых горах — с тауренов племени Зловещего Тотема.",

	-- Step 21: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {zone:1444} Feralas · {zone:1446} Tanaris
	["{item:4338} drops from humanoids level 35 to 50: the Hatecrest naga and Gordunni ogres of {zone:1444}, the Dunemaul ogres of {zone:1446}."] = "{item:4338} падает с гуманоидов 35–50-го уровней: в зоне {zone:1444} — с наг из клана Гребня Ненависти и огров из клана Гордунни, в зоне {zone:1446} — с огров из клана Песчаного Молота.",

	-- Step 22: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:7801} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: the Deadwood furbolgs of {zone:1448}, the Winterfall furbolgs of {zone:1452}, the Scourge cultists of the Plaguelands. Keep any {item:14047} past the first 60 for {quest:7801}."] = "{item:14047} падает с гуманоидов 50-го уровня и выше: в зоне {zone:1448} — с фурболгов племени Мёртвого Леса, в зоне {zone:1452} — с фурболгов племени Зимней Спячки, в Чумных землях — со служителей культа Плети. Когда наберёте первые 60 штук, не выбрасывайте излишки: {item:14047} пригодится для задания «{quest:7801}».",

	-- Step 23: Morgan's Vigil: Dragonkin Menace
	-- {npc:9562} Helendis Riverhorn · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {quest:4183} The True Masters · {faction:69} Darnassus · {object:2117} Stormwind Keep · {zone:1453} Stormwind · {npc:7044} Black Drake · {npc:7040} Black Dragonspawn · {npc:7041} Black Wyrmkin
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["{npc:9562} at {area:2418}, in the south-east of the {zone:1428}, starts {quest:4183}: 175 {faction:69} reputation for two quests (in full at any level in Forever), and the chain goes on to {object:2117} for 175 {zone:1453}. The Black Broodlings and the {npc:7044} live on the slopes north of the Vigil; the {npc:7040} and {npc:7041} west of it, in the middle of the zone."] = "{npc:9562} даёт задание «{quest:4183}» на посту {area:2418}, на юго-востоке зоны {zone:1428}. За два задания вы получите 175 очков репутации с фракцией {faction:69} (на Forever — полностью на любом уровне). Дальше по цепочке вас ждёт {object:2117} и ещё 175 очков репутации с городом {zone:1453}. На склонах к северу от Дозора обитают чёрные дракончики и {npc:7044}. К западу от Дозора, в центре зоны, встречаются {npc:7040} и {npc:7041}.",

	-- Step 24: Lakeshire: Magistrate Solomon
	-- {npc:344} Magistrate Solomon · {area:69} Lakeshire · {object:2117} Stormwind Keep · {zone:1453} Stormwind · {faction:69} Darnassus · {npc:7916} Erelas Ambersky · {area:702} Rut'theran Village · {zone:1452} Winterspring · {zone:1448} Felwood · {area:2479} Emerald Sanctuary · {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {zone:1422} Western Plaguelands · {item:12663} Glyphed Oaken Branch
	["{npc:344} waits in the town hall of {area:69}; his next quest takes you to {object:2117} (the {zone:1453} guide follows it). Other {faction:69} quests at this level, for when you pass by: {npc:7916} in {area:702} has a wildkin chain into {zone:1452} (325 in all, with Ranshalla's escort), Arei's escort in {zone:1448} pays 150 after the {area:2479}'s chain, {npc:10739} at the {area:202} in the {zone:1422} 100 for the {item:12663}, and Put Her Down in Upper Blackrock Spire 100 with a group."] = "{area:69}: в ратуше вас ждёт {npc:344}. Следующая цель по его заданию — {object:2117}; продолжение смотрите в гайде «{zone:1453}». На этом уровне можно попутно набрать ещё репутации с фракцией {faction:69}. В поселении {area:702} цепочку про совухов даёт {npc:7916}; она ведёт в зону {zone:1452} и даёт в сумме 325 очков с учётом сопровождения Раншаллы. В зоне {zone:1448} после цепочки из местности {area:2479} сопровождение Арея даст 150 очков. В зоне {zone:1422}, в местности {area:202}, вас ждёт {npc:10739}: за предмет «{item:12663}» получите 100 очков. Ещё 100 даст задание «Устранение опасности» в верхней части пика Чёрной горы, для которого нужна группа.",

	-- Step 25: Morrowgrain (optional)
	-- {item:11040} Morrowgrain
	["{item:11040} (optional)"] = "{item:11040} (необязательно)",
	-- {quest:3803} Morrowgrain to Darnassus · {item:11040} Morrowgrain · {npc:6735} Innkeeper Saelienne · {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil · {zone:1453} Stormwind · {zone:1455} Ironforge
	["{quest:3803} takes 10 {item:11040} for 50, as often as you like, and pays in full at 60. The chain before it is level 50: 220. {npc:6735} sends you to {npc:3516} in the {area:1658}; he wants 20 {quest:3764}. (The innkeepers of {zone:1453} and {zone:1455} give the same start.)"] = "{quest:3803}: сдавайте предмет «{item:11040}» по 10 штук за 50 очков репутации. Число сдач не ограничено, на 60-м уровне награда полная. Предшествующая цепочка рассчитана на 50-й уровень и даёт 220 очков. {npc:6735} отправит вас в район {area:1658}, где вас ждёт {npc:3516}. Ему нужна {quest:3764} — 20 штук. (То же начальное задание дают хозяева таверн в городах {zone:1453} и {zone:1455}.)",

	-- Step 28: Un'Goro Crater: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {item:11040} Morrowgrain
	["Dig {quest:3764} from the dirt mounds all over the crater; most of the crater's beasts and the Gorishi silithids drop it too, about one kill in three. Take far more than 20: every pouch use takes 2, about 18 for each 10 {item:11040}."] = "{quest:3764} встречается в кучках земли по всему кратеру. Её также можно добыть с большинства местных зверей и силитидов Гориши — примерно с каждого третьего убитого. Наберите гораздо больше 20: на каждое использование сумки уходит 2 порции почвы, а на каждые 10 штук предмета «{item:11040}» — около 18 порций.",

	-- Step 29: Darnassus: Morrowgrain Research
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047}, beside Fandral in the {area:1658}, takes the soil."] = "{area:1658}: рядом с Фэндралом стоит {npc:9047}. Он принимает почву.",

	-- Step 31: Darnassus: Morrowgrain Research
	-- {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave
	["{npc:3516} stands upstairs in the {area:1658}."] = "{area:1658}: наверху стоит {npc:3516}.",

	-- Step 33: Darnassus: Morrowgrain Research
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil · {item:11040} Morrowgrain
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}. Each casing needs a seed packet and 2 {quest:3764}, only about one in three holds {item:11040} (1 to 5), and the pouch works once every 10 minutes."] = "{area:1658}: в здании друидов наверху стоит {npc:4217}. На каждый стручок нужны пакет семян и почва: {quest:3764} × 2. Лишь примерно в каждом третьем стручке попадается {item:11040} (от 1 до 5 штук). Сумку можно использовать раз в 10 минут.",
	-- {item:11040} Morrowgrain
	["{item:11040}: grow it here and open the casings"] = "{item:11040}: выращивайте растение здесь и вскрывайте стручки",

	-- Step 34: Morrowgrain to Darnassus
	-- {item:11040} Morrowgrain · {npc:4217} Mathrengyl Bearwalker · {quest:3764} Un'Goro Soil · {item:14047} Runecloth · {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold · {zone:1444} Feralas
	["Every 10 {item:11040}: 50 reputation at {npc:4217}. Keep the pouch and buy seeds as you go. It is slow: about 9 casings, 90 minutes of pouch waits, 18 {quest:3764} and 9 seed packets for each hand-in, a little over 30 reputation an hour, so run it beside the {item:14047}. {npc:7879} at {area:1116} in {zone:1444} takes {item:11040} at the same rate, 25 for 5, after his own quest."] = "{npc:4217} даёт 50 репутации за каждые 10 шт. {item:11040}. Оставьте мешочек и докупайте семена по мере надобности. Способ медленный: на одну сдачу уходит около 9 оболочек, 90 минут ожидания мешочка, 18 порций почвы ({quest:3764}) и 9 пакетиков семян. Это чуть больше 30 репутации в час, так что параллельно собирайте ткань: {item:14047}. {npc:7879} (зона: {zone:1444}, место: {area:1116}) после своего задания принимает {item:11040} по той же ставке: 25 репутации за 5 штук.",

	-- Step 35: Additional Runecloth to Honored
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Honored"] = "{quest:7801} до уровня «Уважение»",
	-- {quest:7801} Additional Runecloth · {item:14047} Runecloth · {quest:4183} The True Masters · {item:11040} Morrowgrain · {faction:69} Darnassus · {zone:1439} Darkshore · {area:415} Astranaar · {zone:1440} Ashenvale · {zone:1444} Feralas
	["{quest:7801}: 50 reputation for 20 {item:14047}, as often as you like. After the four first donations a Human, Dwarf or Gnome stands at Friendly 700 of 6,000, so Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (Night Elves start 900 higher: 88 turn-ins; Skyborne start at Neutral 500, so 7,900 away: 158, two fewer after Exploring the Alliance). {quest:4183} and the {item:11040} chain above take 8 turn-ins off, and every 10 {item:11040} you hand in counts as one more; each hub you did takes 20 to 28 more off. More quests pay {faction:69} in full at any level in Forever: the rest of {zone:1439} (about 3,400 more), {area:415} in {zone:1440} (about 3,900) and Feathermoon in {zone:1444} (about 1,700). Every city gain also gives a quarter as much to the other three Alliance cities (not counted here). Hand in all your {item:14047} at once."] = "{quest:7801}: 50 репутации за 20 шт. {item:14047}, число сдач не ограничено. После первых четырёх пожертвований у людей, дворфов и гномов дружелюбие: 700 из 6 000. До уважения не хватает 5 300: это 106 сдач, или 2 120 шт. {item:14047}. Ночные эльфы начинают на 900 выше: 88 сдач. У небеснорождённых в начале равнодушие, 500 очков. Им не хватает 7 900: это 158 сдач, а после задания «Знакомство с Альянсом» — на две меньше. Задание {quest:4183} и описанная выше цепочка на {item:11040} заменяют 8 сдач ткани. Каждые сданные 10 шт. {item:11040} заменяют ещё одну, а каждый пройденный узел заданий — ещё от 20 до 28. В Forever на любом уровне можно получить полную репутацию с фракцией {faction:69} и за другие задания: оставшиеся задания в зоне {zone:1439} (ещё около 3 400), {area:415} в зоне {zone:1440} (около 3 900) и крепость Оперенной Луны в зоне {zone:1444} (около 1 700). При каждом приросте репутации с городом остальные три города Альянса получают по четверти этого прироста (здесь не учтено). Сдайте весь запас ткани {item:14047} за один раз.",

	-- Step 36: Additional Runecloth to Revered
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Revered"] = "{quest:7801} до уровня «Почтение»",
	-- {item:14047} Runecloth
	["Honored: in Classic Darnassus's vendors take 10% off for you, Lelanai's nightsabers (20g, the swift ones 200g) included; Forever has not settled it, and guide sites report 5% at Friendly rising to 20% at Exalted. Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "Уважение: в Classic торговцы Дарнасса дают вам скидку 10%, в том числе на ночных саблезубов Леланай (20 золотых, стремительные — 200). Для Forever точных данных пока нет: по сведениям сайтов с гайдами, скидка растёт с 5% при дружелюбии до 20% при превознесении. От уважения до почтения нужно 12 000 репутации: 240 сдач, или 4 800 шт. {item:14047}.",

	-- Step 37: Additional Runecloth to Exalted
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Exalted"] = "{quest:7801} до уровня «Превознесение»",
	-- {item:14047} Runecloth · {area:1658} Cenarion Enclave · {faction:69} Darnassus
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. At Exalted, Lelanai at the {area:1658} in {faction:69} sells her nightsabers to other races in Classic; the Saber and Swift Saber guides cover them."] = "От почтения до превознесения нужно 21 000 репутации: 420 сдач, или 8 400 шт. {item:14047}. В Classic при превознесении Леланай продаёт ночных саблезубов и представителям других рас. Город: {faction:69}, район: {area:1658}. Подробнее — в гайдах по обычным и стремительным саблезубам.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["About 3,700 {faction:69} reputation from low-level quests in {zone:1438} and {zone:1439} (in Classic, a fifth of it at 60)"] = "Около 3700 репутации ({faction:69}) за задания низкого уровня (зоны: {zone:1438} и {zone:1439}) (в Classic на 60 уровне – пятая часть)",
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Добыча здесь: адепты Тьмы ({npc:8546}) и темные маги (уровень 58-60); каждое убийство Плети здесь также дает репутацию ({object:92525}, см. тот гайд). Подойдет и аукцион.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Добыча здесь: огры из клана Песчаного Молота (уровень 45-48). Подойдет и аукцион.",
	-- ["Keep handing in {quest:7801} until {faction:69} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Сдавайте задание {quest:7801}, пока репутация ({faction:69}) не дойдет до превознесения. {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
	-- ["Keep handing in {quest:7801}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Продолжайте сдавать: {quest:7801}, по 20 шт. ({item:14047}). {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
	-- ["Riverpaw Bandits and Taskmasters (level 16-18) drop it here. The Auction House works too."] = "Добыча здесь: бандиты ({npc:452}) и надсмотрщики из стаи Речной Лапы (уровень 16-18). Подойдет и аукцион.",
	-- ["Syndicate Mercenaries at Stromgarde (level 31-32) drop it here. The Auction House works too."] = "Добыча здесь: наемники Синдиката у Стромгарда (уровень 31-32). Подойдет и аукцион.",
	-- ["{npc:14725} takes cloth for {faction:69} in {faction:69}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7801} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14725} принимает ткань для фракции {faction:69} (место: {faction:69}). Первые пожертвования шерсти, шелкового материала, магической ткани и предмета {item:14047} (по 60 шт.) делаются один раз и дают больше всего репутации за ткань; после них {quest:7801} повторяется до превознесения. Превознесение у города другой расы позволяет покупать транспорт этой расы. Бонус наследия Forever «Дипломат» ускоряет рост репутации.",
	-- ["{npc:14725}: {item:14047} delivered"] = "{npc:14725}: {item:14047} сдано",
	-- ["{quest:7801} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7801}: 20 шт. ({item:14047}) за сдачу, повторяется сколько угодно. Приносите {item:14047} партиями по 20 и сдавайте все сразу, одну сдачу за другой. {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
}
