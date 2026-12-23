-- Russian (ruRU): the guide forever/reputation/gnomeregan-exiles (forever/reputation/gnomeregan-exiles.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Gnomeregan Exiles Reputation"] = "Репутация: Изгнанники Гномрегана",
	-- {npc:9616} Laris Geardawdle · {zone:1426} Dun Morogh · {zone:1455} Ironforge
	["Cloth, {npc:9616}'s ooze quests and the {zone:1426} hubs, which pay {zone:1455} too: best done while leveling."] = "Ткань, задания NPC {npc:9616} на слизней и центры заданий (зона {zone:1426}), которые дают репутацию и с {zone:1455}: лучше всего во время прокачки.",
	-- {faction:54} Gnomeregan Exiles
	["Exalted with {faction:54}: in Classic, other races may buy the mechanostriders"] = "Превознесение ({faction:54}): в Classic другие расы могут покупать механодолгоногов",
	-- {area:133} Gnomeregan · {npc:9616} Laris Geardawdle · {quest:4262} Overmaster Pyron
	["400 {area:133} reputation from {npc:9616}'s ooze jars and {quest:4262} (level 52-54)"] = "400 репутации ({area:133}) за банки со слизью для NPC {npc:9616} и задание {quest:4262} (уровень 52-54)",
	-- {area:133} Gnomeregan · {zone:1426} Dun Morogh · {zone:1455} Ironforge
	["About 3,000 {area:133} reputation from low-level quests in {zone:1426}, paid to {zone:1455} too"] = "Около 3000 репутации ({area:133}) за задания низкого уровня (зона {zone:1426}), идет и в {zone:1455}",

	-- Step 1: Bubulo Acerbus, the cloth quartermaster
	-- {npc:14724} Bubulo Acerbus
	["{npc:14724}, the cloth quartermaster"] = "{npc:14724} — интендант по сбору ткани",
	-- {npc:14724} Bubulo Acerbus · {faction:54} Gnomeregan Exiles · {object:171524} Tinker Town · {zone:1455} Ironforge · {item:14047} Runecloth · {quest:7812} Additional Runecloth · {zone:1426} Dun Morogh · {npc:4077} Gaxim Rustfizzle · {area:132} Coldridge Valley · {area:131} Kharanos · {npc:9616} Laris Geardawdle · {quest:4262} Overmaster Pyron · {area:133} Gnomeregan · {zone:1453} Stormwind · {zone:1457} Darnassus
	["{npc:14724} takes cloth for the {faction:54}; he stands in {object:171524} in {zone:1455}, by the tram. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:7812} pays 50 for every 20 {item:14047}, as often as you like. The Auction House in the Commons is the quickest source of cloth. Forever pays low-level quests in full at any level, so {zone:1426} and {npc:4077}'s quests in Stonetalon pay full reputation whenever you do them. After Wool come the optional {zone:1426} hubs, best rate first: {area:132} (about 38 a minute), {area:131} (26) and the quarry (17), then Silk, Mageweave and {item:14047}, {npc:9616}'s ooze quests and {quest:4262} (400), and {quest:7812} to Exalted. Every {area:133} gain also gives a quarter as much to {zone:1453}, {zone:1455} and {zone:1457}, except quests in the level 1-10 start areas. Legacy Diplomat adds up to 10% to every gain."] = "{npc:14724} принимает ткань для фракции {faction:54}. Он стоит у метро (город: {zone:1455}, район: {object:171524}). Первая сдача каждого вида ткани даёт 150 репутации: нужно по 60 шт. шерсти, шёлка, магической ткани и ткани {item:14047}. После первой сдачи {item:14047} открывается задание {quest:7812}: 50 репутации за каждые 20 шт. {item:14047}, без ограничений. Быстрее всего купить ткань на аукционе в Общем зале. В Forever за низкоуровневые задания дают полную репутацию на любом уровне. Это касается и заданий в зоне {zone:1426}, и тех, что даёт {npc:4077} в Когтистых горах. После шерсти можно пройти узлы заданий в зоне {zone:1426}. В порядке убывания репутации в минуту: {area:132} (около 38), {area:131} (26) и карьер (17). Затем сдайте шёлк, магическую ткань и {item:14047}, выполните задания на слизнюков, которые даёт {npc:9616}, и задание {quest:4262} (400 репутации). После этого повторяйте {quest:7812} до превознесения. При каждом приросте репутации с городом {area:133} города {zone:1453}, {zone:1455} и {zone:1457} получают по четверти этого прироста. Исключение — задания в стартовых зонах уровней 1–10. «Дипломат» из наследия увеличивает каждый прирост максимум на 10%.",
	-- {item:2592} Wool Cloth · {zone:1432} Loch Modan · {zone:1437} Wetlands
	["{item:2592}: troggs, gnolls and kobolds in {zone:1432} and the {zone:1437}"] = "{item:2592}: трогги, гноллы и кобольды в зонах {zone:1432} и {zone:1437}",

	-- Step 2: Coldridge Valley
	-- {area:131} Kharanos · {npc:658} Sten Stoutarm · {npc:713} Balir Frosthammer · {area:77} Anvilmar
	["Optional: the Dwarf and Gnome start valley south-west of {area:131}, about 1,150 reputation in 30 minutes at 60. {npc:658} and {npc:713} stand at {area:77}. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "Необязательно: стартовая долина дворфов и гномов к юго-западу от города {area:131}. На 60-м уровне — около 1 150 репутации за 30 минут. У крепости {area:77} стоят {npc:658} и {npc:713}. В Forever за эти старые задания дают полную репутацию на любом уровне. Если не хотите проходить этот узел заданий, пропустите шаг.",

	-- Step 3: Coldridge: wolves, troggs and Felix Whindlebolt's things
	-- {npc:8416} Felix Whindlebolt
	["Coldridge: wolves, troggs and {npc:8416}'s things"] = "Холодная долина: волки, трогги и вещи, которые потерял {npc:8416}",
	-- {area:77} Anvilmar · {npc:8416} Felix Whindlebolt
	["The wolves roam the valley floor; the troggs dig in the camps east of {area:77}; {npc:8416}'s box, chest and bucket lie in the trogg camps."] = "Волки бродят по дну долины. Трогги ведут раскопки в лагерях к востоку от крепости {area:77}. Там же лежат ящик, сундук и ведро, которые ищет {npc:8416}.",

	-- Step 4: Coldridge: Anvilmar and Talin Keeneye
	-- {area:77} Anvilmar · {npc:714} Talin Keeneye
	["Coldridge: {area:77} and {npc:714}"] = "Холодная долина: {area:77} и {npc:714}",

	-- Step 5: Coldridge: Grelin Whitebeard and the troll cave
	-- {npc:786} Grelin Whitebeard
	["Coldridge: {npc:786} and the troll cave"] = "Холодная долина: {npc:786} и пещера троллей",
	-- {npc:786} Grelin Whitebeard · {area:77} Anvilmar
	["{npc:786} camps south of {area:77}, at the mouth of the troll cave; the journal lies at the back of the cave."] = "{npc:786} разбил лагерь к югу от крепости {area:77}, у входа в пещеру троллей. Дневник лежит в самом конце пещеры.",

	-- Step 6: Coldridge: the hot Mornbrew
	["Coldridge: the hot Mornbrew"] = "Холодная долина: горячий утренний напиток",
	-- {npc:836} Durnan Furcutter · {area:77} Anvilmar
	["The Scalding Mornbrew cools in five minutes: run straight to {npc:836} at {area:77}."] = "Обжигающий утренний напиток остынет через пять минут. Бегите прямо в крепость {area:77}: там вас ждёт {npc:836}.",

	-- Step 7: Coldridge: on to Kharanos
	-- {area:131} Kharanos
	["Coldridge: on to {area:131}"] = "Холодная долина: дальше — {area:131}",
	-- {npc:1252} Senir Whitebeard · {area:131} Kharanos
	["{npc:1252}, in {area:131}"] = "{npc:1252}, здесь: {area:131}",
	-- {npc:6806} Tannok Frosthammer
	["{npc:6806}, in the inn"] = "{npc:6806}, в таверне",

	-- Step 8: Kharanos
	-- {area:131} Kharanos · {area:133} Gnomeregan · {area:2102} Thunderbrew Distillery · {area:189} Steelgrill's Depot
	["Optional: {area:131} and the Brewnall and {area:133} roads around it, about 1,300 reputation in 50 minutes at 60. Most givers stand in and around the {area:2102} and at {area:189} east of it. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "Необязательно: {area:131} и окрестные дороги, ведущие в посёлок Пивоваров и город {area:133}. На 60-м уровне — около 1 300 репутации за 50 минут. Основные места с заданиями — {area:2102} (внутри и рядом) и {area:189} к востоку от неё. В Forever за эти старые задания дают полную репутацию на любом уровне. Если не хотите проходить этот узел заданий, пропустите шаг.",

	-- Step 9: Kharanos: the hills and the depot
	-- {area:131} Kharanos
	["{area:131}: the hills and the depot"] = "{area:131}: холмы и посёлок Сталежара",
	-- {area:131} Kharanos · {area:136} Grizzled Den · {area:133} Gnomeregan
	["The boars and bears roam around {area:131}; the wendigos live in the {area:136} south-west of town; the leper gnomes at the {area:133} road carry the cogs and gears; Rumbleshot's ammo lies at his camp west of town."] = "Кабаны и медведи бродят в окрестностях города {area:131}. Вендиго обитают в пещере {area:136} к юго-западу от города. Винтики и шестерёнки добываются с прокажённых гномов у дороги в город {area:133}. Боеприпасы Громострела лежат в его лагере к западу от города.",

	-- Step 10: Kharanos: back in town
	-- {area:131} Kharanos
	["{area:131}: back in town"] = "{area:131}: возвращение в город",

	-- Step 11: Kharanos: Brewnall and Frostmane Hold
	-- {area:131} Kharanos · {quest:287} Frostmane Hold
	["{area:131}: Brewnall and {quest:287}"] = "{area:131}: посёлок Пивоваров и {quest:287}",
	-- {npc:1374} Rejold Barleybrew · {area:137} Brewnall Village · {area:131} Kharanos · {quest:287} Frostmane Hold
	["{npc:1374} stands by {area:137} on the lake north-west of {area:131}; {quest:287} is the troll cave west of it."] = "",
	["walk to the back of the cave"] = "",

	-- Step 12: Kharanos: last hand-in
	-- {area:131} Kharanos
	["{area:131}: last hand-in"] = "{area:131}: последняя сдача",

	-- Step 13: The quarry and Amberstill Ranch
	-- {area:803} Amberstill Ranch
	["The quarry and {area:803}"] = "Карьер и {area:803}",
	-- {zone:1426} Dun Morogh · {npc:264936} Earthseer Farsen · {area:134} Gol'Bolar Quarry · {area:803} Amberstill Ranch
	["Optional: eastern {zone:1426}, from {npc:264936}'s camp to the {area:134} and {area:803}, about 500 reputation in 30 minutes at 60. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "Необязательно: восток зоны {zone:1426}. Начните в лагере, где стоит {npc:264936}, затем посетите {area:134} и {area:803}. На 60-м уровне — около 500 репутации за 30 минут. В Forever за эти старые задания дают полную репутацию на любом уровне. Если не хотите проходить этот узел заданий, пропустите шаг.",

	-- Step 14: The quarry: troggs, spies and Vagash
	-- {npc:1388} Vagash
	["The quarry: troggs, spies and {npc:1388}"] = "Карьер: трогги, шпионы и {npc:1388}",
	-- {area:134} Gol'Bolar Quarry · {npc:1388} Vagash · {area:803} Amberstill Ranch
	["The Dark Iron Spies lurk around Farsen's camp; the troggs dig in the {area:134}; {npc:1388}, a big snow leopard, prowls the hills above {area:803}."] = "Шпионы из клана Чёрного Железа прячутся вокруг лагеря Фарсена. Место раскопок троггов — {area:134}. По холмам над фермой бродит большой снежный барс {npc:1388}; ориентир внизу — {area:803}.",

	-- Step 15: The Reports
	-- {npc:1274} Senator Barin Redstone
	["{npc:1274}, in the throne room"] = "{npc:1274} — в тронном зале",

	-- Step 16: A Donation of Silk
	-- {item:4306} Silk Cloth · {zone:1437} Wetlands
	["{item:4306} drops from humanoids level 23 to 40: the Dragonmaw of the {zone:1437}, the Syndicate of Alterac and Arathi, Stranglethorn's trolls."] = "{item:4306} выпадает с гуманоидов 23–40-го уровней: орков клана Драконьей Пасти (зона: {zone:1437}), членов Синдиката в Альтераке и Арати и троллей Тернистой долины.",

	-- Step 17: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {object:147516} Dark Iron · {zone:1418} Badlands · {zone:1427} Searing Gorge · {zone:1446} Tanaris · {zone:1444} Feralas
	["{item:4338} drops from humanoids level 35 to 50: the Shadowforge and {object:147516} dwarves of the {zone:1418} and {zone:1427}, the Dunemaul ogres of {zone:1446}, the Hatecrest naga of {zone:1444}."] = "{item:4338} выпадает с гуманоидов 35–50-го уровней: дворфов Тенегорна и клана «{object:147516}» (зоны: {zone:1418} и {zone:1427}), огров из клана Песчаного Молота ({zone:1446}) и наг из клана Гребня Ненависти ({zone:1444}).",

	-- Step 18: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:7812} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: the Scourge cultists and Scarlet Crusade in the Plaguelands, the Deadwood furbolgs of {zone:1448}, the Winterfall furbolgs of {zone:1452}. Keep any {item:14047} past the first 60 for {quest:7812}."] = "{item:14047} выпадает с гуманоидов 50-го уровня и выше: сектантов Плети и бойцов Алого ордена в Чумных землях, фурболгов из племени Мертвого Леса ({zone:1448}) и племени Зимней Спячки ({zone:1452}). После первых 60 сохраняйте всю оставшуюся ткань ({item:14047}) для задания «{quest:7812}».",

	-- Step 19: Tinker Town: Laris Geardawdle
	-- {npc:9616} Laris Geardawdle · {object:171524} Tinker Town · {area:133} Gnomeregan
	["{npc:9616} in {object:171524} wants ooze samples for her research: 150 {area:133} reputation for each of her two quests (in full at any level in Forever). She hands you the empty jars."] = "{object:171524}: здесь {npc:9616} выдаёт пустые банки и просит собрать образцы слизи для исследований. За каждое из двух её заданий дают по 150 репутации с фракцией «{area:133}» (в Forever — полностью на любом уровне).",

	-- Step 20: Felwood: Cursed and Tainted Oozes
	-- {zone:1448} Felwood
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{zone:1448}: Cursed and Tainted Oozes"] = "{zone:1448}: проклятые и оскверненные слизнюки",
	-- {area:1763} Jaedenar · {area:1765} Bloodvenom Falls
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["Cursed and Tainted Oozes are found around the streams and fel pools near {area:1763} and {area:1765}."] = "Проклятые и оскверненные слизнюки водятся у ручьёв и водоёмов Скверны. Ориентиры: {area:1763} и {area:1765}.",

	-- Step 21: Tinker Town: the second jars
	-- {object:171524} Tinker Town
	["{object:171524}: the second jars"] = "{object:171524}: вторая партия банок",

	-- Step 22: Un'Goro Crater: Primal Oozes
	-- {zone:1449} Un'Goro Crater
	-- plural, as words: Primal Oozes = {npc:6557} Primal Ooze
	["{zone:1449}: Primal Oozes"] = "{zone:1449}: первобытные слизнюки",
	-- {area:537} Fire Plume Ridge
	-- plural, as words: Primal Oozes = {npc:6557} Primal Ooze · Glutinous Oozes = {npc:6559} Glutinous Ooze
	["Primal Oozes live in the pools around {area:537} in the middle of the crater. Muculent and Glutinous Oozes also fill the jars."] = "В центре кратера находится {area:537}. В водоёмах вокруг него обитают первобытные слизнюки. Для наполнения банок подойдут также склизкие и липкие слизнюки.",

	-- Step 23: Tinker Town: hand in
	-- {object:171524} Tinker Town
	["{object:171524}: hand in"] = "{object:171524}: сдайте задание",

	-- Step 24: Morgan's Vigil: Jalinda Sprig
	-- {npc:9561} Jalinda Sprig · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {quest:4262} Overmaster Pyron · {area:133} Gnomeregan · {area:1584} Blackrock Depths
	["{npc:9561} at {area:2418}, in the south-east of the {zone:1428}, wants {quest:4262} dead: 100 {area:133} reputation (in full at any level in Forever). Her next quest, Incendius!, needs a {area:1584} group: 100 more, in full."] = "{area:2418} находится на юго-востоке зоны «{zone:1428}». Там {npc:9561} просит убить цель задания «{quest:4262}». Награда — 100 репутации с фракцией «{area:133}» (в Forever — полностью на любом уровне). Для следующего задания, «Опалитель!», нужна группа в подземелье «{area:1584}». За него дают ещё 100, тоже полностью.",

	-- Step 25: Blackrock Mountain: Overmaster Pyron
	-- {area:254} Blackrock Mountain · {zone:1428} Burning Steppes · {quest:4262} Overmaster Pyron · {area:1584} Blackrock Depths
	["{area:254} stands in the west of the {zone:1428}. {quest:4262}, a fire elemental, walks the lava paths inside it, near the door of {area:1584} but outside the dungeon: at 60 you take him alone."] = "{area:254} находится на западе зоны «{zone:1428}». Внутри по тропам среди лавы ходит огненный элементаль {quest:4262}, рядом со входом в подземелье «{area:1584}», но снаружи самого подземелья. На 60-м уровне справитесь в одиночку.",

	-- Step 26: Morgan's Vigil: hand in
	-- {area:2418} Morgan's Vigil
	["{area:2418}: hand in"] = "{area:2418}: сдайте задание",

	-- Step 27: Additional Runecloth to Honored
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Honored"] = "{quest:7812} до уровня «Уважение»",
	-- {quest:7812} Additional Runecloth · {item:14047} Runecloth · {npc:9616} Laris Geardawdle · {npc:9561} Jalinda Sprig · {zone:1426} Dun Morogh · {npc:4077} Gaxim Rustfizzle · {object:171524} Tinker Town · {area:133} Gnomeregan
	["{quest:7812}: 50 reputation for 20 {item:14047}, as often as you like. After the four first donations a Human, Dwarf or Night Elf stands at Friendly 700 of 6,000, so Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (Gnomes start 900 higher: 88 turn-ins; Skyborne start at Neutral 2,000, so 6,400 away: 128, two fewer after Exploring the Alliance). {npc:9616}'s and {npc:9561}'s quests above take 8 turn-ins off; each {zone:1426} hub you did takes 10 to 26 more off. Outside Dun Morogh Gnomeregan pays little: {npc:4077}'s quests in Stonetalon (about 500) and {object:171524}'s {area:133} dungeon quests. Every city gain also gives a quarter as much to the other three Alliance cities (not counted here). Hand in all your {item:14047} at once."] = "{quest:7812}: сдавайте ткань ({item:14047}) по 20 штук за 50 репутации без ограничений. После первых четырёх пожертвований у людей, дворфов и ночных эльфов дружелюбие: 700 из 6 000. До уважения остаётся 5 300: 106 сдач, всего 2 120 шт. ({item:14047}). У гномов начальная репутация на 900 выше: 88 сдач. У небеснорождённых в начале равнодушие, 2 000 очков. Им остаётся 6 400: 128 сдач, а после задания «Знакомство с Альянсом» — на две меньше. Задания, которые выше дают {npc:9616} и {npc:9561}, заменяют 8 сдач. Каждая пройденная группа заданий в зоне «{zone:1426}» заменяет ещё от 10 до 26. За пределами Дун Морога репутации с Гномреганом дают мало: в Когтистых горах {npc:4077} даёт задания примерно на 500, а в районе «{object:171524}» можно взять задания в подземелье «{area:133}». При каждом приросте репутации с одним городом остальные три города Альянса получают по четверти этого количества (здесь не учтено). Сдайте сразу весь запас ткани ({item:14047}).",

	-- Step 28: Additional Runecloth to Revered
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Revered"] = "{quest:7812} до уровня «Почтение»",
	-- {faction:54} Gnomeregan Exiles · {npc:7955} Milli Featherwhistle · {item:14047} Runecloth
	["Honored: in Classic the {faction:54}' vendors take 10% off for you, {npc:7955}'s mechanostriders (20g, the swift ones 200g) included; Forever has not settled it, and guide sites report 5% at Friendly rising to 20% at Exalted. Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "В Classic при уважении торговцы фракции «{faction:54}» дают скидку 10%. Она действует и на механодолгоногов, которых продаёт {npc:7955} (20 золотых, стремительные — 200). Для Forever точных данных нет: по сведениям сайтов с гайдами, скидка растёт с 5% при дружелюбии до 20% при превознесении. От уважения до почтения нужно 12 000 репутации: 240 сдач, всего 4 800 шт. ({item:14047}).",

	-- Step 29: Additional Runecloth to Exalted
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Exalted"] = "{quest:7812} до уровня «Превознесение»",
	-- {item:14047} Runecloth · {npc:7955} Milli Featherwhistle · {area:189} Steelgrill's Depot · {zone:1426} Dun Morogh
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. At Exalted, {npc:7955} at {area:189} in {zone:1426} sells her mechanostriders to other races in Classic; the Mechanostrider and Swift Mechanostrider guides cover them."] = "От почтения до превознесения нужно 21 000 репутации: 420 сдач, всего 8 400 шт. ({item:14047}). В Classic при превознесении {npc:7955} продаёт механодолгоногов и другим расам. Место: {area:189}, зона «{zone:1426}». Подробнее — в гайдах «Механодолгоног» и «Стремительный механодолгоног».",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Добыча здесь: адепты Тьмы ({npc:8546}) и темные маги (уровень 58-60); каждое убийство Плети здесь также дает репутацию ({object:92525}, см. тот гайд). Подойдет и аукцион.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Добыча здесь: огры из клана Песчаного Молота (уровень 45-48). Подойдет и аукцион.",
	-- ["Keep handing in {quest:7812} until {faction:54} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Сдавайте задание {quest:7812}, пока репутация ({faction:54}) не дойдет до превознесения. {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
	-- ["Keep handing in {quest:7812}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Продолжайте сдавать: {quest:7812}, по 20 шт. ({item:14047}). {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
	-- ["Riverpaw Bandits and Taskmasters (level 16-18) drop it here. The Auction House works too."] = "Добыча здесь: бандиты ({npc:452}) и надсмотрщики из стаи Речной Лапы (уровень 16-18). Подойдет и аукцион.",
	-- ["Syndicate Mercenaries at Stromgarde (level 31-32) drop it here. The Auction House works too."] = "Добыча здесь: наемники Синдиката у Стромгарда (уровень 31-32). Подойдет и аукцион.",
	-- ["{npc:14724} takes cloth for {faction:54} in {object:171524}, {zone:1455}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7812} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14724} принимает ткань для фракции {faction:54} (место: {object:171524}, {zone:1455}). Первые пожертвования шерсти, шелкового материала, магической ткани и предмета {item:14047} (по 60 шт.) делаются один раз и дают больше всего репутации за ткань; после них {quest:7812} повторяется до превознесения. Превознесение у города другой расы позволяет покупать транспорт этой расы. Бонус наследия Forever «Дипломат» ускоряет рост репутации.",
	-- ["{npc:14724}: {item:14047} delivered"] = "{npc:14724}: {item:14047} сдано",
	-- ["{quest:7812} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7812}: 20 шт. ({item:14047}) за сдачу, повторяется сколько угодно. Приносите {item:14047} партиями по 20 и сдавайте все сразу, одну сдачу за другой. {item:14047}: Адепты Тьмы и темные маги (уровень 58-60) – зона {zone:1423}, или аукцион.",
}
