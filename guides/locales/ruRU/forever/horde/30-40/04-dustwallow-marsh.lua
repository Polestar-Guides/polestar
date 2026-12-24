-- Russian (ruRU): the guide forever/horde/30-40/04-dustwallow-marsh (forever/horde/30-40/04-dustwallow-marsh.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Ratchet
	-- {area:392} Ratchet · {area:35} Booty Bay · {item:3713} Soothing Spices · {quest:1361} Regthar Deathgate · {area:287} Hillsbrad · {area:976} Gadgetzan · {area:439} Shimmering Flats
	["You arrive in {area:392} on the boat from {area:35}. Buy three {item:3713} from a vendor here if you do not already carry them, then fly west to the Crossroads for {quest:1361} (if you took his errand in {area:287}) and south to {area:976} for the southern {area:439}."] = "Вы прибываете на корабле по маршруту {area:35} → {area:392}. Если у вас ещё нет трёх единиц {item:3713}, купите их у местного торговца. Летите на запад в Перекрёсток ради задания {quest:1361}, если взяли поручение в зоне {area:287}. Затем летите на юг: пункт назначения — {area:976}. Оттуда направляйтесь в южную часть зоны {area:439}.",
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}: для Ярла «Болотного Глаза»",

	-- Step 2: Fly to the Crossroads
	["Fly to the Crossroads"] = "Летите в Перекресток",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Распорядитель полетов: {area:392}",

	-- Step 3: Regthar Deathgate
	-- {quest:1361} Regthar Deathgate
	["{quest:1361} camps just west of the Crossroads along the road."] = "{quest:1361} разбил лагерь у дороги, чуть западнее Перекрёстка.",
	-- {quest:1361} Regthar Deathgate · {npc:5395} Felgur Twocuts · {zone:1443} Desolace
	["{quest:1361}: for {npc:5395} in {zone:1443}, later in this guide"] = "{quest:1361}: позже по гайду вас ждёт {npc:5395} в зоне {zone:1443}",

	-- Step 4: Regthar Deathgate: The Kolkar of Desolace
	-- {quest:1361} Regthar Deathgate
	["{quest:1361}: catch-up if 1361 was handed in before this guide"] = "{quest:1361}: если вы сдали задание 1361 ещё до начала гайда, продолжите цепочку здесь.",

	-- Step 5: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Летите сюда: {area:976}",
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {zone:1445} Dustwallow Marsh
	["Fly south to {area:976} to finish the southern {area:439} and {npc:4452}'s parts at level before {zone:1445}."] = "Летите на юг. Пункт назначения — {area:976}. Перед следующим этапом ({zone:1445}) завершите на подходящем уровне задания на юге локации {area:439} и ту часть цепочки, которую даёт {npc:4452}.",

	-- Step 6: The southern flats
	["The southern flats"] = "Юг равнины",
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:5935} Ironeye the Invincible
	-- plural, as words: Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide
	["Head north out of {area:976} onto the southern end of the {area:439}: Saltstone Crystalhides (32-33) and Gazers (34-35) roam here. Stay clear of {npc:5935} (37, rare) further south-east."] = "Выходите на север из города {area:976} к южному краю локации {area:439}. Здесь бродят солекаменные хрусталиски (32–33) и взоры (34–35). Дальше к юго-востоку ходит {npc:5935} (37, редкий) — держитесь от него подальше.",

	-- Step 7: The Rustmaul Dig Site
	-- {item:5877} Cracked Silithid Carapace · {npc:4132} Silithid Ravager
	["West of the basilisks, the silithid swarm the dig site: Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a {item:5877}: open it.\nCareful: Hive Drones call for help when they fall to 20% health, and the {npc:4132} (36-37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth."] = "К западу от василисков раскопки кишат силитидами: искатели и трутни улья бродят между холмиками, а захватчики (34–35) держатся внутри пещеры улья. С первого убитого силитида выпадет {item:5877} — откройте его.\nОсторожно: при 20% здоровья трутни улья зовут на помощь, а по раскопкам бродит {npc:4132} (36–37, редкий). Сначала убейте снаружи искателей и трутней (32–34), затем от входа в пещеру выманивайте захватчиков (34–35) по одному.",

	-- Step 8: Parts of the Swarm
	-- {npc:3428} Korran
	["Keep killing silithid along the southern edge of the dig site for the heart, talons and carapaces (handed to {npc:3428} at the Crossroads on the exit leg)."] = "Продолжайте убивать силитидов вдоль южного края раскопок, пока не соберёте сердце, когти и панцири. На обратном пути их примет {npc:3428} в Перекрёстке.",

	-- Step 9: Moktar Krin
	-- {npc:4483} Moktar Krin
	["North from the dig to {npc:4483}'s camp on the western edge of the flats."] = "Идите от раскопок на север к западному краю равнины. Там в лагере вас ждёт {npc:4483}.",

	-- Step 10: Mirage Raceway
	-- {area:2240} Mirage Raceway · {npc:4629} Trackmaster Zherin · {npc:4452} Kravel Koalbeard · {npc:4454} Fizzle Brassbolts
	["East to {area:2240} for {npc:4629}, {npc:4452} and {npc:4454}."] = "Идите на восток. Ваша цель — {area:2240}. Там вас ждут {npc:4629}, {npc:4452} и {npc:4454}.",
	-- {npc:4454} Fizzle Brassbolts · {npc:4452} Kravel Koalbeard
	["{npc:4454}, right beside {npc:4452}"] = "{npc:4454} стоит совсем рядом с тем местом, где находится {npc:4452}.",
	-- {npc:4454} Fizzle Brassbolts · {quest:1106} Martek the Exiled · {zone:1418} Badlands
	["{npc:4454}: {quest:1106}, in the {zone:1418}"] = "{npc:4454}: {quest:1106}. Цель задания — в зоне {zone:1418}.",
	-- {npc:4452} Kravel Koalbeard · {quest:1115} The Rumormonger · {area:35} Booty Bay
	["{npc:4452}: {quest:1115}, for Krazek in {area:35}"] = "{npc:4452}: {quest:1115}. Сдайте Кразеку в локации {area:35}.",

	-- Step 11: Mirage Raceway: Delivery to the Gnomes
	-- {npc:4452} Kravel Koalbeard
	["{npc:4452}: catch-up if 1112 was handed in before this guide"] = "{npc:4452}: если вы сдали задание 1112 ещё до начала гайда, продолжите цепочку здесь.",

	-- Step 12: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Летите сюда: {area:378}",
	-- {area:976} Gadgetzan · {area:378} Camp Taurajo · {zone:1445} Dustwallow Marsh
	["Head south to {area:976} and fly to {area:378} for {zone:1445}."] = "Идите на юг — в {area:976}. Оттуда летите в {area:378}, затем отправляйтесь в зону {zone:1445}.",

	-- Step 14: Shady Rest Inn
	-- {area:378} Camp Taurajo · {area:403} Shady Rest Inn
	["Head east from {area:378} along the road into the marsh. The burned-out {area:403} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin."] = "Идите на восток от места {area:378} по дороге в болото. Сгоревшее здание ({area:403}) стоит у дороги сразу за границей; щит, бляха и следы копыт – в руинах и рядом с ними.",

	-- Step 16: Brackenwall Village
	["Take the road north at the fork to the ogre village of Brackenwall."] = "На развилке сверните на север к деревне огров Гиблотопь.",
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village where the road comes in"] = "{npc:4503}, на южном краю деревни, у въезда",

	-- Step 17: Mirefin murlocs
	["Mirefin murlocs"] = "Мурлоки Болотного Плавника",
	-- {area:502} Witch Hill · {npc:14230} Burgle Eye
	-- plural, as words: Mirefin Puddlejumpers = {npc:4358} Mirefin Puddlejumper · Mirefin Warriors = {npc:4360} Mirefin Warrior
	["Hunt Mirefin Puddlejumpers along the shore past {area:502}.\nCareful: watch for {npc:14230} and the higher-level Mirefin Warriors."] = "За ориентиром {area:502} охотьтесь вдоль берега на прыгунов из племени Болотного Плавника.\nОсторожно: здесь встречаются {npc:14230} и воины из племени Болотного Плавника более высокого уровня.",

	-- Step 18: Swamp Eye Jarl
	["Swamp Eye Jarl"] = "Ярл «Болотный Глаз»",
	-- {area:497} Swamplight Manor · {area:502} Witch Hill
	["Jarl lives in the {area:497} south-east of {area:502}."] = "Ярл живет здесь: {area:497}, к юго-востоку от места {area:502}.",
	-- {object:20985} Loose Dirt
	["{object:20985}, beside the manor"] = "{object:20985}, у усадьбы",
	-- {quest:1218} Soothing Spices · {zone:1454} Orgrimmar
	["{quest:1218}, if you did not buy them in {zone:1454}"] = "{quest:1218}, если вы не купили специи в городе {zone:1454}",

	-- Step 19: Brackenwall Village: Darkfang spiders
	-- {area:496} Brackenwall Village
	["{area:496}: Darkfang spiders"] = "{area:496}: пауки-черноклыки",
	-- plural, as words: Darkfang Spiders = {npc:4413} Darkfang Spider · Darkfang Venomspitters = {npc:4414} Darkfang Venomspitter
	["Head west across the marsh to the northern woods (42.7,13.9 to 42.9,14.2): work the Darkfang Spiders (35-36) here clear of the higher Darkfang Venomspitters and Creepers."] = "Идите на запад через болото к северному лесу (от 42.7,13.9 до 42.9,14.2). Убивайте здесь пауков-черноклыков (35–36), держась подальше от черноклыков-ядоплюев и ползунов более высокого уровня.",
	-- plural, as words: Giant Darkfang Spiders = {npc:4415} Giant Darkfang Spider
	["Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders"] = "Они выпадают со всех черноклыков: скрытней, обычных пауков, ядоплюев и гигантских пауков-черноклыков.",

	-- Step 20: Brackenwall Village: Theramore Infiltrators
	-- {area:496} Brackenwall Village
	-- plural, as words: Theramore Infiltrators = {npc:4834} Theramore Infiltrator
	["{area:496}: Theramore Infiltrators"] = "{area:496}: тераморские разведчики",
	-- {area:497} Swamplight Manor
	-- plural, as words: Theramore Infiltrators = {npc:4834} Theramore Infiltrator
	["Just west of {area:497} (42.1,26.0 to 44.0,27.3), kill the stealthed Theramore Infiltrators (35-36) hiding among the trees clear of the higher spiders."] = "Чуть западнее ориентира {area:497} (от 42.1,26.0 до 44.0,27.3) убивайте тераморских разведчиков (35–36). Они прячутся в незаметности среди деревьев. Держитесь подальше от пауков более высокого уровня.",

	-- Step 21: Brackenwall Village
	-- {npc:4503} Mudcrush Durtfeet
	["{npc:4503}, at the south edge of the village"] = "{npc:4503}, на южной окраине деревни",
	-- {npc:4791} Nazeer Bloodpike · {item:5882} Captain's Documents
	["{npc:4791}: {item:5882} at the outer east Theramore dock pilings"] = "{npc:4791}: {item:5882} у крайних восточных свай тераморских причалов",

	-- Step 22: Darkmist Spiders
	-- plural, as words: Darkmist Spiders = {npc:4376} Darkmist Spider
	["Darkmist Spiders"] = "Пауки Мглистой пещеры",
	-- {npc:4380} Darkmist Widow
	-- plural, as words: Darkmist Spiders = {npc:4376} Darkmist Spider
	["Hunt Darkmist Spiders north-west of Brackenwall.\nCareful: watch for {npc:4380} (40, rare) and the higher-level Silkspinners near the cavern."] = "Охотьтесь на пауков Мглистой пещеры к северо-западу от Гиблотопи.\nОсторожно: здесь бродит {npc:4380} (40, редкая), а возле пещеры встречаются шелкопряды более высокого уровня.",

	-- Step 23: Questioning Reethe
	-- {npc:4983} Ogron · {area:2302} Quagmire · {npc:5045} Private Hallan
	-- plural, as words: Theramore Skirmishers = {npc:5044} Theramore Skirmisher
	["On the way east, {npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: {npc:5045} and Theramore Skirmishers (36) join it."] = "По пути на восток {npc:4983} ждет здесь: {area:2302}, к востоку от деревни. Следуйте за ним к Риту и не дайте ему погибнуть в завязавшемся бою: к нему присоединятся {npc:5045} и тераморские рыскатели (36).",

	-- Step 24: Swamp Eye Jarl
	-- {area:497} Swamplight Manor
	["On east to the {area:497}."] = "Дальше на восток сюда: {area:497}.",
	-- {object:20985} Loose Dirt · {npc:4791} Nazeer Bloodpike
	["{object:20985}, now that {npc:4791} has read the report"] = "{object:20985}, теперь, когда {npc:4791} прочел донесение",
	-- {item:3853} Moonsteel Broadsword · {skill:164} Blacksmithing
	["only if you carry a {item:3853} ({skill:164} or the Auction House)"] = "только если у вас есть {item:3853} ({skill:164} или аукцион)",

	-- Step 25: The Theramore Docks
	-- {area:513} Theramore Isle · {object:20925} Captain's Footlocker
	-- plural, as words: Coral Sharks = {npc:5434} Coral Shark · Young Murk Threshers = {npc:4388} Young Murk Thresher
	["Swim well south-east around {area:513} and come in from open water on the outer east side of the dock pilings (71.8,51.2); stay off the piers because Theramore's guards are level 53-57 and a death here is a long run back from the spirit healer. Keep clear of the deep-water Coral Sharks (46-47, elite) further east, grab the {object:20925} off the sea floor and swim straight back out east, watching for Young Murk Threshers (39-41)."] = "Обогните {area:513} по воде, сделав большой крюк к юго-востоку. Подплывите со стороны открытого моря к крайним восточным сваям причалов (71.8,51.2). Не поднимайтесь на причалы: тераморские стражники 53–57-го уровня, а в случае смерти от целителя душ придётся долго бежать обратно. Не приближайтесь к элитным коралловым акулам (46–47) на глубине дальше к востоку. На дне лежит {object:20925}. Заберите его и плывите обратно в открытое море прямо на восток, остерегаясь молодых мутных крепкозубов (39–41).",
	["Underwater, outer east dock pilings"] = "Под водой, у крайних восточных свай причалов",

	-- Step 26: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {npc:4926} Krog
	["Head back west to Brackenwall with the head and documents: {npc:4791} and {npc:4926} wait in the village."] = "Возвращайтесь с головой и документами на запад, в Гиблотопь. В деревне вас ждут {npc:4791} и {npc:4926}.",
	-- {npc:2519} Kin'weelay · {object:3202} Grom'gol · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["For {npc:2519} at {object:3202}, in the {zone:1434} & {zone:1435} guide"] = "Задание примет {npc:2519}. Место сдачи — {object:3202}, в гайде «{zone:1434} и {zone:1435}».",
	-- {npc:4926} Krog · {quest:1276} The Black Shield · {npc:4943} Mosarn · {zone:1456} Thunder Bluff
	["{npc:4926}: {quest:1276}, for {npc:4943} in {zone:1456} on the exit leg"] = "{npc:4926}: {quest:1276}. На обратном пути задание примет {npc:4943} в городе {zone:1456}.",

	-- Step 27: Stinky Ignatz
	["Stinky Ignatz"] = "«Вонючка» Игнац",
	-- {area:502} Witch Hill · {area:497} Swamplight Manor · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["Head east from Brackenwall to the foot of {area:502} north-west of {area:497}: Stinky Ignatz offers his escort from level 36. Escort him while he gathers Bogbean Leaves south of the hill; {npc:3446} in {area:392} takes it on the exit leg."] = "Идите на восток от Гиблотопи к подножию возвышенности {area:502}, к северо-западу от ориентира {area:497}. С 36-го уровня Вонючка Игнац предлагает задание на сопровождение. Сопровождайте его, пока он собирает листья болотного боба к югу от холма. На обратном пути задание примет {npc:3446} в городе {area:392}.",

	-- Step 28: Fly to Shadowprey Village
	-- {area:2408} Shadowprey Village
	["Fly to {area:2408}"] = "Летите сюда: {area:2408}",
	-- {area:496} Brackenwall Village
	["{area:496} flight master"] = "Распорядитель полетов: {area:496}",

	-- Step 29: Ethel Rethor
	-- {area:598} Sar'theris Strand · {npc:11863} Azore Aldamort · {area:2405} Ethel Rethor · {zone:1435} Swamp of Sorrows
	["On the way south from {area:598} toward Shadowprey, dip inland to {npc:11863}'s tower at {area:2405} to deliver Magtoor's message from the {zone:1435}."] = "Двигайтесь на юг от локации {area:598} к деревне Ночных Охотников. По пути сверните вглубь суши к башне в локации {area:2405}. Там вас ждёт {npc:11863}: передайте ему послание Магтура из зоны {zone:1435}.",
	-- {npc:11863} Azore Aldamort · {item:15803} Book of the Ancients · {npc:12369} Lord Kragaru
	["{npc:11863}'s {item:15803} ({npc:12369} 38) is skipped here so the route stays on-level without grinding."] = "{npc:11863} просит добыть предмет {item:15803} (цель — {npc:12369}, 38). Пропустите это задание: так маршрут останется вам по уровню и не придётся специально набирать опыт.",

	-- Step 30: Shadowprey Village
	-- {npc:12340} Drulzegar Skraghook
	["{npc:12340} stands in the village. Bind your Hearthstone at the inn: it brings you back here at the end of the visit."] = "{npc:12340} стоит в деревне. Привяжите камень возвращения к местной таверне: в конце этого захода он вернёт вас сюда.",
	-- {npc:12340} Drulzegar Skraghook
	["{npc:12340}: the Slitherblade of Sar'theris Strand"] = "{npc:12340}: наги из клана Скользящего Клинка на побережье Сар'Терис",
	-- {npc:11624} Taiga Wisemane · {item:14547} Hand of Iruxos · {npc:11876} Demon Spirit
	["{npc:11624}'s {item:14547} ({npc:11876} 37) is skipped here so the route stays on-level without grinding."] = "{npc:11624} просит добыть предмет {item:14547} (цель — {npc:11876}, 37). Пропустите это задание: так маршрут останется вам по уровню и не придётся специально набирать опыт.",

	-- Step 31: Aka'rai
	-- {npc:268705} Aka'rai · {area:2408} Shadowprey Village · {area:603} Sargeron
	["{npc:268705} stands by the path out of {area:2408}, on your way east: her Hatefury satyrs are at {area:603} on the northern loop."] = "Когда пойдёте на восток, у тропы на выходе из поселения {area:2408} вам встретится {npc:268705}. Сатиры из племени Ярой Ненависти для её задания находятся в локации {area:603}, на северной петле маршрута.",

	-- Step 32: Melizza Brimbuzzle
	-- {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle
	-- was: ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} в плену в лагере Мародин в западном конце долины; освободите ее и выведите на восток из долины.\nОсторожно: во время сопровождения нападают шесть кентавров, и заранее их не зачистить: они появляются только во время сопровождения и нападают вместе. В записях игроков 14 из 30 взявших его проваливали хотя бы раз. Возьмите друга или пропустите, если вы один. Зачистка обычных кентавров на пути перед началом помогает."
	["North-east into the {area:607}. {npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "Идите на северо-восток в локацию {area:607}. На западном краю долины, в лагере кентавров из племени Мародин, томится в плену {npc:12277}. Освободите её и выведите из долины на восток.\nОсторожно: во время сопровождения нападут шесть кентавров. Убить их заранее нельзя: они появляются только во время сопровождения и вступают в бой вместе. Судя по записям игроков, 14 из 30 взявших задание провалили его хотя бы раз. Возьмите напарника, а если вы одни — пропустите задание. Обычных кентавров на пути всё же стоит убить заранее.",

	-- Step 33: Hornizz Brimbuzzle
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard
	["{npc:6019} waits at the goblin camp on the west side of the {area:596}."] = "{npc:6019} ждет в лагере гоблинов в западной части места {area:596}.",
	-- {npc:6019} Hornizz Brimbuzzle
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre
	["{npc:6019}'s Ghost-o-plasm Round Up (Magrami Spectres 38-39 near level 45 Necrokhans) is skipped here to stay on-level without grinding."] = "{npc:6019} предлагает задание «Сбор эктоплазмы»: призраки из племени Маграм (38–39) стоят рядом с некроханами 45-го уровня. Пропустите его, чтобы маршрут оставался вам по уровню и не пришлось специально набирать опыт.",

	-- Step 34: Felgur Twocuts: The Kolkar of Desolace
	-- {npc:5395} Felgur Twocuts · {quest:1362} The Kolkar of Desolace · {quest:1365} Khan Dez'hepah
	["{npc:5395}: {quest:1362} (hand in before taking {quest:1365})"] = "{npc:5395}: {quest:1362} (сдайте, прежде чем брать {quest:1365})",

	-- Step 35: Nataka Longhorn: Family Tree
	-- {npc:11259} Nataka Longhorn · {area:597} Ghost Walker Post · {npc:10537} Cliffwatcher Longhorn · {quest:5361} Family Tree
	["{npc:11259} stands up on the rise at {area:597}: hand her {npc:10537}'s {quest:5361} if you took it at 32+."] = "{npc:11259} стоит на возвышении в локации {area:597}. Если на уровне 32 или выше вам дал задание {npc:10537}, сдайте ей {quest:5361}.",
	-- {npc:11259} Nataka Longhorn · {quest:5361} Family Tree · {area:484} Freewind Post
	["{npc:11259}: {quest:5361} from {area:484}"] = "{npc:11259}: сдайте задание «{quest:5361}». Место получения: {area:484}.",

	-- Step 36: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:11259} Nataka Longhorn · {npc:5395} Felgur Twocuts · {npc:5412} Gurda Wildmane
	["East along the road to {area:597}. {npc:11259} stands up on the rise; {npc:5395} and {npc:5412} stand side by side in the post."] = "Идите по дороге на восток. Цель — {area:597}. На возвышении стоит {npc:11259}, а на самой заставе рядом друг с другом стоят {npc:5395} и {npc:5412}.",
	-- {npc:11259} Nataka Longhorn · {quest:5386} Catch of the Day
	["{npc:11259}: {quest:5386}, picked up on the Shadowprey stop"] = "{npc:11259}: сдайте задание «{quest:5386}», взятое в деревне Ночных Охотников.",
	-- {npc:5395} Felgur Twocuts · {quest:1365} Khan Dez'hepah · {area:609} Kolkar Village
	["{npc:5395}: {quest:1365} at {area:609}, next"] = "{npc:5395}: возьмите задание «{quest:1365}». Следующая остановка — {area:609}.",
	-- {npc:5412} Gurda Wildmane
	["{npc:5412}: totems drop from the Magram centaurs on the southern loop"] = "{npc:5412}: тотемы выпадают с кентавров из племени Маграм на южном участке маршрута.",

	-- Step 37: Scrabblescrew's Camp
	-- {area:597} Ghost Walker Post · {npc:11596} Smeed Scrabblescrew · {quest:5561} Kodo Roundup · {area:596} Kodo Graveyard
	["Just south-east of {area:597} along the road: {npc:11596}'s {quest:5561} pairs cleanly with the {area:596} stop on the southern loop."] = "Ориентир — {area:597}. Чуть юго-восточнее по дороге вас ждёт {npc:11596} с заданием «{quest:5561}». Его удобно выполнить на южном участке маршрута, когда вашей остановкой станет {area:596}.",

	-- Step 38: Ghost Walker Post: The Corrupter
	-- {npc:4498} Maurin Bonesplitter · {zone:1443} Desolace · {area:598} Sar'theris Strand
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["If you did not take {npc:4498}'s next Corrupter quest on the earlier {zone:1443} visit, pick it up now for the Slitherblade Oracles along {area:598}."] = "Если при прошлом посещении зоны «{zone:1443}» вы пропустили следующее задание цепочки «Осквернитель», возьмите его сейчас. Его даёт {npc:4498}. Цель — оракулы из клана Скользящего Плавника в районе «{area:598}».",
	-- {npc:4498} Maurin Bonesplitter · {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{npc:4498}: {item:6442} from Slitherblade Oracles"] = "{npc:4498}: с оракулов из клана Скользящего Плавника выпадает {item:6442}.",

	-- Step 39: Kormek's Hut
	-- {area:2407} Kormek's Hut · {npc:11438} Bibbly F'utzbuckle · {object:176751} Kodo Bones · {area:596} Kodo Graveyard
	["North-east up the road to {area:2407}: {npc:11438} stands outside the hut. His ten {object:176751} lie in the {area:596}, picked up on the way back on the southern loop."] = "Идите по дороге на северо-восток. Ваша цель — {area:2407}. Снаружи стоит {npc:11438}. На обратном пути по южной части маршрута соберите для него 10 объектов «{object:176751}». Место сбора — {area:596}.",

	-- Step 40: Sargeron
	-- {area:2407} Kormek's Hut · {area:603} Sargeron
	["North-east from {area:2407} to {area:603}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind."] = "Отправная точка — {area:2407}. Идите на северо-восток. Цель — {area:603}, руины сатиров из племени Ярой Ненависти на северо-востоке. Убейте по два сатира каждого вида (32–33, теперь намного ниже вас уровнем).",

	-- Step 41: Khan Dez'hepah
	-- {area:609} Kolkar Village · {quest:1365} Khan Dez'hepah
	-- plural, as words: Kolkar Battle Lords = {npc:4636} Kolkar Battle Lord
	["South to {area:609}. {quest:1365} (35) walks among the tents on the east side with Kolkar Battle Lords (32-33): clear around him, then pull him alone."] = "Идите на юг. Цель — {area:609}. Среди шатров на восточной стороне ходит {quest:1365} (35) с полководцами из племени Колкар (32–33). Сначала убейте тех, кто рядом, затем выманите его одного.",

	-- Step 42: Sar'theris Strand
	-- {area:598} Sar'theris Strand
	-- plural, as words: Slitherblade Myrmidons = {npc:4714} Slitherblade Myrmidon · Deepstrider Searchers = {npc:4687} Deepstrider Searcher
	["West to the coast at {area:598}: kill the Slitherblade Myrmidons, Naga and Sorceresses (34-36) along the beach (inland from the Deepstrider Searchers along the water)."] = "Идите на запад к морю. Цель — {area:598}. На пляже убивайте мирмидонов, наг и колдуний из клана Скользящего Плавника (34–36). Держитесь дальше от воды, чем глубинные искатели, которые ходят у самой кромки.",

	-- Step 43: Sar'theris Strand: Oracle Crystal
	-- {item:6442} Oracle Crystal · {npc:4498} Maurin Bonesplitter
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["Slitherblade Oracles (34-35) around the northern cove drop the {item:6442} for {npc:4498}."] = "С оракулов из клана Скользящего Плавника (34–35) вокруг северной бухты выпадает {item:6442}. Его ждёт {npc:4498}.",
	-- {item:6442} Oracle Crystal
	-- plural, as words: Slitherblade Oracles = {npc:4718} Slitherblade Oracle
	["{item:6442}, from Slitherblade Oracles"] = "{item:6442} — с оракулов из клана Скользящего Плавника.",

	-- Step 44: Shadowprey Village
	-- {npc:268705} Aka'rai · {npc:12340} Drulzegar Skraghook · {npc:11317} Jinar'Zillen · {item:13546} Bloodbelly Fish · {npc:11259} Nataka Longhorn
	["South down the coast to Shadowprey: {npc:268705} first on the path into the village; {npc:12340} takes the naga; {npc:11317} on the piers gives you two {item:13546} for {npc:11259} (either buy them from him or trade shellfish from the traps off the pier)."] = "Идите на юг вдоль берега до деревни Ночных Охотников. Первым на тропе в деревню вас встретит {npc:268705}. Задание на наг принимает {npc:12340}. На причалах вас ждёт {npc:11317}: купите у него две рыбы «{item:13546}» или выменяйте их на моллюсков из ловушек в воде у причала. Рыбу ждёт {npc:11259}.",
	-- {npc:11317} Jinar'Zillen
	["{npc:11317}, on the Shadowprey pier"] = "{npc:11317} — на причале деревни Ночных Охотников.",

	-- Step 45: Ghost Walker Post
	-- {area:597} Ghost Walker Post · {npc:11259} Nataka Longhorn · {npc:5395} Felgur Twocuts · {area:596} Kodo Graveyard
	["East along the road to {area:597} to hand in {npc:11259} and {npc:5395}'s quests before looping south to the {area:596}."] = "Идите по дороге на восток. Ваша остановка — {area:597}. Здесь вас ждут {npc:11259} и {npc:5395}: сдайте их задания, затем поверните на юг. Следующая цель — {area:596}.",
	-- {npc:5395} Felgur Twocuts · {quest:1366} Centaur Bounty
	["{npc:5395}: {quest:1366}, from the Magram centaurs next"] = "{npc:5395}: возьмите задание «{quest:1366}». Следующие цели — кентавры из племени Маграм.",

	-- Step 47: Ghost Walker Post: The Corrupter
	-- {item:6442} Oracle Crystal · {npc:4498} Maurin Bonesplitter · {npc:5641} Takata Steelblade
	["If you already handed the {item:6442} to {npc:4498}, take his follow-up for {npc:5641} beside him."] = "Если {npc:4498} уже получил от вас предмет «{item:6442}», возьмите у него следующее задание. Рядом стоит его адресат — {npc:5641}.",

	-- Step 48: Kodo Graveyard: Bone Collector
	-- {area:596} Kodo Graveyard · {object:176751} Kodo Bones
	["South-west to the {area:596}: pick up ten {object:176751} from the skeletons (leave the glowing Kodo Skulls alone)."] = "Идите на юго-запад. Цель — {area:596}. Соберите со скелетов 10 объектов «{object:176751}». Светящиеся черепа кодо не трогайте.",
	-- {object:176751} Kodo Bones
	["{object:176751} on the ground"] = "{object:176751} — на земле.",

	-- Step 49: Kodo Graveyard: Kodo Roundup
	-- {npc:4702} Ancient Kodo · {npc:11596} Smeed Scrabblescrew · {item:13892} Kodo Kombobulator · {npc:11521} Kodo Apparition
	-- plural, as words: Carrion Horrors = {npc:4695} Carrion Horror
	["Tame an Aged, Dying or {npc:4702} along the graveyard's northern edge (away from the level 35-37 Carrion Horrors further south) with {npc:11596}'s {item:13892} and walk the tamed kodo back to {npc:11596}. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a {npc:11521} (37-38) that hits hard."] = "На северном краю кладбища найдите цель: подойдёт престарелый, умирающий или {npc:4702}. Держитесь подальше от падальщиков-ужасов 35–37-го уровня южнее. Приручите кодо устройством «{item:13892}», которое дал {npc:11596}, и отведите его обратно в лагерь, где ждёт {npc:11596}. Там поговорите с кодо: его засчитают, и вы сможете приручить следующего. Всего нужно пять кодо, по одному за раз. Осторожно: не трогайте черепа кодо на земле. Если открыть череп, появится {npc:11521} (37–38), которая сильно бьёт.",
	-- {npc:4702} Ancient Kodo
	["on an Aged, Dying or {npc:4702} at the graveyard's northern edge; don't kill it"] = "Цель на северном краю кладбища — престарелый, умирающий или {npc:4702}. Не убивайте его.",
	-- {npc:11596} Smeed Scrabblescrew
	["talk to each tamed kodo at {npc:11596}'s camp (5 kodos, one at a time)"] = "поговорите с каждым приручённым кодо в лагере, где стоит {npc:11596} (5 кодо, приводите по одному)",

	-- Step 51: Kormek's Hut
	-- {npc:11438} Bibbly F'utzbuckle · {area:2407} Kormek's Hut
	["Short walk north-east to {npc:11438} at {area:2407}."] = "Пройдите немного на северо-восток. Ориентир — {area:2407}, там вас ждёт {npc:11438}.",

	-- Step 52: Bodyguard for Hire
	-- {npc:11625} Cork Gizelton · {zone:1443} Desolace · {quest:5821} Bodyguard for Hire · {area:2407} Kormek's Hut · {area:609} Kolkar Village · {area:2617} Scrabblescrew's Camp
	["{npc:11625}'s caravan makes a roughly hour-long loop through {zone:1443} and offers {quest:5821} only while paused at its northern camp (just west of {area:2407} around 60.3,38.2) before heading south past {area:609} to {area:2617}. Join the escort if the caravan is waiting there; otherwise skip this escort rather than waiting for the next loop."] = "{npc:11625} ведёт караван по зоне «{zone:1443}». Полный круг занимает около часа. Задание «{quest:5821}» доступно только на стоянке в северном лагере (около 60.3,38.2, чуть западнее точки «{area:2407}»). Затем караван идёт на юг мимо точки «{area:609}»; его цель — {area:2617}. Если караван стоит в северном лагере, возьмитесь за сопровождение. Если нет, пропустите задание и не ждите следующего круга.",

	-- Step 53: Valley of Spears
	-- {area:596} Kodo Graveyard · {area:607} Valley of Spears · {quest:93225} Carved Centaur Totems · {npc:5402} Khan Hratha
	-- plural, as words: Maraudine Wranglers = {npc:4655} Maraudine Wrangler · Centaur Ears = {item:6067} Centaur Ear · Rock Worms = {npc:11788} Rock Worm
	["West past the {area:596}, work the Maraudine Wranglers and Scouts (36-38) strictly along the eastern edge of the {area:607} (34.5,56.7 to 35.3,53.6) for {quest:93225} and Centaur Ears, well clear of the dense deeper camps, {npc:5402} and the Rock Worms (41-42, elite) further north-west."] = "Идите на запад. По пути — {area:596}, а ваша цель — {area:607}. Для задания «{quest:93225}» и ушей кентавров убивайте погонщиков и разведчиков из племени Мародин (36–38) строго вдоль восточного края долины, от 34.5,56.7 до 35.3,53.6. Держитесь подальше от плотно населённых лагерей в глубине, а также от угроз дальше на северо-западе: там {npc:5402} и скальные черви (41–42, элита).",
	-- {item:254432} Carved Centaur Totem
	["{item:254432}, eastern edge Wranglers & Scouts"] = "{item:254432} — с погонщиков и разведчиков на восточном краю.",
	-- {item:6067} Centaur Ear
	["{item:6067}, eastern edge Wranglers & Scouts"] = "{item:6067} — с погонщиков и разведчиков на восточном краю.",

	-- Step 54: Ghost Walker Post
	-- {area:597} Ghost Walker Post
	["Back east to {area:597} to hand in the ears and totems before hearthing to Shadowprey."] = "Возвращайтесь на восток. Ваша остановка — {area:597}. Сдайте уши и тотемы, затем используйте камень возвращения, чтобы попасть в деревню Ночных Охотников.",

	-- Step 55: Thunder Bluff
	-- {area:2408} Shadowprey Village · {area:1638} Thunder Bluff · {npc:4926} Krog · {object:20992} Black Shield · {npc:4943} Mosarn · {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {area:1639} Elder Rise
	["Hearth back to {area:2408} (bound on your arrival here) and fly to {area:1638} for {npc:4926}'s {object:20992} turn-in ({npc:4943} stands on the lower rise), {npc:3441} on {area:1641} and Druid training on {area:1639}."] = "Используйте камень возвращения: при первом посещении вы привязали его к точке «{area:2408}». Затем летите в город {area:1638}. Сдайте задание на {object:20992}, которое дал {npc:4926}: на нижнем уступе стоит {npc:4943}. Далее вас ждёт {npc:3441}, место — {area:1641}. Друидам стоит обучиться навыкам, место — {area:1639}.",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "Распорядитель полетов: {area:2408}",
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1205} Deadmire · {zone:1445} Dustwallow Marsh
	["{npc:3441}, {area:1641}: {quest:1205} in {zone:1445}, killed on 40-50/03"] = "{npc:3441}, {area:1641}: возьмите задание «{quest:1205}». Цель вы убьёте в зоне «{zone:1445}» в разделе 40-50/03.",

	-- Step 56: Melor Stonehoof: Frostmaw
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1136} Frostmaw · {area:1683} Growless Cave · {zone:1416} Alterac Mountains
	["{npc:3441} on {area:1641} also offers {quest:1136}, killed inside {area:1683} in {zone:1416} in the next guide."] = "{npc:3441} также даёт задание «{quest:1136}», место — {area:1641}. В следующем гайде вы убьёте цель внутри пещеры, обозначенной как {area:1683}, в зоне «{zone:1416}».",
	-- {npc:3441} Melor Stonehoof · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441}: {quest:1136}, in {zone:1416} next guide"] = "{npc:3441}: возьмите задание «{quest:1136}» для зоны «{zone:1416}» в следующем гайде.",

	-- Step 57: Crossroads
	["Crossroads"] = "Перекресток",
	-- {zone:1456} Thunder Bluff · {npc:3428} Korran
	["Fly east from {zone:1456} to the Crossroads: {npc:3428} stands beside the flight master."] = "Точка вылета — {zone:1456}. Летите на восток в Перекресток. Рядом с распорядителем полетов стоит {npc:3428}.",
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["for {npc:4485} in {zone:1454}, next"] = "Далее: вас ждёт {npc:4485} в городе {zone:1454}.",

	-- Step 58: Fly to Ratchet for Fray Island
	-- {area:392} Ratchet · {area:720} Fray Island
	["Fly to {area:392} for {area:720}"] = "Перелёт: {area:392}. Затем — {area:720}.",
	-- {area:392} Ratchet · {area:720} Fray Island · {spell:2458} Berserker Stance
	["Fly to {area:392} for {area:720} and {spell:2458}."] = "Пункт перелёта — {area:392}. Затем ваша цель — {area:720}, где вы получите способность «{spell:2458}».",

	-- Step 59: Ratchet
	-- {area:392} Ratchet · {npc:3446} Mebok Mizzyrix
	["Fly to {area:392}: {npc:3446} stands below Gazlowe's house towards the docks."] = "Пункт перелёта — {area:392}. Ниже дома Газлоу, со стороны причалов, стоит {npc:3446}.",

	-- Step 60: The Affray
	-- {area:392} Ratchet · {area:720} Fray Island · {npc:6236} Klannoc Macleod · {npc:6238} Big Will
	["Head south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "Отправная точка — {area:392}. Идите на юг вдоль берега. Ваша цель — {area:720}. У арены стоит {npc:6236}. Встаньте на решётку, чтобы начать бой. Противники выходят по одному, а за ними — {npc:6238} (33).",

	-- Step 61: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Летите сюда: {area:1637}",
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}."] = "Летите в город {area:1637}.",

	-- Step 62: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor
	["{npc:4485} stands in the {object:172958}."] = "{npc:4485} стоит здесь: {object:172958}.",

	-- Step 63: Nogg
	-- {npc:3412} Nogg · {object:172958} Valley of Honor · {npc:4485} Belgrom Rockmaul · {quest:2841} Rig Wars · {area:133} Gnomeregan
	["{npc:3412}'s workshop is in the {object:172958} beside {npc:4485}: hand in {quest:2841} if you ran {area:133}."] = "{npc:3412} работает в мастерской в районе «{object:172958}», рядом стоит {npc:4485}. Если вы прошли подземелье «{area:133}», сдайте задание «{quest:2841}».",

	-- Step 64: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "Учителя: {zone:1454}",
	-- {zone:1458} Undercity
	["Train while you are in the city; everyone else trains in the {zone:1458}, next."] = "Пока вы в городе, обучитесь навыкам. Все остальные смогут обучиться на следующей остановке — {zone:1458}.",
	-- {object:3202} Grom'gol
	["The next guide takes the {object:3202} zeppelin from the tower outside the main gate."] = "Следующий гайд начинается с перелёта на дирижабле. Башня — за главными воротами, пункт назначения — {object:3202}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north along the coast to {area:392}'s flight master."] = "Обратно на север вдоль побережья к распорядителю полетов: {area:392}.",
	-- ["Back to {area:1637}"] = "Назад: {area:1637}",
	-- ["Crossroads flight master"] = "Распорядитель полетов на Перекрестке",
	-- ["Darkfang spiders"] = "Пауки-темножвалы",
	-- ["Drywallow Crocolisks"] = "Кроколиски-грязекупы",
	-- ["East along the road to {area:597}; {npc:5412} stands beside {npc:5395}."] = "Идите на восток по дороге сюда: {area:597}; {npc:5412} стоит рядом с NPC {npc:5395}.",
	-- ["Fly to {area:2408} from the flight master you are next to: {area:392}'s, or Brackenwall's if you had no errand in {area:392}."] = "Летите сюда: {area:2408}, от ближайшего распорядителя полетов: {area:392} или Гиблотопь, если в месте {area:392} у вас не было дел.",
	-- ["Fly to {area:392}"] = "Летите сюда: {area:392}",
	-- ["For {npc:2519} at {object:3202}, in the next guide"] = "Для персонажа {npc:2519} ({object:3202}), в следующем руководстве",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} and {npc:4926} in the village."] = "Возвращайтесь с головой на запад в Гиблотопь: {npc:4503} стоит на южном краю деревни, у въезда, {npc:4791} и {npc:4926} – в деревне.",
	-- ["Head back west to Brackenwall with the head: {npc:4503} stands at the south edge of the village where the road comes in, {npc:4791} in the village."] = "Возвращайтесь с головой на запад в Гиблотопь: {npc:4503} стоит на южном краю деревни, у въезда, {npc:4791} – в деревне.",
	-- ["Head east back to the {area:497}."] = "Возвращайтесь на восток сюда: {area:497}.",
	-- ["Head north to {area:502}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it."] = "Идите на север сюда: {area:502}. Вонючка стоит у подножия холма; охраняйте его, пока он собирает листья чуть к югу.",
	-- ["Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely.\nThe Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes. Work its outer edge, where the Spiders and Recluses (35-37) stand: the Lurkers and Silkspinners (37-39) deeper in are two or three over you.\nCareful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting.\nCareful: Stealthed spiders in the same area will attack you on sight.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Возвращайтесь на запад через болото. Скрытни-темножвалы (36-37) и плюющиеся ядом (37-38) на гребнях к северу от Гиблотопи роняют ядовитые железы. Тераморские секретные агенты (35-36) крадутся по тем же лесам: они в незаметности, так что смотрите внимательно.\nПауки Мглистой пещеры кишат у входа в пещеру к северо-западу от Гиблотопи; глаза падают со всех видов. Действуйте по внешнему краю, где стоят пауки и затворники (35-37): паучата и шелкопряды (37-39) глубже на два-три уровня выше вас.\nОсторожно: скрытни-темножвалы (36-37 уровня) вне боя используют Незаметность, а в бою применяют яд.\nОсторожно: пауки в незаметности в этой же местности нападают, едва заметив вас.\nОсторожно: паучата Мглистой пещеры передвигаются незаметно и в бою применяют яд. Пауки стоят плотно, поэтому лишние враги часто присоединяются; выманивание одиночных целей с внешнего края уменьшает их число.",
	-- ["Hearth to Shadowprey: your hearthstone is still bound there."] = "Используйте Камень возвращения в Деревню Ночных Охотников: он все еще привязан там.",
	-- ["Hearth to {area:392}"] = "Камень возвращения: {area:392}",
	-- ["Kodo bones and ghosts"] = "Кости кодо и призраки",
	-- ["Maraudine totems"] = "Тотемы Мародин",
	-- ["North to the goblin camp on the west side of the {area:596}."] = "На север к лагерю гоблинов в западной части места {area:596}.",
	-- ["North up the road to {area:599}. Clear the middle of the largest building, then use the {item:14523} on the red {object:176581} there. A {npc:11876} (37) comes out: kill it for the {item:13542}. The Burning Blade around it are well under you now."] = "Идите на север по дороге сюда: {area:599}. Зачистите середину самого большого здания, затем используйте {item:14523} на красном объекте {object:176581}. Появится {npc:11876} (37): убейте его ради предмета {item:13542}. Пылающий Клинок вокруг теперь намного ниже вас.",
	-- ["North-west to the goblin camp on the west side of the {area:596}, back past {area:602}: keep west of the Magram's village."] = "На северо-запад к лагерю гоблинов в западной части места {area:596}, обратно мимо места {area:602}: держитесь западнее деревни Маграм.",
	-- ["Pick up the kodo bones scattered across the graveyard, and use the {item:15848} among the bones: the ghosts it draws drop the ghost-o-plasm."] = "Собирайте кости кодо по всему кладбищу и используйте предмет {item:15848} среди костей: с призванных призраков падает призракоплазма.",
	-- ["Ride back west to Brackenwall with the head."] = "Возвращайтесь с головой на запад в Гиблотопь.",
	-- ["Ride east to {area:602}. Use the Rod of Banishing by each demon portal to close six of them."] = "Езжайте на восток сюда: {area:602}. Используйте жезл изгнания у порталов демонов, чтобы закрыть шесть из них.",
	-- ["Ride north from the coven to {npc:5412} at {area:597}."] = "Езжайте на север от ковена к персонажу {npc:5412} ({area:597}).",
	-- ["Ride north up the road to the hut by the road north of the graveyard."] = "Езжайте на север по дороге к хижине у дороги к северу от кладбища.",
	-- ["Ride north-east to the {area:607}. {npc:12277} is held in the Maraudine centaur camp; free her and escort her out east of the valley."] = "Езжайте на северо-восток сюда: {area:607}. {npc:12277} в плену в лагере кентавров Мародин; освободите ее и выведите на восток из долины.",
	-- ["Ride on south-west to Shadowprey."] = "Езжайте дальше на юго-запад к Деревне Ночных Охотников.",
	-- ["Ride south from {area:2405} into the {area:607}. The Maraudine Scouts, Wranglers, Maulers, Windchasers and Marauders (36-39) drop the {quest:93225}."] = "Езжайте на юг от места {area:2405} сюда: {area:607}. С разведчиков, пастухов, извергов, ветроловок и мародеров из племени Мародин (36-39) падают тотемы ({quest:93225}).",
	-- ["Ride west back across the marsh. The Darkfang Venomspitters on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely."] = "Возвращайтесь на запад через болото. С ядоплюев-темножвалов на холмах к северу от Гиблотопи падают ядовитые железы. Тераморские секретные агенты (35-36) крадутся в тех же лесах: они незаметны, смотрите внимательно.",
	-- ["Ride west to {npc:11863}'s tower at {area:2405} on the north-west coast."] = "Езжайте на запад к башне ({npc:11863}, {area:2405}) на северо-западном побережье.",
	-- ["Slitherblade coast"] = "Берег Скользящего Плавника",
	-- ["South down the coast to Shadowprey: {npc:11624} takes the box and sends you to {area:602} with it; {npc:12340} takes the naga."] = "Идите на юг по побережью в Деревню Ночных Охотников: {npc:11624} берет шкатулку и отправляет вас с ней сюда: {area:602}; {npc:12340} принимает наг.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer."] = "На юго-восток от поместья к месту {area:513}: {object:20925} лежит на морском дне у причалов на восточной стороне острова. Подплывайте и уплывайте, держитесь подальше от пирсов и городка: стражники Терамора 53-57 уровня, а после смерти здесь придется долго бежать обратно от целителя душ.",
	-- ["South-east from the manor to {area:513}: the {object:20925} lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out."] = "На юго-восток от поместья к месту {area:513}: {object:20925} лежит на морском дне у причалов на восточной стороне острова. Подплывайте и уплывайте, держитесь подальше от пирсов и городка: стражники Терамора 53-57 уровня, а после смерти здесь придется долго бежать обратно от целителя душ. Вокруг причалов в воде кружат молодые черные крепкозубы (40-41): хватайте сундучок и сразу уплывайте.",
	-- ["South-east of the coven, the bone fields of the {area:2657}, where Undead Ravagers roam, at {zone:1443}'s southern edge: keep south of the Magram's village on the way. Use the {item:15848} at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.\nCareful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them."] = "К юго-востоку от ковена – костяные поля ({area:2657}), где бродят опустошители-отрекшиеся, на южном краю зоны {zone:1443}: по пути держитесь южнее деревни Маграм. Используйте {item:15848} у стрелки, чтобы приманить призраков Маграми (38-39): они приходят толпой, так что сражайтесь спиной к краю долины. С них падает эктоплазма.\nОсторожно: некроханы и трупоеды Маграм (45, элита) ходят по костяным полям чуть западнее стрелки, намного выше вас: используйте ящик у стрелки, на восточной стороне долины, и уводите призраков от них.",
	-- ["The Burning Blade hold the fortress north-west of {area:2407}. Use the {item:14523} on the {npc:11876} in the fortress to get the {item:13542}."] = "Культисты (Пылающий Клинок) занимают крепость к северо-западу от места {area:2407}. Примените предмет {item:14523} на персонаже {npc:11876} в крепости, чтобы получить {item:13542}.",
	-- ["The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes."] = "Пауки Мглистой пещеры кишат у входа в пещеру к северо-западу от Гиблотопи; глаза падают со всех видов.",
	-- ["The Mirefin murlocs crowd the coast east and north-east of {area:502}; every kind drops heads."] = "Мурлоки племени Болотного Плавника толпятся на побережье к востоку и северо-востоку от места {area:502}; головы падают со всех видов.",
	-- ["The Slitherblade naga hold the coast north of {area:2405}, up to {area:598}. {npc:12369} guards the {quest:6027} at the far northern tip."] = "Наги клана Скользящего Плавника занимают берег к северу от места {area:2405}, до места {area:598}. {npc:12369} охраняет книгу ({quest:6027}) на северной оконечности.",
	-- ["The next guide takes you back to {zone:1434}."] = "Следующее руководство вернет вас сюда: {zone:1434}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["The {zone:1454} and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in {zone:1445}."] = "Остановки в месте {zone:1454} и на Перекрестке – по пути для игроков из предыдущего гайда; если открыть гайд без его заданий в журнале, он начинается в зоне {zone:1445}.",
	-- ["Underwater"] = "Под водой",
	-- ["West from the fortress to the coast at {area:598}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range."] = "Идите на запад от крепости к побережью ({area:598}): мирмидоны, наги и колдуньи из клана Скользящего Плавника занимают пляж. Выманивайте по одному; морские ведьмы и оракулы (34-36) атакуют издалека.",
	-- ["West of the post, the Maraudine centaurs hold the {area:607}; every Maraudine can drop a {item:254432} and an ear for {npc:5395}'s {quest:1366}. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.\nCareful: {npc:5402} and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow."] = "К западу от лагеря кентавры Мародин занимают это место: {area:607}; с любого Мародин может выпасть {item:254432} и ухо для задания {quest:1366} (дает {npc:5395}). Держитесь разведчиков и укротителей (36-38) у восточного края долины; громилы и ловцы ветра (38-39) чуть дальше – до двух уровней выше вас на 37-м: выманивайте по одному.\nОсторожно: {npc:5402} и каменные черви (41-42, элита) занимают северо-западный конец долины вместе со стражами и мародерами хана (39-40), а в деревне Маграм на юго-востоке есть некроманты (42-43): держитесь восточнее стрелки.",
	-- ["West to Shadowprey."] = "На запад к Деревне Ночных Охотников.",
	-- ["Zeppelin to {zone:1454}"] = "Дирижабль: {zone:1454}",
	-- ["grind on {npc:4341}"] = "убивайте: {npc:4341}",
	-- ["{area:496}: kill these as you meet them"] = "{area:496}: убивайте их по пути",
	-- ["{item:14523}, on the {object:176581}"] = "{item:14523}, на объекте {object:176581}",
	-- ["{npc:11624} and {npc:12340} stand in the village."] = "{npc:11624} и {npc:12340} стоят в деревне.",
	-- ["{npc:11624}: the {quest:5381}, at {area:599} later on this visit"] = "{npc:11624}: «{quest:5381}», в месте {area:599} позже в этот визит",
	-- ["{npc:11626}'s caravan stops on the road at the edge of {area:602}. Escort it east past the coven; demons attack it twice."] = "Караван ({npc:11626}) останавливается на дороге у края места {area:602}. Сопроводите его на восток мимо ковена; демоны нападут дважды.",
	-- ["{npc:12277} is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} в плену в лагере Мародин в западном конце долины; освободите ее и выведите на восток из долины.\nОсторожно: во время сопровождения нападают шесть кентавров, и заранее их не зачистить: они появляются только во время сопровождения и нападают вместе. В записях игроков 14 из 30 взявших его проваливали хотя бы раз. Возьмите друга или пропустите, если вы один. Зачистка обычных кентавров на пути перед началом помогает.",
	-- ["{npc:12340}: the Slitherblade of Sar'theris Strand, on the way back from {area:599}"] = "{npc:12340}: Скользящие Плавники с Берега Сар'терис, на обратном пути из места {area:599}",
	-- ["{npc:3391}: for {npc:4631} in {area:35}, on the first {area:35} stop of 40-50"] = "{npc:3391}: для персонажа {npc:4631} ({area:35}), при первом заходе сюда ({area:35}) в руководстве 40-50",
	-- ["{npc:3446} stands below Gazlowe's house by the flight master, towards the docks."] = "{npc:3446} стоит под домом Газлоу, у распорядителя полетов, ближе к причалам.",
	-- ["{npc:4983} waits in the {area:2302} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out."] = "{npc:4983} ждет здесь: {area:2302}, к востоку от деревни. Следуйте за ним к Риту и не дайте ему погибнуть в завязавшемся бою.",
	-- ["{npc:5395} and {npc:5412} stand in the post just west of {npc:11596}'s camp."] = "{npc:5395} и {npc:5412} стоят в лагере чуть к западу от лагеря {npc:11596}.",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine"] = "{npc:5395}: его задание {quest:1366}, с тех же кентавров Мародин",
	-- ["{npc:5395}: his {quest:1366}, from the same Maraudine as Gurda's totems"] = "{npc:5395}: его задание {quest:1366}, с тех же кентавров Мародин, что и тотемы для Гурды",
	-- ["{npc:6019}: the ghost-o-plasm, after {area:602} at the end of this visit"] = "{npc:6019}: эктоплазма, после места {area:602} в конце этого визита",
	-- ["{npc:6791}: the last guide binds here, so this usually ticks at once"] = "{npc:6791}: предыдущий гайд привязывает вас здесь, так что это обычно отмечается сразу",
	-- ["{zone:1443}'s last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36."] = "Последние задания в зоне {zone:1443} 36-39 уровня. Все еще ниже 36 после сдачи заданий в Гиблотопи? Ближайшие по уровню – кроколиски-грязекупы (35-36) вдоль реки к востоку от деревни: убивайте их до 36 уровня.",
	-- ["{zone:1454} flight master"] = "Распорядитель полетов: {zone:1454}",
	-- ["{zone:1456} flight master"] = "Распорядитель полетов: {zone:1456}",
}
