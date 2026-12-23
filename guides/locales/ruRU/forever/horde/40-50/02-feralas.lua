-- Russian (ruRU): the guide forever/horde/40-50/02-feralas (forever/horde/40-50/02-feralas.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1434} Stranglethorn Vale · {area:75} Stonard · {zone:1446} Tanaris · {zone:1444} Feralas
	["{zone:1434} and {area:75} first, then {zone:1446} and {zone:1444}."] = "Сначала {zone:1434} и {area:75}, затем {zone:1446} и {zone:1444}.",

	-- Step 1: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "Летите: {area:35}",
	-- {zone:2548} Riverglades · {area:340} Kargath · {area:35} Booty Bay · {npc:3945} Caravaneer Ruzzgot · {object:3202} Grom'gol
	["Coming from the {zone:2548}: {area:340}'s flight master stands at the foot of the fortress. Fly to {area:35} first to clear carried hand-ins and start {npc:3945}'s chain before heading north to {object:3202}."] = "Если вы прибыли из зоны {zone:2548}, распорядитель полетов стоит у подножия крепости {area:340}. Сначала летите в город {area:35}: сдайте задания, для которых везёте предметы, и начните цепочку, которую даёт {npc:3945}. Затем отправляйтесь на север, в лагерь {object:3202}.",
	-- {area:340} Kargath
	["{area:340} flight master"] = "Распорядитель полетов: {area:340}",

	-- Step 2: Fly to Booty Bay
	-- {area:75} Stonard
	["{area:75} flight master"] = "Распорядитель полетов: {area:75}",

	-- Step 3: Kebok
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, наверху",

	-- Step 4: Krazek: Dream Dust in the Swamp
	-- {item:11176} Dream Dust · {zone:1435} Swamp of Sorrows · {npc:773} Krazek · {quest:1117} Rumors for Kravel
	["Hand the {item:11176} from the {zone:1435} back to {npc:773} upstairs in the inn for {quest:1117}."] = "Наверху в таверне вас ждёт {npc:773}. Верните предмет {item:11176} из зоны {zone:1435} и возьмите задание {quest:1117}.",
	-- {npc:773} Krazek
	["{npc:773}, upstairs in the inn"] = "{npc:773}, наверху в таверне",
	-- {npc:773} Krazek · {quest:1117} Rumors for Kravel · {area:2240} Mirage Raceway
	["{npc:773}: {quest:1117}, at the {area:2240} later in this guide"] = "{npc:773}: возьмите {quest:1117}. Сдача позже по гайду, на трассе {area:2240}",

	-- Step 5: Krazek: Rumors for Kravel
	-- {npc:773} Krazek · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway
	["{npc:773}, upstairs: catch-up for {npc:4452} at the {area:2240}"] = "{npc:773}, наверху: если пропустили задание, возьмите сейчас. Его ждёт {npc:4452} на трассе {area:2240}",

	-- Step 6: Whiskey Slim
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491} stands inside the inn: his bottles wash up on the {zone:1425} coast later on the route."] = "{npc:2491} стоит в таверне. Позже по маршруту вы найдёте его бутылки на побережье зоны {zone:1425}: их выбросило на берег.",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "{npc:2491}, в таверне",

	-- Step 7: "Sea Wolf" MacKinley
	["\"Sea Wolf\" MacKinley"] = "«Морской волк» Маккинли",
	-- {quest:2872} Stoley's Debt · {npc:7881} Stoley · {zone:1446} Tanaris
	["MacKinley, on the top floor: {quest:2872}, for {npc:7881} in {zone:1446} on this guide"] = "Маккинли, верхний этаж: возьмите {quest:2872}. Позже по гайду задание примет {npc:7881} в зоне {zone:1446}",

	-- Step 8: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Групповое задание: {quest:348} заканчивается у NPC {npc:1449} в Мглистой долине. Отдайте ему десять клыков горилл, и он призовет три волны горилл (41-42), одну за другой, затем {npc:1514} (44). В записях игроков 12 из 27 начавших погибли там. Берите, если с вами друг или двое.",
	-- {npc:2486} Fin Fizracket · {quest:348} Stranglethorn Fever
	["{npc:2486}, beside the inn: {quest:348}"] = "{npc:2486}, рядом с таверной: {quest:348}",

	-- Step 9: Caravaneer Ruzzgot
	-- {npc:3945} Caravaneer Ruzzgot · {quest:95295} I Know a Guy · {zone:2548} Riverglades
	["{npc:3945}: {quest:95295}, from Friz in {zone:2548}"] = "{npc:3945}: {quest:95295}, задание от Фриза из зоны {zone:2548}",

	-- Step 10: Caravaneer Ruzzgot: Get the Goods
	-- {quest:95322} Get the Goods · {area:35} Booty Bay
	["{quest:95322}: Bloodsail Trunk just outside {area:35}"] = "{quest:95322}: сундук Кровавого Паруса сразу за городом {area:35}",

	-- Step 11: Bloodsail Trunk
	["Bloodsail Trunk"] = "Сундук Кровавого Паруса",
	-- {area:35} Booty Bay · {npc:3945} Caravaneer Ruzzgot
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk and return to {npc:3945}."] = "Сразу за туннелем, ведущим из города {area:35}, на тропе вдоль скалы осмотрите сундук пиратов Кровавого Паруса. Затем вернитесь туда, где стоит {npc:3945}.",

	-- Step 12: Caravaneer Ruzzgot: We've Been Robbed!
	-- {quest:95325} We've Been Robbed! · {object:630887} Venture Co. Ledger (no name in this language: may be words) · {area:37} Lake Nazferiti · {object:3202} Grom'gol
	["{quest:95325}: {object:630887} near {area:37}, north-east of {object:3202}"] = "{quest:95325}: найдите объект {object:630887} у водоёма {area:37}, к северо-востоку от лагеря {object:3202}",

	-- Step 13: Caravaneer Ruzzgot: We've Been Robbed!
	-- {npc:3945} Caravaneer Ruzzgot
	["{npc:3945}: catch-up if 95322 was handed in earlier"] = "{npc:3945}: возьмите пропущенное задание, если уже сдали 95322",

	-- Step 14: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "Летите сюда: {object:3202}",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Распорядитель полетов: {area:35}",

	-- Step 15: Zul'Kunda
	["Zul'Kunda"] = "Зул'Кунда",
	-- {object:3202} Grom'gol · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {npc:2635} Elder Saltwater Crocolisk · {npc:2495} Drizzlik
	["Ride north from {object:3202} to Zul'Kunda: the Bloodscalp chiefs {npc:1061} and {npc:1062} (41) stand together in the ruins. Clear their guards first, then pull them.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "Из лагеря {object:3202} езжайте на север в Зул'Кунду. В руинах рядом стоят вожди племени Кровавого Скальпа {npc:1061} и {npc:1062} (41). Сначала убейте охрану, затем выманите вождей.\nНа побережье между Зул'Кундой и лагерем {object:3202} вместо обычного кроколиска может появиться {npc:2635} (элита, уровень 38). Если встретите его, убейте и заберите шкуру: её ждёт {npc:2495}.",

	-- Step 16: Lake Nazferiti: The Big Payback
	-- {area:37} Lake Nazferiti · {object:630887} Venture Co. Ledger (no name in this language: may be words) · {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["Ride east to the Venture Co. camp by {area:37}: check the {object:630887} and kill Venture Co. Agents (39) until {item:268810} drops."] = "Езжайте на восток в лагерь Торговой компании у водоёма {area:37}. Осмотрите объект {object:630887} и убивайте агентов Торговой компании (39), пока не получите предмет {item:268810}.",
	-- {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{item:268810}, from Venture Co. Agents"] = "{item:268810} — добыча с агентов Торговой компании",

	-- Step 17: Grom'gol Base Camp: Bloodscalp Clan Heads
	-- {object:3202} Grom'gol · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {object:2076} Bubbling Cauldron · {npc:2497} Nimboya
	["Back to {object:3202}: hand {npc:1061} and {npc:1062}'s heads to the {object:2076} beside {npc:2497}. Leave Speaking with {npc:1061} (Ana'thek, 45) for your later Stranglethorn return."] = "Возвращайтесь в лагерь {object:3202}. Сдайте головы обоих вождей ({npc:1061} и {npc:1062}): для этого нужен {object:2076}, рядом с ним стоит {npc:2497}. Задание на разговор ({npc:1061}; Ана'тек, 45) отложите до следующего возвращения в Тернистую долину.",
	-- {object:2076} Bubbling Cauldron · {npc:2497} Nimboya
	["the {object:2076}, beside {npc:2497}"] = "{object:2076}, рядом: {npc:2497}",

	-- Step 18: Nimboya: Grim Message
	-- {npc:2497} Nimboya · {quest:2932} Grim Message · {zone:1425} Hinterlands
	["Take {npc:2497}'s {quest:2932} now for the {zone:1425} later on the route."] = "{npc:2497} даёт задание {quest:2932}. Возьмите его сейчас: позже маршрут приведёт вас в зону {zone:1425}.",
	-- {npc:2497} Nimboya · {quest:2932} Grim Message · {zone:1425} Hinterlands
	["{npc:2497}: {quest:2932}, for the {zone:1425}, around level 48"] = "{npc:2497}: {quest:2932} для зоны {zone:1425}, примерно на 48-м уровне",

	-- Step 19: Grom'gol Base Camp: Speaking with Nezzliok
	-- {object:2076} Bubbling Cauldron · {quest:585} Speaking with Nezzliok
	["the {object:2076}: {quest:585}"] = "{object:2076}: {quest:585}",

	-- Step 20: Zul'Mamwe and Balia'mah trophy skulls
	["Zul'Mamwe and Balia'mah trophy skulls"] = "Трофейные черепа Зул'Мамве и Балиа'ма",
	-- {object:3202} Grom'gol
	["Ride east to the Skullsplitter ruins for the trophy skulls in the small ruins north of Zul'Mamwe, then west through Balia'mah on the way back to {object:3202}."] = "Езжайте на восток к руинам племени Дробителей Черепов. Заберите трофейные черепа в небольших развалинах к северу от Зул'Мамве, затем возвращайтесь на запад через Балиа'ма в лагерь {object:3202}.",

	-- Step 21: Zul'Mamwe: Skullsplitter Tusks and Split Bone Necklace
	-- {quest:209} Skullsplitter Tusks · {quest:598} Split Bone Necklace
	["Zul'Mamwe: {quest:209} and {quest:598}"] = "Зул'Мамве: {quest:209} и {quest:598}",
	-- {quest:209} Skullsplitter Tusks · {quest:598} Split Bone Necklace
	["If you passed Zul'Mamwe under level 39 on the earlier Stranglethorn visit, finish {quest:209} and {quest:598} among the Skullsplitters here."] = "Если в прошлый раз в Тернистой долине вы миновали Зул'Мамве до 39-го уровня, завершите здесь задания {quest:209} и {quest:598}, сражаясь с троллями племени Дробителей Черепов.",

	-- Step 22: Grom'gol Base Camp
	-- {object:3202} Grom'gol
	["Back west to {object:3202}."] = "Возвращайтесь на запад: {object:3202}.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",

	-- Step 24: Pirate ghosts and Zanzil's camps
	["Pirate ghosts and Zanzil's camps"] = "Призраки пиратов и лагеря Занзила",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2537} Chucky "Ten Thumbs" · {npc:2534} Zanzil the Outcast
	-- plural, as words: Zanzil Witch Doctors = {npc:1490} Zanzil Witch Doctor
	-- was: ["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and {npc:2536} stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Далее на юго-запад, в джунгли к северо-востоку от Туманной долины: там бродят три пирата-призрака рядом с лагерями Занзила. {npc:2535} и {npc:2536} стоят вместе, {npc:2537} – дальше к востоку. Смесь может быть у любого последователя Занзила.\nОсторожно: знахари Занзила (44) колдуют, а лагеря плотные: выманивайте с краю по одному. {npc:2534} (46) стоит в южном лагере около 39.6,58.6, в паре шагов от призрака {npc:2537}: выманите {npc:2537} на север или восток, прежде чем сражаться с Занзилом."
	["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and Jon-Jon stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Двигайтесь дальше на юго-запад, в джунгли к северо-востоку от Мглистой долины. У лагерей Занзила бродят три призрачных пирата: {npc:2535} и Джон-Джон стоят вместе, а {npc:2537} — дальше к востоку. Смесь может выпасть с любого последователя Занзила.\nОсторожно: знахари Занзила (44) применяют заклинания, а враги в лагерях стоят плотно. Выманивайте их по одному с края. В южном лагере, примерно на 39.6,58.6, стоит сам {npc:2534} (46), а всего в нескольких шагах — призрак {npc:2537}. Ваша цель — {npc:2537}: перед боем выманите его на север или восток.",

	-- Step 25: Witch Doctor Unbagwa
	-- {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["West into Mistvale: {npc:1449} sits among the gorillas. Any gorilla can drop a fang: hand him ten and stay by him, he calls three waves of gorillas, then {npc:1514}.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "На запад в Туманную долину: {npc:1449} сидит среди горилл. Клык может упасть с любой гориллы: отдайте ему десять и оставайтесь рядом – он призовет три волны горилл, затем NPC {npc:1514}.\nОсторожно: три волны горилл идут одна за другой почти без передышки, затем {npc:1514}. Начинайте с полным здоровьем и маной и держитесь рядом с Унбагвой. Некоторым классам в одиночку тяжело: с другом будет легко.",

	-- Step 26: The Cape of Stranglethorn: kill these as you meet them
	-- {area:1577} The Cape of Stranglethorn
	["{area:1577}: kill these as you meet them"] = "{area:1577}: убивайте их по пути",
	-- {object:759} Holy Spring · {area:43} Wild Shore · {area:35} Booty Bay
	["West to the coast: the naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them.\nFollow the coast south. If you still need the {area:43} pirates, take the road past the {area:35} tunnel to the beach before going into town."] = "Идите на запад к побережью. Наги-исследователи бродят по мелководью вдоль берега и носят с собой связки тростника. Чуть восточнее, в холмах, бьёт {object:759}.\nИдите вдоль берега на юг. Если вам ещё нужны пираты из зоны «{area:43}», перед входом в город пройдите по дороге мимо туннеля в сторону «{area:35}» и спуститесь на пляж.",

	-- Step 27: The Wild Shore
	-- {area:43} Wild Shore
	["The {area:43}"] = "{area:43}",
	-- {area:35} Booty Bay
	["From the north, take the outer shore east of the {area:35} tunnel. Work south-west through the swashbucklers (41-43) into the camp; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Stay ashore."] = "С севера выйдите на внешний берег к востоку от туннеля в сторону «{area:35}». Пробивайтесь на юго-запад через сорвиголов (41–43) в лагерь. Карты и приказы ищите в их палатках и в вёсельной лодке возле большого лагеря. Оставайтесь на берегу.",

	-- Step 28: Bloodsail tents and rowboat
	["Bloodsail tents and rowboat"] = "Палатки и лодка пиратов Кровавого Паруса",
	["Search the tents and the rowboat for both papers; if one place is empty, try the next. Neither paper is on a ship."] = "Обыщите палатки и вёсельную лодку: вам нужны оба документа. Если в одном месте пусто, проверьте следующее. На кораблях нет ни одного из документов.",

	-- Step 31: Booty Bay
	-- {area:35} Booty Bay · {npc:2494} Privateer Bloads · {npc:2498} Crank Fizzlebub · {npc:737} Kebok · {npc:773} Krazek
	["In {area:35}: {npc:2494} on the docks, {npc:2498} inside the inn, MacKinley, {npc:737} and {npc:773} upstairs."] = "В месте {area:35}: {npc:2494} на причале, {npc:2498} в таверне, Мак-Кинли, {npc:737} и {npc:773} наверху.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, внутри",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "«Морской волк» Маккинли, верхний этаж",
	-- {npc:773} Krazek · {quest:2864} Tran'rek · {area:976} Gadgetzan
	["{npc:773}, upstairs: for {quest:2864} in {area:976}, later in this guide"] = "{npc:773}, наверху: для задания «{quest:2864}» ({area:976}), позже в этом гайде",

	-- Step 33: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "{npc:2486} — у таверны",

	-- Step 34: Drizzlik
	-- {npc:2495} Drizzlik · {item:4105} Elder Crocolisk Skin
	["{npc:2495}, inside: {item:4105}"] = "Внутри вас ждёт {npc:2495}. Предмет для сдачи: {item:4105}",

	-- Step 37: Caravaneer Ruzzgot: The Big Payback
	-- {item:268810} Ruzzgot's Shipment · {npc:3945} Caravaneer Ruzzgot · {area:16727} Powderfuse Port · {area:75} Stonard
	["Hand {item:268810} back to {npc:3945} and take his return errand for Friz in {area:16727} (40-50/05) before flying to {area:75}."] = "Верните груз «{item:268810}». Его ждёт {npc:3945}: возьмите у него ответное поручение для Фриза в зоне «{area:16727}» (40-50/05), а затем летите по маршруту «{area:75}».",
	-- {quest:95327} All's Well That Ends Well · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:95327}, for {npc:255897} in {area:16727}"] = "{quest:95327}. Задание принимает {npc:255897}, место: {area:16727}",

	-- Step 38: Caravaneer Ruzzgot: All's Well That Ends Well
	-- {npc:3945} Caravaneer Ruzzgot
	["{npc:3945}: catch-up if 95326 was handed in earlier"] = "{npc:3945}: если вы уже сдали 95326, возьмите продолжение",

	-- Step 39: Unfinished Wild Shore errands
	-- {area:43} Wild Shore
	["Unfinished {area:43} errands"] = "{area:43}: незаконченные поручения",
	["At 42 with pirate work still owed, the shore tents are the place, not the ships."] = "Если на 42-м уровне у вас ещё остались дела с пиратами, идите к палаткам на берегу, а не на корабли.",

	-- Step 43: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "Летите сюда: {area:75}",
	-- {area:75} Stonard · {area:1978} Misty Reed Post
	["Stranglethorn's errands are done: fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "Поручения в Тернистой долине выполнены. Следующая остановка — {area:75}. Летите туда: побережье болота и {area:1978} теперь подходят вам по уровню.",

	-- Step 44: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "В место {area:75}",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: ride north-east from {object:3202} through {zone:1431} and {zone:1430} into the swamp, then east along the road to {area:75}, and learn its flight path."] = "Если маршрут полёта «{area:75}» ещё не открыт, отправляйтесь из лагеря «{object:3202}» на северо-восток. Путь до болота проходит через две зоны: {zone:1431} и {zone:1430}. Затем езжайте на восток по дороге. Ваша цель — {area:75}: откройте там маршрут полёта.",

	-- Step 45: Stonard
	-- {quest:698} Lack of Surplus · {quest:1424} Pool of Tears · {quest:1430} Fresh Meat · {npc:5593} Katar · {npc:5591} Dar · {area:75} Stonard · {npc:1443} Fel'zerul
	["The Stranglethorn & Swamp guide already finished {quest:698}' first part and the {quest:1424} with you; its {quest:1430} and {npc:5593}'s murlocs are in your log. Starting here: {npc:5591} stands inside {area:75}'s great hall and {npc:1443} on its top floor."] = "По гайду по Тернистой долине и Болоту Печали вы уже выполнили первую часть задания «{quest:698}» и задание «{quest:1424}». В журнале у вас остались «{quest:1430}» и задание на мурлоков, которое дал {npc:5593}. Если начинаете здесь: {npc:5591} стоит в большом зале поселения «{area:75}», а {npc:1443} — на верхнем этаже.",
	-- {npc:5591} Dar
	["{npc:5591}, inside"] = "{npc:5591}, внутри",
	-- {npc:1443} Fel'zerul
	["{npc:1443}, on the top floor"] = "{npc:1443} — на верхнем этаже",

	-- Step 46: A Soggy Scroll
	["Ride west along the road; the scroll lies at the water's edge in the swamp's far west."] = "Езжайте на запад по дороге; свиток лежит у кромки воды на дальнем западе болота.",
	-- {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["for the {object:2555} in {zone:1445}, on the Dustwallow guide"] = "Для объекта «{object:2555}» в зоне «{zone:1445}», по гайду по Пылевым топям",

	-- Step 47: A Soggy Scroll
	["The scroll lies at the water's edge in the swamp's far west."] = "Свиток лежит у кромки воды на дальнем западе болота.",

	-- Step 48: Sawtooth crocolisks
	["Sawtooth crocolisks"] = "Острозубые кроколиски",
	-- {area:75} Stonard
	["The crocolisks wallow in the pools around Galen's old camp, just north of {area:75}, on the way back east; about one in four drops a flank."] = "На обратном пути на восток ищите кроколисков в водоёмах вокруг старого лагеря Галена, чуть севернее поселения «{area:75}». Кусок мяса с бока выпадает примерно с каждого четвёртого.",

	-- Step 49: Pool of Tears
	-- {area:75} Stonard · {quest:1424} Pool of Tears
	["Back east past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}."] = "Назад на восток мимо места {area:75}: артефакты Атал'ай лежат в воде и на берегах (задание: {quest:1424}).",

	-- Step 50: Misty Reed Post
	-- {npc:5592} Tok'Kar · {npc:5593} Katar
	["Follow the road south-east to the small Horde post on the shore: {npc:5592} and {npc:5593}."] = "Идите по дороге на юго-восток к небольшому посту Орды на берегу. Там вас ждут {npc:5592} и {npc:5593}.",

	-- Step 51: The Forbidding Sea: kill these as you meet them
	-- {area:2403} The Forbidding Sea
	["{area:2403}: kill these as you meet them"] = "{area:2403}: убивайте их по пути",
	-- {npc:272377} Methuselah Crab
	-- plural, as words: Monstrous Crawlers = {npc:1088} Monstrous Crawler
	["The snappers line the strand south of the post.\nThe Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too.\nCareful: a {npc:272377} (level 60) walks the south-east strand: give it a wide berth."] = "Щелкуны водятся вдоль берега к югу от заставы.\nЧудовищные крабы изредка встречаются на пляжах восточного побережья, далеко друг от друга. Убивайте всех, кого увидите, в том числе по пути от озера к берегу.\nОсторожно: по юго-восточному берегу бродит {npc:272377} (60-й уровень). Обходите его стороной.",
	["Underwater"] = "Под водой",

	-- Step 53: Murlocs of the Misty Reed
	["Murlocs of the Misty Reed"] = "Мурлоки Тростникового берега",
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Murlocs = {npc:747} Marsh Murloc · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["The Marsh Murlocs and Inkspewers camp along the eastern {area:300} south-east of the post; the Marsh Flesheaters gather around the huts on the western shore (work the eastern edge of the huts to stay clear of {npc:950}, level 50, further west)."] = "К юго-востоку от заставы, в восточной части зоны «{area:300}», стоят лагеря болотных мурлоков и болотных чернильщиков. Болотные пожиратели плоти собираются у хижин на западном берегу. Держитесь восточного края хижин: дальше к западу находится {npc:950} (50-й уровень), встречи с ним лучше избегать.",

	-- Step 55: Continued Threat
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Inkspewers = {npc:750} Marsh Inkspewer · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["Take the Marsh Inkspewers and Oracles on the eastern {area:300} and the Marsh Flesheaters on the eastern edge of the western huts (stay clear of patrolling {npc:950}, level 50, further west)."] = "Убивайте болотных чернильщиков и оракулов в восточной части зоны «{area:300}», а болотных пожирателей плоти — у восточного края западных хижин. Не заходите дальше на запад: там патрулирует {npc:950} (50-й уровень).",

	-- Step 57: Stonard
	-- {npc:5598} Atal'ai Exile · {zone:1425} Hinterlands
	["for the {npc:5598} in the {zone:1425}, around level 49"] = "Примерно на 49-м уровне вас ждёт {npc:5598}. Зона: {zone:1425}",

	-- Step 58: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Летите сюда: {area:1497}",
	-- {object:3202} Grom'gol · {area:75} Stonard · {area:1497} Undercity
	["Without {object:3202}'s flight path, fly north from {area:75} to the {area:1497}."] = "Если маршрут полёта «{object:3202}» не открыт, летите на север. Пункт отправления — {area:75}, пункт назначения — {area:1497}.",

	-- Step 59: Fly to Grom'gol
	-- {area:75} Stonard · {area:117} Grom'gol Base Camp · {quest:573} Mok'thardin's Enchantment · {zone:1458} Undercity
	["From {area:75}'s flight master, fly west to {area:117} to hand in {quest:573} and take the {zone:1458} zeppelin (about six minutes faster than the four-hop flight north)."] = "В поселении «{area:75}» найдите распорядителя полётов и летите на запад. Пункт назначения — {area:117}. Сдайте там задание «{quest:573}» и сядьте на дирижабль до города «{zone:1458}». Это примерно на шесть минут быстрее, чем лететь на север в четыре этапа.",

	-- Step 60: Far Seer Mok'thardin
	-- {quest:573} Mok'thardin's Enchantment · {object:3202} Grom'gol · {zone:1458} Undercity
	["Hand {quest:573} in right inside {object:3202} before walking up to the {zone:1458} zeppelin tower."] = "Сдайте задание «{quest:573}» сразу за входом в лагерь «{object:3202}», затем поднимитесь на башню, откуда отправляется дирижабль до города «{zone:1458}».",

	-- Step 61: Zeppelin to the Undercity
	-- {zone:1458} Undercity
	["Zeppelin to the {zone:1458}"] = "Дирижабль: {zone:1458}",
	-- {object:3202} Grom'gol · {npc:12137} Squibby Overspeck · {zone:1458} Undercity
	["Take the zeppelin from {object:3202}'s tower ({npc:12137}'s side) north to the {zone:1458}."] = "Поднимитесь на башню в лагере «{object:3202}». На стороне, где стоит {npc:12137}, сядьте на дирижабль, идущий на север. Пункт назначения — {zone:1458}.",

	-- Step 62: Genavie Callow
	-- {npc:4486} Genavie Callow · {zone:1417} Arathi Highlands
	["{npc:4486} stands right beside the bat handler: hand in the Dabyrie heads from {zone:1417}."] = "{npc:4486} стоит прямо у укротителя нетопырей. Сдайте ей головы Дабири, добытые в зоне «{zone:1417}».",

	-- Step 63: Mirelle Tremayne
	-- {object:36070} War Quarter · {area:16723} Sunnyglade · {npc:5819} Mirelle Tremayne
	["In the {object:36070}: turn in the blacksmithing book from {area:16723} to {npc:5819}."] = "Отправляйтесь в район «{object:36070}» и сдайте книгу по кузнечному делу из зоны «{area:16723}». Её ждёт {npc:5819}.",

	-- Step 64: Apothecary Zinge
	-- {npc:2934} Keeper Bel'dugur
	["{npc:2934}, on the way back to Zinge"] = "{npc:2934}, по пути назад к Зинге",
	-- {item:8523} Field Testing Kit · {area:976} Gadgetzan
	["the {item:8523} from these errands: keep it, Tanaris Field Sampling hands it back in {area:976}"] = "После этих поручений у вас останется {item:8523}. Сохраните его: набор нужно вернуть по заданию на сбор образцов в Танарисе. Место сдачи — {area:976}",

	-- Step 65: Undercity
	-- {npc:7825} Oran Snakewrithe · {object:36126} Royal Quarter
	["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",

	-- Step 66: Riding at 40
	["Riding at 40"] = "Верховая езда на 40-м уровне",
	-- {quest:97203} Learning to Ride · {npc:4773} Velma Warnam · {area:159} Brill · {npc:4731} Zachariah Post · {zone:1454} Orgrimmar
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (more colours 20 gold each) beside her. Ride back to the towers for the {zone:1454} zeppelin."] = "Для обучения верховой езде нужен 40-й уровень и 100 золотых. Первый транспорт бесплатный: во время обучения возьмите у учителя задание «{quest:97203}», а затем — задание на транспорт в конюшне рядом. У каждой расы свой учитель. Вас обучит {npc:4773} в поселении «{area:159}», немного севернее башен дирижаблей. Рядом с ней стоит {npc:4731} с конями-скелетами (другие расцветки — по 20 золотых). Возвращайтесь к башням на дирижабль до города «{zone:1454}».",
	-- {quest:97203} Learning to Ride
	["{quest:97203}: take it as you train"] = "{quest:97203}: возьмите задание во время обучения",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, учитель верховой езды",
	-- {npc:4731} Zachariah Post · {npc:4773} Velma Warnam · {area:159} Brill
	["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "Кони-скелеты: {npc:4731}, рядом с NPC {npc:4773} ({area:159}).",

	-- Step 67: Learning to Ride to Zachariah Post
	-- {quest:97203} Learning to Ride · {npc:4731} Zachariah Post
	["{quest:97203} to {npc:4731}"] = "{quest:97203}: задание принимает {npc:4731}",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride
	["{npc:4731} takes {quest:97203} once you have trained, then gives you your first skeletal horse for free through the next quest."] = "После обучения {npc:4731} примет задание «{quest:97203}» и даст следующее. В награду вы бесплатно получите первого коня-скелета.",

	-- Step 68: Your free skeletal horse
	["Your free skeletal horse"] = "Ваш бесплатный конь-скелет",
	-- {npc:4731} Zachariah Post · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731}'s {quest:96997}: talk to each skeletal horse on show, then go back to {npc:4731} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:4731} даёт задание «{quest:96997}»: поговорите с каждым из выставленных коней-скелетов, затем вернитесь туда, где стоит {npc:4731}, и выберите понравившегося коня в награду. Первый скакун бесплатный, по одному на персонажа.",
	["pick your skeletal horse"] = "Выберите коня-скелета",

	-- Step 69: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "Дирижабль: {zone:1454}",

	-- Step 70: Orgrimmar
	-- {zone:1454} Orgrimmar
	["The middle of {zone:1454}"] = "{zone:1454}: центр города",

	-- Step 72: Riding at 40
	-- {quest:97194} Learning to Ride · {npc:4752} Kildar · {object:172958} Valley of Honor · {npc:3362} Ogunaro Wolfrunner · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97194}, as you train, then the mount quest at the stables beside the trainer. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a free Galestrider through his quests: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Обучение верховой езде доступно с 40-го уровня и стоит 100 золотых. Первый транспорт бесплатный: при обучении примите у учителя задание {quest:97194}, а затем в стойлах рядом с ним — задание на транспорт. Орков обучает {npc:4752}. Место обучения — {object:172958}, рядом с псарней, которой заведует {npc:3362}. Неборожденных обучает {npc:265756}; за его задания можно бесплатно получить буренога. Место обучения — {area:17684} в поселении {area:16638} на острове Зефрис. Воздушный корабль на остров отходит примерно каждые пять минут от утесов: к югу от них — {zone:1456}, к северу — {area:17045}. Другой транспорт вашей расы стоит по 20 золотых. Гайд по каждому варианту есть в разделе «Коллекции → Транспорт · Уровень 40».",
	-- {quest:97194} Learning to Ride
	["{quest:97194}: take it as you train"] = "{quest:97194}: возьмите при обучении",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, учитель верховой езды",
	-- {npc:3362} Ogunaro Wolfrunner · {npc:4752} Kildar
	["Wolves: {npc:3362}, beside {npc:4752}."] = "Волки: {npc:3362}, рядом: {npc:4752}.",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Riding and Galestriders: {npc:265756}, at the {area:17684} in {area:16638} on Zephras Isle."] = "Верховая езда и буреступы: {npc:265756}, ориентир: {area:17684} ({area:16638}), остров Зефрис.",

	-- Step 73: Learning to Ride to Ogunaro Wolfrunner
	-- {quest:97194} Learning to Ride · {npc:3362} Ogunaro Wolfrunner
	["{quest:97194} to {npc:3362}"] = "{quest:97194} принимает {npc:3362}",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride
	["{npc:3362} takes {quest:97194} once you have trained, then gives you your first wolf for free through the next quest."] = "После обучения {npc:3362} примет задание {quest:97194}, а за следующее бесплатно даст вам первого волка.",

	-- Step 74: Your free wolf
	["Your free wolf"] = "Ваш бесплатный волк",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:96994} Your First Riding Wolf
	["{npc:3362}'s {quest:96994}: talk to each wolf on show, then go back to {npc:3362} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3362} даёт задание {quest:96994}. Поговорите с каждым из выставленных волков, затем вернитесь к псарне: {npc:3362} предложит выбрать в награду того, кто вам понравился. Первый транспорт бесплатный, по одному на персонажа.",
	["pick your wolf"] = "Выберите волка",

	-- Step 76: Riding at 40
	-- {quest:97200} Learning to Ride · {npc:7953} Xar'Ti · {area:367} Sen'jin Village · {zone:1454} Orgrimmar · {zone:1411} Durotar · {npc:7952} Zjolnir
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97200}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:7953} in {area:367}, a short ride south of {zone:1454} down the {zone:1411} road, with {npc:7952}'s raptors (more colours 20 gold each) beside him. Ride back to {zone:1454}'s flight master afterwards."] = "Обучение верховой езде доступно с 40-го уровня и стоит 100 золотых. Первый транспорт бесплатный: при обучении примите у учителя задание {quest:97200}, а затем в стойлах рядом с ним — задание на транспорт. У каждой расы свой учитель. Ваш — {npc:7953}, место обучения — {area:367}. От города {zone:1454} недалеко: езжайте на юг по дороге через зону {zone:1411}. Рядом с учителем стоит {npc:7952} с ящерами; другие расцветки стоят по 20 золотых. После обучения возвращайтесь верхом в город {zone:1454} к распорядителю полетов.",
	-- {quest:97200} Learning to Ride
	["{quest:97200}: take it as you train"] = "{quest:97200}: возьмите при обучении",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, учитель верховой езды",
	-- {npc:7952} Zjolnir · {npc:7953} Xar'Ti · {area:367} Sen'jin Village
	-- was: ["Raptors: Zjolnir, beside {npc:7953} in {area:367}."] = "Ящеры: Зьольнир, рядом с персонажем {npc:7953} ({area:367})."
	["Raptors: {npc:7952}, beside {npc:7953} in {area:367}."] = "Ящеров продает {npc:7952}; рядом стоит {npc:7953}. Место: {area:367}.",

	-- Step 77: Learning to Ride to Zjolnir
	-- {quest:97200} Learning to Ride · {npc:7952} Zjolnir
	["{quest:97200} to {npc:7952}"] = "{quest:97200} принимает {npc:7952}",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride
	["{npc:7952} takes {quest:97200} once you have trained, then gives you your first raptor for free through the next quest."] = "После обучения {npc:7952} примет задание {quest:97200}, а за следующее бесплатно даст вам первого ящера.",

	-- Step 78: Your free raptor
	["Your free raptor"] = "Ваш бесплатный ящер",
	-- {npc:7952} Zjolnir · {quest:96989} Your First Riding Raptor
	["{npc:7952}'s {quest:96989}: talk to each raptor on show, then go back to {npc:7952} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:7952} даёт задание {quest:96989}. Поговорите с каждым из выставленных ящеров, затем вернитесь к стойлам: {npc:7952} предложит выбрать в награду того, кто вам понравился. Первый транспорт бесплатный, по одному на персонажа.",
	["pick your raptor"] = "Выберите ящера",

	-- Step 79: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Летите сюда: {area:1638}",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Распорядитель полетов: {zone:1454}",

	-- Step 81: Thunder Bluff
	-- {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["Your trainer is in {zone:1456}: {npc:3033} (Druids) on {area:1639}, {npc:246344} (Paladins)."] = "Ваш учитель – в городе {zone:1456}: {npc:3033} (друиды), ориентир: {area:1639}; {npc:246344} (паладины).",

	-- Step 83: Riding at 40
	-- {quest:97204} Learning to Ride · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village · {npc:3685} Harb Clawhoof · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97204}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (more colours 20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Обучение верховой езде доступно с 40-го уровня и стоит 100 золотых. Первый транспорт бесплатный: при обучении примите у учителя задание {quest:97204}, а затем в стойлах рядом с ним — задание на транспорт. У каждой расы свой учитель. Ваш — {npc:3690}, место обучения — {area:222}. Рядом стоит {npc:3685} с кодо; другие расцветки стоят по 20 золотых. После обучения возвращайтесь верхом и поднимитесь в город {zone:1456} к распорядителю полетов.",
	-- {quest:97204} Learning to Ride
	["{quest:97204}: take it as you train"] = "{quest:97204}: возьмите при обучении",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, учитель верховой езды",
	-- {npc:3685} Harb Clawhoof · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village
	["Kodos: {npc:3685}, beside {npc:3690} in {area:222}."] = "Кодо: {npc:3685}, рядом с персонажем {npc:3690} ({area:222}).",

	-- Step 84: Learning to Ride to Harb Clawhoof
	-- {quest:97204} Learning to Ride · {npc:3685} Harb Clawhoof
	["{quest:97204} to {npc:3685}"] = "Сдайте «{quest:97204}»: вас ждёт {npc:3685}",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride
	["{npc:3685} takes {quest:97204} once you have trained, then gives you your first kodo for free through the next quest."] = "После обучения {npc:3685} примет задание {quest:97204}, а за следующее бесплатно даст вам первого кодо.",

	-- Step 85: Your free kodo
	["Your free kodo"] = "Ваш бесплатный кодо",
	-- {npc:3685} Harb Clawhoof · {quest:96982} Your First Riding Kodo
	["{npc:3685}'s {quest:96982}: talk to each kodo on show, then go back to {npc:3685} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3685} даёт задание {quest:96982}. Поговорите с каждым из выставленных кодо, затем вернитесь к стойлам: {npc:3685} предложит выбрать в награду того, кто вам понравился. Первый транспорт бесплатный, по одному на персонажа.",
	["pick your kodo"] = "Выберите кодо",

	-- Step 86: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Летите сюда: {area:484}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Распорядитель полетов: {zone:1456}",

	-- Step 87: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Летите сюда: {area:976}",

	-- Step 90: Ratchet for the Felsteed
	-- {area:392} Ratchet
	["{area:392} for the Felsteed"] = "{area:392} – для коня Скверны",
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["Fly from {zone:1454} to {area:392}; {npc:6251} stands on the hill above the docks."] = "Маршрут полета: {zone:1454} → {area:392}. На холме над причалами стоит {npc:6251}.",

	-- Step 91: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Распорядитель полетов: {area:392}",

	-- Step 97: Gadgetzan
	-- {area:976} Gadgetzan · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["Flown in: {area:976}'s quests first, by the flight master, then the {area:2240} is a short ride north over the {zone:1446} border."] = "Прилетели: сначала задания ({area:976}) у распорядителя полетов, затем {area:2240} – недалеко на север через границу зоны {zone:1446}.",

	-- Step 98: Chief Engineer Bilgewhizzle
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	["{npc:7407}: {npc:5204}'s {item:8523}, if you carry it"] = "{npc:7407}: сдайте {item:8523}, если набор с собой. Его выдает {npc:5204}.",
	-- {npc:7407} Chief Engineer Bilgewhizzle
	["{npc:7407}: the water pouches come from the same Wastewander camps"] = "{npc:7407}: бурдюки с водой добываются в тех же лагерях Скитальцев Пустыни",

	-- Step 99: Gadgetzan
	-- {area:978} Zul'Farrak · {quest:2864} Tran'rek · {npc:7804} Trenton Lighthammer · {quest:3042} Troll Temper
	["For your {area:978} run, in the next guide: {quest:2864} wants scarab shells, and {npc:7804}, a short walk from the flight master, {quest:3042} from the Sandfury trolls."] = "Для подземелья {area:978}, в следующем гайде: {quest:2864} просит панцири скарабеев, а {npc:7804}, недалеко от распорядителя полетов, – {quest:3042} с троллей из племени Песчаной Бури.",

	-- Step 100: Mirage Raceway
	-- {area:976} Gadgetzan · {zone:1446} Tanaris · {area:484} Freewind Post · {area:2240} Mirage Raceway · {area:439} Shimmering Flats · {npc:4454} Fizzle Brassbolts · {npc:4630} Pozzik · {npc:4709} Zamek
	["Flown in to {area:976}: the raceway is a short ride north over the {zone:1446} border.\nThe road from {area:484} to {zone:1446} runs past the {area:2240} on the {area:439}: {npc:4454} is in the gnomes' camp beside the track, {npc:4630} and {npc:4709} by the goblins' camp. {npc:4630} first, then {npc:4709}, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to {npc:4630}."] = "Если вы прилетели в город {area:976}, езжайте на север: трасса совсем близко, сразу за границей зоны {zone:1446}.\nДорога по маршруту {area:484} → {zone:1446} проходит мимо трассы {area:2240} в местности {area:439}. В лагере гномов у трассы стоит {npc:4454}, а возле лагеря гоблинов — {npc:4630} и {npc:4709}. Сначала поговорите с первым гоблином ({npc:4630}), затем со вторым ({npc:4709}): он побежит отвлекать Риззла. Заберите чертежи Риззла из лагеря гномов и вернитесь с ними к первому гоблину ({npc:4630}).",
	-- {npc:4454} Fizzle Brassbolts · {quest:1137} News for Fizzle · {zone:1418} Badlands
	["{npc:4454}: {quest:1137}, from Martek in the {zone:1418}"] = "{npc:4454}: {quest:1137} от Мартека из зоны «{zone:1418}»",
	-- {npc:4630} Pozzik · {npc:2496} Baron Revilgaz · {area:35} Booty Bay
	["{npc:4630}: {npc:2496}'s word, from {area:35}"] = "{npc:4630}: передайте вести. Отправитель — {npc:2496}, место отправления — {area:35}",
	-- {npc:4706} Razzeric · {npc:4630} Pozzik
	["{npc:4706}, beside {npc:4630}"] = "{npc:4706}, рядом: {npc:4630}",
	-- {quest:1187} Razzeric's Tweaking · {item:5862} Seaforium Booster · {zone:1445} Dustwallow Marsh
	["{quest:1187}: {item:5862} in {zone:1445} (40-50/03), handed in on 40-50/04"] = "{quest:1187}: цель — {item:5862} в зоне {zone:1445} (40-50/03). Сдайте задание в части 40-50/04",

	-- Step 101: Kravel Koalbeard
	-- {npc:4452} Kravel Koalbeard · {npc:4630} Pozzik · {area:2240} Mirage Raceway
	["{npc:4452} stands beside {npc:4630} at the {area:2240}."] = "У трассы {area:2240} рядом стоят {npc:4452} и {npc:4630}.",
	-- {npc:4452} Kravel Koalbeard · {quest:1117} Rumors for Kravel · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:4452}: {quest:1117}, from {npc:773} in {area:35}"] = "{npc:4452}: сдайте задание {quest:1117}. Его выдает {npc:773} в городе {area:35}",
	-- {npc:4452} Kravel Koalbeard · {quest:1118} Back to Booty Bay · {npc:2498} Crank Fizzlebub · {zone:1425} Hinterlands · {area:35} Booty Bay
	["{npc:4452}: {quest:1118}, for {npc:2498} on the {zone:1425} guide's {area:35} stop"] = "{npc:4452}: примите задание {quest:1118}. Его принимает {npc:2498}; сдайте на остановке «{area:35}» в гайде по зоне {zone:1425}",

	-- Step 102: To Gadgetzan
	-- {area:976} Gadgetzan
	["To {area:976}"] = "В место {area:976}",

	-- Step 103: Gadgetzan
	-- {area:976} Gadgetzan · {zone:1446} Tanaris
	["{area:976} is the walled goblin town just past the {zone:1446} border."] = "{area:976} – обнесенный стеной гоблинский город сразу за границей края {zone:1446}.",
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	["{npc:7407}: {npc:5204}'s {item:8523}"] = "{npc:7407}: сдайте {item:8523}. Набор выдает {npc:5204}",

	-- Step 105: Noonshade Ruins: kill these as you meet them
	-- {area:1937} Noonshade Ruins
	["{area:1937}: kill these as you meet them"] = "{area:1937}: убивайте их по пути",
	-- {area:976} Gadgetzan
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	-- was: ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Бандиты и воры стоят лагерем в дюнах к востоку от места {area:976}. С любого Скитальца Пустыни может упасть бурдюк с водой: Люглункету нужно пять.\nОсторожно: разбойники Скитальцев Пустыни (43-44-й уровень) передвигаются в незаметности, так что могут подойти незамеченными."
	["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five, and Bilgewhizzle five more.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Бандиты и воры разбили лагерь в дюнах к востоку от города {area:976}. Бурдюк с водой может выпасть с любого Скитальца Пустыни: Луглункету нужно пять, Чепухастеру — еще пять.\nОсторожно: разбойники из шайки Скитальцев Пустыни (43–44-й уровень) передвигаются скрытно и могут подойти незамеченными.",

	-- Step 106: Gadgetzan
	-- {zone:1446} Tanaris
	["Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, for the {zone:1446} guide at about 48, on the way back north from Scrimshank's hive."] = "Сохраните источник питания модели 4711-ФТЗ, который выдал Чепухастер. Он начинает задание «Полевые испытания в Танарисе» с таймером на два часа. Используйте его по гайду зоны {zone:1446} примерно на 48-м уровне, когда поедете от улья Холстомера обратно на север.",

	-- Step 107: Steamwheedle Port
	-- {npc:7847} Caliph Scorpidsting · {npc:7883} Andre Firebeard · {zone:1446} Tanaris · {zone:1444} Feralas · {zone:2652} Shen'dralas
	["Ride north-east to the goblin harbour on the coast. {npc:7847}, {npc:7883} and Dunemaul Dues wait for the next {zone:1446} visit so they do not fill your quest log through {zone:1444} and {zone:2652}."] = "Езжайте на северо-восток к гоблинской гавани на побережье. Задания на цели {npc:7847} и {npc:7883}, а также «Долги клана Песчаного Молота» отложите до следующего визита в зону {zone:1446}, чтобы они не занимали место в журнале заданий, пока вы проходите зоны {zone:1444} и {zone:2652}.",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, внутри",
	-- {npc:7881} Stoley
	["{npc:7881}, inside"] = "{npc:7881}, внутри",
	-- {npc:8579} Yeh'kinya · {zone:1444} Feralas
	["{npc:8579}: the screechers live in {zone:1444}, on this guide's west sweep"] = "{npc:8579}: крикуны обитают в зоне {zone:1444} и встретятся на западном участке маршрута этого гайда",
	-- {npc:260405} Wharfmaster Steamfizzle · {zone:2548} Riverglades
	["{npc:260405}, on the pier: Friz's errand from the {zone:2548}, if you carry it"] = "{npc:260405}, на пирсе: поручение Фриза из зоны {zone:2548}, если оно у вас есть",

	-- Step 108: Steamwheedle Port: Tazzik
	-- {npc:260857} Tazzik · {quest:95312} Coming to Collect · {npc:220984} Fizbuz Mithril · {area:976} Gadgetzan
	["{npc:260857}: {quest:95312}, for {npc:220984} in {area:976}"] = "{npc:260857}: примите задание {quest:95312}. Его принимает {npc:220984} в городе {area:976}",

	-- Step 109: Waterspring Field: kill these as you meet them
	-- {area:985} Waterspring Field
	["{area:985}: kill these as you meet them"] = "{area:985}: убивайте их по пути",
	-- {area:976} Gadgetzan · {npc:7847} Caliph Scorpidsting · {zone:1446} Tanaris
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-west to the Wastewander camps south-east of {area:976}: shadow mages, rogues and assassins (43-45). Leave {npc:7847} (46) in the eastern camp for your next {zone:1446} visit at 47+.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp."] = "Езжайте на юго-запад, в лагеря Скитальцев Пустыни к юго-востоку от города {area:976}. Там вас ждут темные маги, разбойники и убийцы (43–45-й уровень). Цель в восточном лагере — {npc:7847} (46-й уровень); оставьте ее до следующего визита в зону {zone:1446} на уровне 47+.\nОсторожно: вне боя разбойники из шайки Скитальцев Пустыни постоянно крадутся. Если начнете бой в лагере, к нему могут присоединиться разбойники, которых вы не заметили.",

	-- Step 111: Fizbuz Mithril
	-- {npc:220984} Fizbuz Mithril · {quest:95321} Tazzik's Dues · {area:977} Steamwheedle Port
	["{npc:220984}: {quest:95321}, back at {area:977}"] = "{npc:220984}: примите задание {quest:95321} и вернитесь в {area:977}",

	-- Step 112: Lost Rigger Cove: kill these as you meet them
	-- {area:1336} Lost Rigger Cove
	["{area:1336}: kill these as you meet them"] = "{area:1336}: убивайте их по пути",
	-- {npc:7883} Andre Firebeard · {zone:1446} Tanaris · {item:9276} Pirate's Footlocker · {item:9250} Ship Schedule · {area:977} Steamwheedle Port
	["Ride south-east to the coast, where the Southsea pirates hold the cove. The stolen cargo lies upstairs on the docks at its far end; leave {npc:7883} (45) for your next {zone:1446} visit at 46.5+. Any pirate can drop a hat, the kidnappers most often.\nThe cove's pirates sometimes drop a {item:9276}: open it, and if it holds a {item:9250}, read it to start a quest for the Security Chief in {area:977}."] = "Езжайте на юго-восток к побережью. Бухту заняли пираты Южных морей. Украденный груз лежит наверху на причалах в дальнем конце бухты. Цель {npc:7883} (45-й уровень) оставьте до следующего визита в зону {zone:1446} на уровне 46,5+. Шляпа может выпасть с любого пирата, но чаще всего — с похитителей.\nИногда с пиратов в бухте выпадает {item:9276}. Откройте его. Если внутри окажется {item:9250}, прочитайте расписание: начнется задание для начальника отдела безопасности. Место сдачи — {area:977}.",
	["Upstairs"] = "Наверху",
	-- {item:9250} Ship Schedule · {item:9276} Pirate's Footlocker
	["{item:9250}, from a {item:9276}"] = "{item:9250}: возможное содержимое сундука «{item:9276}»",

	-- Step 113: Steamwheedle Port
	-- {npc:7881} Stoley · {npc:15165} Haughty Modiste · {area:1336} Lost Rigger Cove · {area:976} Gadgetzan
	["Ride north back to the port: {npc:7881}, the {npc:15165} and the Security Chief take what {area:1336} gave you. Then ride west to {area:976}'s flight master."] = "Возвращайтесь на север в порт. Добычу принимает троица: {npc:7881}, {npc:15165} и начальник отдела безопасности. Место добычи — {area:1336}. Затем езжайте на запад в город {area:976} к распорядителю полетов.",
	-- {area:35} Booty Bay · {zone:1425} Hinterlands
	["for {area:35}, on the {zone:1425} guide's {area:35} stop"] = "Пункт назначения — {area:35}. Сдайте на остановке «{area:35}» в гайде по зоне {zone:1425}",
	-- {npc:7882} Security Chief Bilgewhizzle · {item:9250} Ship Schedule
	["{npc:7882}: the {item:9250}, if the cove gave you one"] = "{npc:7882}: сдайте {item:9250}, если расписание выпало в бухте",

	-- Step 114: Steamwheedle Port: Tazzik's Dues
	-- {npc:260857} Tazzik · {zone:2548} Riverglades
	["{npc:260857}'s follow-up goes back to the {zone:2548}: skip it."] = "{npc:260857} следующим заданием отправит вас обратно в зону «{zone:2548}». Пропустите его.",

	-- Step 115: Fly to Freewind Post
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "Распорядитель полетов: {area:976}",

	-- Step 117: Camp Mojache
	-- {npc:7777} Rok Orhan · {area:1099} Camp Mojache
	["{npc:7777} walks around {area:1099}: look inside the circle on the map"] = "{npc:7777} ходит по месту {area:1099}: ищите внутри круга на карте",
	-- {npc:8115} Witch Doctor Uzer'i · {npc:263190} Tan'jani · {zone:2548} Riverglades
	["{npc:8115}: {npc:263190}'s errand from the {zone:2548}, if you carry it"] = "{npc:8115}: поручение от NPC {npc:263190} из зоны {zone:2548}, если оно у вас есть",
	-- {npc:8115} Witch Doctor Uzer'i · {zone:1454} Orgrimmar
	-- was: ["{npc:8115}: for {zone:1454}, around level 45"] = "{npc:8115}: для города {zone:1454}, примерно на 45-м уровне"
	["{npc:8115}: for {zone:1454}, around level 47"] = "{npc:8115}: пункт назначения — {zone:1454}, примерно на 47-м уровне",
	-- {npc:7854} Jangdor Swiftstrider
	["{npc:7854}, inside"] = "{npc:7854}, внутри",

	-- Step 118: Gordunni Outpost
	-- {npc:222233} Ohk'zi · {item:9466} Orwin's Shovel · {object:144064} Gordunni Dirt Mound
	-- was: ["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him."] = "К северу от гноллов огры занимают заставу на холме; выманивайте огров-магов к себе. Кобальт – в кучах земли вокруг заставы, а свиток лежит на земле внутри.\nОсторожно: на заставе стоит {npc:222233} (43-й уровень, элитный): выманивайте огров к себе, подальше от него."
	["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him.\nUse {item:9466} on each {object:144064} around the outpost: the arrow goes from mound to mound."] = "К северу от гноллов, на вершине холма, стоит застава огров. Выманивайте огров-магов к себе. Кобальт ищите в кучах земли вокруг заставы, а свиток — на земле внутри.\nОсторожно: на заставе стоит {npc:222233} (43-й уровень, элита). Выманивайте огров за пределы заставы, подальше от него.\nИспользуйте {item:9466} на каждой куче с названием «{object:144064}» вокруг заставы. Стрелка ведет от одной кучи к другой.",

	-- Step 119: Woodpaw north camp
	["Woodpaw north camp"] = "Северный лагерь Древолапов",
	["The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane.\nCareful: Every Woodpaw gnoll except the Alpha runs off for help at 15% health, which can pull more gnolls into the fight."] = "Гноллы из стаи Древолапов стоят лагерем на холмах чуть к северо-западу от Лагеря Мохаче; грива может упасть с любого.\nОсторожно: все гноллы Древолапов, кроме вожаков, при 15% здоровья убегают за подмогой, что может привлечь в бой других гноллов.",

	-- Step 120: Camp Mojache
	-- {quest:2863} Alpha Strike
	["{quest:2863}: one hour from now"] = "{quest:2863}: в течение часа",

	-- Step 121: Feralas: kill these as you meet them
	-- {zone:1444} Feralas
	["{zone:1444}: kill these as you meet them"] = "{zone:1444}: убивайте их по пути",
	["The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour.\nCareful: Most Alphas sit in small tent camps with 2-4 other gnolls that join the fight, and other gnolls patrol between the camps."] = "Летучие хамелеоны порхают над рощей чуть к западу от Лагеря Мохаче; крыло падает почти с каждого. Вожаки стаи Древолапов возглавляют лагеря к юго-западу: убейте их в течение часа.\nОсторожно: большинство вожаков сидят в небольших лагерях с палатками вместе с 2-4 другими гноллами, которые вступают в бой, а между лагерями патрулируют другие гноллы.",

	-- Step 123: Grimtotem camp
	["Grimtotem camp"] = "Лагерь Зловещего Тотема",
	-- {npc:222286} Namida Grimtotem
	["The Grimtotem tauren camp beside the sprite darters' grove; raiders, naturalists and shamans all carry horns.\nCareful: {npc:222286} (level 43, elite) stands in the camp: pull the raiders and shamans away from her."] = "Таурены племени Зловещего Тотема стоят лагерем у рощи хамелеонов; рога есть у налетчиков, натуралистов и шаманов.\nОсторожно: в лагере стоит {npc:222286} (43-й уровень, элитная): выманивайте налетчиков и шаманов подальше от нее.",

	-- Step 124: Woodpaw battle map
	["Woodpaw battle map"] = "Тактическая карта Древолапов",
	["The battle map lies in the Woodpaw camp south of Mojache."] = "Тактическая карта лежит в лагере Древолапов к югу от Лагеря Мохаче.",

	-- Step 125: Camp Mojache
	-- {npc:7875} Hadoken Swiftstrider · {quest:7731} Stinglasher · {zone:1445} Dustwallow Marsh · {quest:7730} Zukk'ash Infestation · {area:1101} The Writhing Deep · {area:1099} Camp Mojache
	["Carrying Tabetha's Task? {npc:7875} doesn't offer {quest:7731} while it is in your quest log: hand it in to Tabetha in {zone:1445} or abandon it first. Keep {quest:7730} and {quest:7731} (47): you clear {area:1101} on your {area:1099} hearth at the end of the Dustwallow guide (at 46.5+)."] = "В журнале есть «Задание Табеты»? Пока оно там, {npc:7875} не предложит задание «{quest:7731}». Сначала сдайте задание Табете (зона: {zone:1445}) или откажитесь от него. Оставьте «{quest:7730}» и «{quest:7731}» (47): в конце гайда по Пылевым топям (на уровне 46,5+) вернитесь камнем в {area:1099} и зачистите зону «{area:1101}».",
	-- {zone:1454} Orgrimmar
	["for {zone:1454}, around level 47"] = "Для визита в {zone:1454}, примерно на 47-м уровне",

	-- Step 126: Ruins of Isildien: kill these as you meet them
	-- {area:2522} Ruins of Isildien
	["{area:2522}: kill these as you meet them"] = "{area:2522}: убивайте их по пути",
	-- {area:1105} Feral Scar Vale
	["Ride west from the hive to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb.\nCareful: the Mage-Lords (45-46) and the Shamans cast from range and the ruins are packed: pull one at a time from the edge."] = "Езжайте на запад от улья к руинам огров ниже места {area:1105}. Там шаманы, чернокнижники и изверги; сфера – у магов-лордов в южной части.\nОсторожно: маги-лорды (45-46) и шаманы атакуют издалека, а в руинах тесно: выманивайте по одному с края.",
	-- {npc:5234} Gordunni Mauler · {area:2522} Ruins of Isildien
	["{npc:5234} walks around {area:2522}: look inside the circle on the map"] = "{npc:5234} ходит по месту {area:2522}: ищите внутри круга на карте",

	-- Step 127: Feral Scar Vale yetis
	-- {area:1105} Feral Scar Vale
	["{area:1105} yetis"] = "Йети: {area:1105}",
	-- {area:1105} Feral Scar Vale
	["North-west of the ruins, the yetis den in {area:1105}; every yeti there can drop a thick hide."] = "К северо-западу от руин, в месте {area:1105}, логово йети; толстая шкура может упасть с любого йети там.",

	-- Step 128: Rogue Vale screechers
	["Rogue Vale screechers"] = "Крикуны Разбойничьей долины",
	-- {area:1099} Camp Mojache · {area:1105} Feral Scar Vale · {item:10699} Yeh'kinya's Bramble · {npc:8579} Yeh'kinya · {area:977} Steamwheedle Port · {zone:1446} Tanaris
	-- plural, as words: Rogue Vale Screechers = {npc:5308} Rogue Vale Screecher
	["On the way back north-east towards {area:1099}, the Rogue Vale Screechers (44-46) hunt the open ground north of {area:1105}. Kill one, use {item:10699} on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all; {npc:8579} takes them in {area:977} on your next {zone:1446} visit."] = "На обратном пути на северо-восток, к лагерю «{area:1099}», ищите бродячих крикунов из долины (44–46) на открытой местности к северу от {area:1105}. Убейте одного и, прежде чем забрать добычу, примените к телу предмет «{item:10699}». Поговорите с появившимся духом: он дружелюбен. Всего нужны три духа. Когда в следующий раз посетите {zone:1446}, их примет {npc:8579} (место: {area:977}).",

	-- Step 129: OOX-22/FE Distress Beacon
	-- {zone:1444} Feralas
	["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest."] = "Только если у вас есть аварийный маяк. В зоне «{zone:1444}» он может выпасть из любого зверя, гнолла или огра, примерно раз на сто убийств. Используйте маяк, чтобы начать задание.",

	-- Step 130: Homing Robot OOX-22/FE
	-- {area:1105} Feral Scar Vale · {area:1108} Forgotten Coast · {area:35} Booty Bay
	-- was: ["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Только с аварийным маяком: он может упасть с любого зверя, гнолла или огра в краю {zone:1444}, примерно один раз из ста; используйте его, чтобы начать задание. Робот сидит в небольшой пещере в северной части места {area:1105}, чуть к северо-западу от руин. Сопроводите его к причалу в месте {area:1108}; по пути нападут йети и гориллы. Награда ждет здесь: {area:35} – заберете позже.\nОсторожно: во время сопровождения будет три засады, и робот предупреждает перед каждой. Первая – 3 йети, сразу после того, как робот выйдет из пещеры и поднимется к дороге. Вторая – 3 гориллы, на тропе вдоль утеса. Третья – около 4 гноллов, один из них заклинатель, там, где маршрут сворачивает к причалу."
	["The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Робот сидит в небольшой пещере в северной части {area:1105}, чуть северо-западнее руин. Сопроводите его к причалу на побережье «{area:1108}». По дороге на вас нападут из засады йети и гориллы. Награду заберёте позже, когда посетите {area:35}.\nОсторожно: по пути будет три засады. Робот предупредит о каждой. Сначала нападут 3 йети, сразу после того как робот выйдет из пещеры и поднимется к дороге. Затем на тропе вдоль скалы нападут 3 гориллы. На повороте к причалу ждут около 4 гноллов, один из них — заклинатель.",

	-- Step 131: Camp Mojache
	-- {npc:7854} Jangdor Swiftstrider · {area:1099} Camp Mojache
	["{npc:7854}, inside (Improved Quality waits for your next {area:1099} stop right before the Rage Scar yetis)"] = "{npc:7854} — внутри. «Борьбу за качество» оставьте до следующей остановки в лагере «{area:1099}», прямо перед охотой на йети Бешеного Оврага.",
	-- {zone:1454} Orgrimmar · {zone:2652} Shen'dralas
	["for {zone:1454}, after {zone:2652}"] = "для города {zone:1454}, после зоны {zone:2652}",
	-- {zone:2652} Shen'dralas · {area:1099} Camp Mojache · {zone:1443} Desolace · {zone:1454} Orgrimmar · {npc:4485} Belgrom Rockmaul · {npc:7311} Uthel'nay · {quest:7730} Zukk'ash Infestation · {quest:7731} Stinglasher
	["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, {npc:4485}, {npc:7311}) for the flight there after it, and keep {quest:7730} and {quest:7731} for your {area:1099} hearth at the end of the Dustwallow guide."] = "Дальше — {zone:2652}. Из лагеря «{area:1099}» езжайте на север в {zone:1443}. После этого вы полетите в {zone:1454}: до тех пор оставьте задания, которые принимают Ниру, {npc:4485} и {npc:7311}. Задания «{quest:7730}» и «{quest:7731}» сохраните до конца гайда по Пылевым топям, когда вернётесь камнем в {area:1099}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back into town. The ships' captains, Seahorn's next request, are for your Stranglethorn stop at about 50."] = "Возвращайтесь в город. Капитаны кораблей, следующая просьба Морского Рога, – для визита в Тернистую долину примерно на 50-м уровне.",
	-- ["Below ground"] = "Под землей",
	-- ["Coming from the {zone:2548}: {area:340}'s flight master stands at the foot of the fortress."] = "Если вы прибыли из зоны {zone:2548}: распорядитель полетов ({area:340}) стоит у подножия крепости.",
	-- ["Eastern Wastewander camps"] = "Восточные лагеря Скитальцев Пустыни",
	-- ["Fly to the {area:1497}"] = "Летите сюда: {area:1497}",
	-- ["Fly to {area:1637}. The Droffers brothers run their shop in the Drag."] = "Летите сюда: {area:1637}. Лавка братьев Дрофферсов – на Волоке.",
	-- ["Fly to {area:484}, ride down the lift east of the post and across the salt flats, then south into {zone:1446}."] = "Летите сюда: {area:484}, спуститесь на подъемнике к востоку от лагеря, пересеките солончаки и езжайте на юг в край {zone:1446}.",
	-- ["Fly to {area:484}, then ride west through the canyons past {area:2237}; the road climbs into the {zone:1444} jungle and on to {area:1099}."] = "Летите сюда: {area:484}, затем езжайте на запад через каньоны мимо места {area:2237}; дорога поднимается в джунгли ({zone:1444}) и ведет сюда: {area:1099}.",
	-- ["Fly to {zone:1454}. From the flight master: the {object:172960}, then the Drag, then the {object:172958}."] = "Летите в {zone:1454}. От распорядителя полетов: {object:172960}, затем Волок, затем {object:172958}.",
	-- ["Hearth to {area:1099}"] = "Камень возвращения: {area:1099}",
	-- ["In {area:35}: {npc:2494} on the docks, {npc:2486} by the inn, {npc:2498} inside it, MacKinley, {npc:737} and {npc:773} upstairs."] = "{area:35}: {npc:2494} на причалах, {npc:2486} у таверны, {npc:2498} внутри, Маккинли, {npc:737} и {npc:773} наверху.",
	-- ["Ironjaw Basilisks"] = "Железозубые василиски",
	-- ["Keep riding west to the coast. The Coast Crawl Deepseers and Snapclaws on the beaches drop OOX-22/FE's distress beacon about one kill in forty: if one drops, use it to start the quest."] = "Езжайте дальше на запад к побережью. С береговых глубинников и клешнехватов на пляжах примерно один раз из сорока падает аварийный маяк OOX-22/FE: если выпадет, используйте его, чтобы начать задание.",
	-- ["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him."] = "К северу от гноллов огры занимают заставу на холме; выманивайте огров-магов к себе. Кобальт – в кучах земли вокруг заставы, а свиток лежит на земле внутри.\nОсторожно: на заставе стоит {npc:222233} (43-й уровень, элитный): выманивайте огров к себе, подальше от него.",
	-- ["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and {npc:2536} stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Далее на юго-запад, в джунгли к северо-востоку от Туманной долины: там бродят три пирата-призрака рядом с лагерями Занзила. {npc:2535} и {npc:2536} стоят вместе, {npc:2537} – дальше к востоку. Смесь может быть у любого последователя Занзила.\nОсторожно: знахари Занзила (44) колдуют, а лагеря плотные: выманивайте с краю по одному. {npc:2534} (46) стоит в южном лагере около 39.6,58.6, в паре шагов от призрака {npc:2537}: выманите {npc:2537} на север или восток, прежде чем сражаться с Занзилом.",
	-- ["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Только с аварийным маяком: он может упасть с любого зверя, гнолла или огра в краю {zone:1444}, примерно один раз из ста; используйте его, чтобы начать задание. Робот сидит в небольшой пещере в северной части места {area:1105}, чуть к северо-западу от руин. Сопроводите его к причалу в месте {area:1108}; по пути нападут йети и гориллы. Награда ждет здесь: {area:35} – заберете позже.\nОсторожно: во время сопровождения будет три засады, и робот предупреждает перед каждой. Первая – 3 йети, сразу после того, как робот выйдет из пещеры и поднимется к дороге. Вторая – 3 гориллы, на тропе вдоль утеса. Третья – около 4 гноллов, один из них заклинатель, там, где маршрут сворачивает к причалу.",
	-- ["Only with the distress beacon: the robot sits in a small cave on the north side of {area:1105}. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit."] = "Только с аварийным маяком: робот сидит в небольшой пещере в северной части места {area:1105}. Сопроводите его к причалу в месте {area:1108}; по пути нападут йети и гориллы. Награда ждет здесь: {area:35} – заберете позже.",
	-- ["Raptors: Zjolnir, beside {npc:7953} in {area:367}."] = "Ящеры: Зьольнир, рядом с персонажем {npc:7953} ({area:367}).",
	-- ["Ride back north-west from {area:1978} to {area:75} and fly to {object:3202}."] = "Возвращайтесь на северо-запад от места {area:1978} сюда: {area:75} и летите сюда: {object:3202}.",
	-- ["Ride back west to {area:976}."] = "Возвращайтесь на запад сюда: {area:976}.",
	-- ["Ride east to the Skullsplitter ruins east of the Venture Co. mine. The headhunters, berserkers and hunters roam the ruins.\n{npc:1059} (45) carries the Broken Armor for {quest:586}: he walks the south-western ruins with two guards and sometimes stands in a small cave there. Pull the guards first.\nCareful: {npc:1060}, an elite troll (level 44), stands in the southern ruins around 47.7,44.3: pull the headhunters and berserkers away from him."] = "Езжайте на восток к руинам Череполомов к востоку от шахты Торговой компании. По руинам бродят охотники за головами, берсерки и охотники.\nУ NPC {npc:1059} (45) – сломанный доспех для задания «{quest:586}»: он ходит по юго-западным руинам с двумя стражами и иногда стоит в небольшой пещере там. Сначала выманите стражей.\nОсторожно: {npc:1060}, элитный тролль (44-й уровень), стоит в южных руинах около 47.7,44.3: оттаскивайте охотников за головами и берсерков подальше от него.",
	-- ["Ride north-east to the goblin harbour on the coast."] = "Езжайте на северо-восток к гоблинской гавани на побережье.",
	-- ["Ride south along the road towards {area:35}; the basilisks bask on the rocks east of it in the middle of the jungle. Their shards drop often."] = "Езжайте на юг по дороге к {area:35}; василиски греются на камнях к востоку от нее посреди джунглей. Осколки падают часто.",
	-- ["Ride south-west to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb."] = "Езжайте на юго-запад к руинам огров ниже места {area:1105}. Там шаманы, чернокнижники и изверги; сфера – у магов-лордов в южной части.",
	-- ["Ride west from the hive to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb."] = "Езжайте на запад от улья к руинам огров ниже места {area:1105}. Там шаманы, чернокнижники и изверги; сфера – у магов-лордов в южной части.",
	-- ["Ride west into the middle of {zone:1444}. Kill a {npc:5308}, use {item:10699} on its body and kill the spirit that rises."] = "Езжайте на запад в центр края {zone:1444}. Убейте монстра {npc:5308}, примените на тело предмет {item:10699} и убейте поднявшийся дух.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Верховая езда требует 40-го уровня и стоит 100 золотых; при обучении вы получаете ездовое животное. Каждая раса учится у своего учителя: ваш – {npc:3690} ({area:222}), рядом кодо ({npc:3685}, по 20 золотых). Потом поднимитесь обратно к распорядителю полетов города {zone:1456}.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. In Classic each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, with {npc:4731}'s skeletal horses (20 gold each) beside her. Forever may let any race learn from any riding trainer (not confirmed): try {npc:4752} in {zone:1454}'s {object:172958} first, as he is the nearest, and skip this step if he teaches you."] = "Верховая езда требует 40-го уровня и стоит 100 золотых; при обучении вы получаете ездовое животное. В Classic каждая раса учится у своего учителя: ваш – {npc:4773} ({area:159}), рядом кони-скелеты ({npc:4731}, по 20 золотых). В Forever, возможно, любая раса может учиться у любого учителя (не подтверждено): сначала попробуйте персонажа {npc:4752} ({zone:1454}, {object:172958}) – он ближе всех, и пропустите этот шаг, если он вас обучит.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. In Classic each race learns it from its own race's trainer: yours is {npc:7953} in {area:367} on the {zone:1411} coast, with Zjolnir's raptors (20 gold each) beside him. Forever may let any race learn from any riding trainer (not confirmed): try {npc:4752} in {zone:1454}'s {object:172958} first, as he is the nearest, and skip this step if he teaches you."] = "Верховая езда требует 40-го уровня и стоит 100 золотых; при обучении вы получаете ездовое животное. В Classic каждая раса учится у своего учителя: ваш – {npc:7953} ({area:367}, побережье края {zone:1411}), рядом ящеры Зьольнира (по 20 золотых). В Forever, возможно, любая раса может учиться у любого учителя (не подтверждено): сначала попробуйте персонажа {npc:4752} ({zone:1454}, {object:172958}) – он ближе всех, и пропустите этот шаг, если он вас обучит.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a Galestrider: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Верховая езда требует 40-го уровня и стоит 100 золотых; при обучении вы получаете транспорт. {npc:4752} обучает орков, ориентир: {object:172958}, у псарни ({npc:3362}). Небеснорожденные учатся у NPC {npc:265756} ({area:17684}, {area:16638}, остров Зефрис), вместе с буреногом: небесный корабль на остров отходит с утесов к югу от места {area:17045}, к северу от города {zone:1456}, примерно каждые пять минут. Другой транспорт вашей расы стоит по 20 золотых: в разделе «Коллекции», «Транспорт · 40-й уровень» есть гайд для каждого.",
	-- ["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "Кони-скелеты: {npc:4731}, рядом с персонажем {npc:4773} ({area:159}).",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883} (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first."] = "Дальше на юг вдоль берега бухту занимают пираты Южных морей. {npc:7883} и украденный груз – на причале в дальнем конце. Шляпа может упасть с любого пирата, чаще всего с похитителей.\nОсторожно: рядом с NPC {npc:7883} (45) стоят два-три пирата, а как только начнется бой, в него вступят многие пираты из городка: сначала выманите его охрану.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883}, and many more pirates from the town join the fight once it starts."] = "Дальше на юг вдоль берега бухту занимают пираты Южных морей. {npc:7883} и украденный груз – на причале в дальнем конце. Шляпа может упасть с любого пирата, чаще всего с похитителей.\nОсторожно: рядом с NPC {npc:7883} стоят два-три пирата, а как только начнется бой, к нему присоединятся многие пираты из городка.",
	-- ["South of Booty Bay the Bloodsail swashbucklers camp on the {area:43}; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Any Bloodsail can carry snuff and {npc:2493}'s eye, so keep killing until you have both."] = "К югу от Пиратской бухты висельники из шайки Кровавого Паруса стоят лагерем здесь: {area:43}; карты и приказы лежат в их палатках и в шлюпке рядом с большим лагерем. Нюхательный табак и глаз {npc:2493} может нести любой пират Кровавого Паруса: убивайте, пока не получите оба.",
	-- ["Southern Gordunni ruins"] = "Южные руины Гордунни",
	-- ["Southern Wastewander camps"] = "Южные лагеря Скитальцев Пустыни",
	-- ["Sprite darters and Woodpaw alphas"] = "Летучие хамелеоны и вожаки Древолапов",
	-- ["The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore."] = "Болотные мурлоки живут на берегу к югу от лагеря; чернильщики – вдоль берега к востоку, а трупоеды – дальше к западу, у хижин на западном берегу.",
	-- ["The Zukk'ash hive burrows into the hills south-east of the camp; {quest:7731} waits in its deepest chamber."] = "Улей Цуккаш врыт в холмы к юго-востоку от лагеря; {quest:7731} ждет в самой дальней камере.",
	-- ["The Zukk'ash hive burrows into the hills south-east of the camp; {quest:7731} waits in its deepest chamber.\nCareful: {quest:7731} is level 47: clear the hive around him and pull him alone at full health."] = "Улей Цуккаш врыт в холмы к юго-востоку от лагеря; {quest:7731} ждет в самой дальней камере.\nОсторожно: {quest:7731} – 47-го уровня: зачистите улей вокруг него и выманивайте его в одиночку с полным здоровьем.",
	-- ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Бандиты и воры стоят лагерем в дюнах к востоку от места {area:976}. С любого Скитальца Пустыни может упасть бурдюк с водой: Люглункету нужно пять.\nОсторожно: разбойники Скитальцев Пустыни (43-44-й уровень) передвигаются в незаметности, так что могут подойти незамеченными.",
	-- ["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: keep ten, five for each of Luglunket's bounties.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Бандиты и воры стоят лагерем в дюнах к востоку от места {area:976}. С любого Скитальца Пустыни может упасть бурдюк с водой: сохраните десять, по пять для каждой награды Тормозиллера.\nОсторожно: разбойники Скитальцев Пустыни (43-44-й уровень) передвигаются в незаметности, так что могут подойти незамеченными.",
	-- ["The flight lands at {object:3202}. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, {area:35}'s pirates, the naga coast and {npc:1514}, before the zeppelin to {zone:1454}. The {object:2076} beside Nimboya has the Skullsplitter chief's quest."] = "Полет заканчивается здесь: {object:3202}. Более сложные поручения Тернистой долины, оставшиеся с первого визита, теперь вам по силам: вождь Череполомов, лагеря Занзила, пираты {area:35}, побережье наг и {npc:1514} – затем дирижабль в {zone:1454}. Задание на вождя Череполомов дает {object:2076} рядом с Нимбоей.",
	-- ["The flight lands at {object:3202}: {npc:2519} and {npc:2465}, then the zeppelin tower."] = "Полет заканчивается здесь: {object:3202}. Сначала {npc:2519} и {npc:2465}, затем башня дирижаблей.",
	-- ["The shadow mages, rogues and assassins camp south-east of {area:976}."] = "Темные маги, разбойники и убийцы стоят лагерем к юго-востоку от места {area:976}.",
	-- ["The {object:3202} zeppelin leaves from the tower just north-east of {zone:1454}'s main gate."] = "Дирижабль ({object:3202}) отправляется с башни чуть к северо-востоку от главных ворот ({zone:1454}).",
	-- ["The {zone:1454} zeppelin leaves from the tower beside {object:3202}; it lands just outside {zone:1454}'s main gate."] = "Дирижабль ({zone:1454}) отправляется с башни у лагеря {object:3202}; он причаливает у главных ворот ({zone:1454}).",
	-- ["Thysta, the flight master, stands just east of the zeppelin tower. Fly to {area:75}: the next guide starts there."] = "Тиста, распорядитель полетов, стоит чуть к востоку от башни дирижаблей. Летите сюда: {area:75} – там начинается следующее руководство.",
	-- ["Under 40 on your first {area:35} visit? {npc:2491}, in the inn, and \"Sea Wolf\" MacKinley, on the top floor, have their quests for you now."] = "Ниже 40-го уровня при первом визите в место {area:35}? {npc:2491}, в таверне, и «Морской волк» Мак-Кинли на верхнем этаже уже сейчас дают вам задания.",
	-- ["West to the coast: the naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them. Then follow the coast south to {area:35}."] = "На запад к побережью: наги-исследователи бродят по мелководью, у них связки тростника; {object:759} бьет в холмах чуть к востоку от них. Затем идите вдоль побережья на юг в {area:35}.",
	-- ["Your trainer is in {area:1638}: {npc:3033} (Druids) on {area:1639}, {npc:246344} (Paladins). Fly there from {zone:1454}, then on to {area:484}."] = "Ваш учитель – в городе {area:1638}: {npc:3033} (друиды), ориентир: {area:1639}; {npc:246344} (паладины). Летите туда из города {zone:1454}, затем дальше сюда: {area:484}.",
	-- ["Zeppelin to {object:3202}"] = "Дирижабль: {object:3202}",
	-- ["Zeppelin tower"] = "Башня дирижаблей",
	-- ["Zul'Mamwe"] = "Зул'Мамбве",
	-- ["for the {zone:1425}, around level 48"] = "для края {zone:1425}, примерно на 48-м уровне",
	-- ["for {area:35}, around level 50"] = "для места {area:35}, примерно на 50-м уровне",
	-- ["for {area:35}, around level 51 (40-50/06)"] = "для места {area:35}, примерно на 51-м уровне (40-50/06)",
	-- ["for {zone:1454}, around level 45"] = "для города {zone:1454}, примерно на 45-м уровне",
	-- ["the Rage Scar yetis, on the next visit to {zone:1444}"] = "йети Яростного Шрама – при следующем посещении края {zone:1444}",
	-- ["the {object:150075} in the square"] = "{object:150075} на площади",
	-- ["the {object:2076}: {quest:586}"] = "{object:2076}: {quest:586}",
	-- ["water pouches in your bags"] = "бурдюки с водой в сумках",
	-- ["{area:1099} flight master"] = "Распорядитель полетов: {area:1099}",
	-- ["{area:976} is the walled goblin town just past the {area:440} border."] = "{area:976} – обнесенный стеной гоблинский город сразу за границей края {area:440}.",
	-- ["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: василиски греются у дороги на юг, по пути в {area:35}",
	-- ["{npc:4630}: the {item:5852} from {npc:2496}, if you carry them"] = "{npc:4630}: {item:5852} от персонажа {npc:2496}, если они у вас есть",
	-- ["{npc:6986}, the Drag"] = "{npc:6986}, Волок",
	-- ["{npc:7010}, the Drag"] = "{npc:7010}, Волок",
	-- ["{npc:7875}: for {npc:7010} in {zone:1454}"] = "{npc:7875}: для персонажа {npc:7010} ({zone:1454})",
	-- ["{npc:7953}, riding trainer"] = "{npc:7953}, учитель верховой езды",
	-- ["{npc:8115}: for {zone:1454}, around level 45"] = "{npc:8115}: для города {zone:1454}, примерно на 45-м уровне",
	-- ["{npc:8579}: the screechers live in {zone:1444}, on the next {zone:1444} visit"] = "{npc:8579}: крикуны живут здесь: {zone:1444}, при следующем визите в {zone:1444}",
	-- ["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, Zilzibin, {npc:4485}, {npc:7311}) for the flight there after it."] = "Следующая зона – {zone:2652}, на север от места {area:1099} в край {zone:1443}: сдачу заданий в городе {zone:1454} (Нееру, Зилзибин, {npc:4485}, {npc:7311}) оставьте на полет туда после нее.",
}
