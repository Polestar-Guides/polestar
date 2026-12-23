-- Russian (ruRU): the guide forever/50-60/mount-hyjal (forever/50-60/mount-hyjal.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1451} Silithus
	["About 100 quests in Forever's new endgame zone, 57 to 59, then on to {zone:1451}."] = "Около 100 заданий в новой зоне Forever для последних уровней, с 57 по 59, затем дальше: {zone:1451}.",

	-- Step 1: Everlook
	-- {area:616} Mount Hyjal · {zone:1452} Winterspring · {area:2256} Darkwhisper Gorge · {area:2255} Everlook · {npc:11118} Innkeeper Vizzie · {npc:256222} Ketharas · {area:493} Moonglade
	["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}, reached through {area:2256}. Fly to {area:2255} (both routes end here) and bind your Hearthstone at {npc:11118} — partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}."] = "Новое в Forever: гайд составлен по опыту игроков, прошедших зону {area:616}. Если в шаге ошибка, напишите в Discord или на GitHub Polestar и укажите шаг.\n{area:616} находится к югу от зоны {zone:1452}. Туда ведёт проход {area:2256}. Летите в город {area:2255} (здесь заканчиваются оба маршрута). Привяжите камень возвращения у хозяйки таверны — это {npc:11118}. Позже по гайду {npc:256222} отправит вас в зону {area:493}, а путь туда начинается в городе {area:2255}.",

	-- Step 2: Shroud of the Winter Wilds
	-- {area:2256} Darkwhisper Gorge · {quest:92859} Shroud of the Winter Wilds · {npc:11188} Evie Whirlbrew · {area:2255} Everlook · {zone:1452} Winterspring · {area:616} Mount Hyjal
	["{area:2256} is lined with level 57-61 elite demons. Take {quest:92859} from {npc:11188} in {area:2255} — it rewards three Potions of Winterspring Shrouding, which shrink enemies' detection range in {zone:1452} while mounted so you can cross into {area:616} safely (skip this step if you plan to stealth or take a summon)."] = "Вдоль прохода {area:2256} стоят элитные демоны 57–61-го уровня. В городе {area:2255} вас ждёт {npc:11188}. Возьмите задание {quest:92859}. Награда — три маскирующих зелья Зимних Ключей. Пока вы едете верхом по зоне {zone:1452}, под действием зелья враги замечают вас с меньшего расстояния. Так вы безопасно попадёте в зону {area:616}. Пропустите этот шаг, если пойдёте в незаметности или вас призовут.",

	-- Step 3: Chimaera Fur and Owl Feathers
	["Chimaera Fur and Owl Feathers"] = "Мех химер и совиные перья",
	-- {item:281241} Chillwind Chimaera Fur · {area:2255} Everlook
	-- plural, as words: Chillwind Chimaeras = {npc:7448} Chillwind Chimaera · Winterspring Owl Feathers = {item:281242} Winterspring Owl Feather · Winterspring Owls = {npc:7455} Winterspring Owl
	["Collect five {item:281241} from Chillwind Chimaeras around {area:2255} and five Winterspring Owl Feathers from Winterspring Owls just west of town."] = "Добудьте 5 шт. {item:281241} с хладнокрылых химер в окрестностях города {area:2255} и пять перьев сов Зимних Ключей с сов Зимних Ключей чуть западнее города.",

	-- Step 4: Evie Whirlbrew: Shroud of the Winter Wilds
	-- {npc:11188} Evie Whirlbrew · {area:2255} Everlook · {area:2256} Darkwhisper Gorge
	["Hand the fur and feathers to {npc:11188} in {area:2255} for three Potions of Winterspring Shrouding. Save them for the mouth of {area:2256} next."] = "В городе {area:2255} вас ждёт {npc:11188}. Отдайте мех и перья в обмен на три маскирующих зелья Зимних Ключей. Приберегите их до входа в проход {area:2256}.",
	-- {npc:11188} Evie Whirlbrew · {item:281234} Potion of Winterspring Shrouding
	["{npc:11188}: rewards 3x {item:281234} (281234)"] = "{npc:11188}: награда — 3 шт. {item:281234} (281234)",

	-- Step 5: Ride to Darkwhisper Gorge
	-- {area:2256} Darkwhisper Gorge
	["Ride to {area:2256}"] = "Верхом к проходу {area:2256}",
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["Ride south down the road through {area:2249} to the mouth of {area:2256}. Frostmaul Giants and Preservers (59-60, elite) flank the road through {area:2249}: stay on the road and keep moving."] = "Езжайте на юг по дороге через проход {area:2249} до входа в проход {area:2256}. В проходе {area:2249} по обеим сторонам дороги стоят великаны и хранители из племени Ледяного Молота (элита, уровни 59–60). Не сворачивайте и не останавливайтесь.",
	-- {area:2249} Frostwhisper Gorge
	["The road through {area:2249}"] = "Дорога через проход {area:2249}",
	-- {area:2256} Darkwhisper Gorge
	["The mouth of {area:2256}"] = "Вход в проход {area:2256}",

	-- Step 6: Winterspring Shroud
	-- {area:2256} Darkwhisper Gorge · {zone:1452} Winterspring
	["Best timed right here at the mouth of {area:2256}: the shroud lasts 10 minutes in {zone:1452} and works while mounted, shrinking enemies' detection range rather than giving full invisibility. Dismiss your pet first (pets do not get the shroud and will pull the elites), and still steer clear of patrols."] = "Лучше всего выпить зелье здесь, у входа в проход {area:2256}. Покров действует 10 минут в зоне {zone:1452} и работает верхом. Он не даёт полной невидимости: враги просто замечают вас с меньшего расстояния. Сначала отзовите питомца: покров на него не действует, и он привлечёт элитных врагов. Даже под покровом объезжайте патрули.",

	-- Step 7: Into Mount Hyjal
	-- {area:616} Mount Hyjal
	["Into {area:616}"] = "Вход в зону {area:616}",
	-- {area:2256} Darkwhisper Gorge · {npc:10201} Lady Hederine · {spell:1310655} Winterspring Shroud · {area:616} Mount Hyjal · {npc:11188} Evie Whirlbrew · {area:2255} Everlook · {quest:92859} Shroud of the Winter Wilds
	-- plural, as words: Hederine Slayers = {npc:7463} Hederine Slayer
	["Careful: Hederine Slayers, Initiates and Manastalkers (57-58, elite) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. With {spell:1310655} active (or stealth), follow the arrows' line straight through the western tunnel into {area:616} and give patrols room. If you already spent all three potions, {npc:11188} in {area:2255} offers a repeatable turn-in of {quest:92859} for more."] = "Осторожно: в проходе {area:2256} от входа до границы зоны стоят душегубы, посвящённые и охотники за маной из племени Хедерина (элита, уровни 57–58), а на восточной стороне — {npc:10201} (61). Пока действует {spell:1310655} или незаметность, двигайтесь прямо по стрелкам через западный туннель в зону {area:616}. Держитесь подальше от патрулей. Если все три зелья уже потрачены, вернитесь в город {area:2255}: там {npc:11188} снова предложит задание {quest:92859}, за которое можно получить ещё зелья.",
	["Turn west here"] = "Здесь поверните на запад",

	-- Step 8: The road in
	["The road in"] = "Дорога у входа",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["{npc:266803} (Alliance) and {npc:266802} (Horde) wait together by the road a little inside the zone."] = "Вскоре после входа в зону вы увидите у дороги двух NPC: {npc:266803} (Альянс) и {npc:266802} (Орда). Они стоят рядом.",
	-- {quest:96833} Venom Maws · {npc:256222} Ketharas
	["{quest:96833}: for {npc:256222}, the hermit"] = "{quest:96833}: задание принимает отшельник {npc:256222}",
	-- {quest:96830} Farsight Guided · {npc:244512} Ortak Lomgok · {area:16848} Elderwild
	["{quest:96830}: for {npc:244512} in {area:16848}, later in this guide; keep it"] = "{quest:96830}: оставьте в журнале. Позже по гайду в зоне {area:16848} его примет {npc:244512}",

	-- Step 9: Pick up the loose cog
	["Pick up the loose cog"] = "Подберите выпавшую шестерёнку",
	-- {npc:256222} Ketharas
	["The cog lies by the path south-west of the camp, on your way to {npc:256222}."] = "Шестерёнка лежит у тропы к юго-западу от лагеря, по пути к отшельнику ({npc:256222}).",

	-- Step 10: Ketharas
	-- {npc:256222} Ketharas
	["{npc:256222}, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too."] = "Чуть дальше к юго-западу, в Обители отшельника, живёт {npc:256222}. Шестерёнку он тоже примет.",
	-- {quest:96796} Woods Workshop · {npc:249235} Kaylaena Springwhisper
	["{quest:96796}: for {npc:249235}, on the way"] = "{quest:96796}: по пути задание примет {npc:249235}",

	-- Step 11: Seeds and owl eggs
	["Seeds and owl eggs"] = "Семена и совиные яйца",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards {npc:266803} and {npc:266802}."] = "Семена и совиные яйца лежат на склонах между Обителью отшельника и дорогой, по которой вы пришли. Ищите их, поднимаясь на северо-восток, туда, где стоят {npc:266803} и {npc:266802}.",

	-- Step 13: Kaylaena Springwhisper's workshop
	-- {npc:249235} Kaylaena Springwhisper
	["{npc:249235}'s workshop"] = "Мастерская: {npc:249235}",
	-- {npc:249235} Kaylaena Springwhisper · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	["North-west over the shrub field to {npc:249235}'s workshop on the slope above it. {quest:91923}, an elite (level 57), patrols the field, and {npc:248709}, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to {npc:249235}."] = "Езжайте на северо-запад через поле кустарников к мастерской на склоне над полем. Там вас ждёт {npc:249235}. По полю бродит {quest:91923} (элита, уровень 57), а в центре стоит {npc:248709} (элитный древень, уровень 56). Держитесь подальше от обоих. Вокруг самой мастерской рыщет Гансурок, элитная химера 61-го уровня. Прежде чем подъехать туда, где стоит {npc:249235}, посмотрите, где он.",
	-- {quest:92008} Premiere Parts · {npc:228216} Nami · {area:2255} Everlook · {area:493} Moonglade
	["{quest:92008}: for {npc:228216} in {area:2255}; you go there from {area:493} at the end of this guide"] = "{quest:92008}: задание принимает {npc:228216} в городе {area:2255}. Вы отправитесь туда из зоны {area:493} в конце гайда",

	-- Step 14: The ancients' outpost
	["The ancients' outpost"] = "Застава древней",
	-- {npc:248395} Tainted Shrubbery · {item:247892} Verdant Leaves · {npc:248367} Hyacinth · {quest:91755} Leaves to Ligatures · {npc:249235} Kaylaena Springwhisper · {npc:260626} Bluebell · {npc:265586} Thylaen · {npc:248366} Fraxinus
	["South down the west side of the shrub field to the ancients' outpost. Leave the {npc:248395} for now: their {item:247892} drop only once {npc:248367}'s {quest:91755} is in your log, and the guide brings you back to the shrub field for the leaves and {npc:249235}'s kills together. {npc:260626}, the flight mistress, waits by the outpost; {npc:248367} and {npc:265586} stand with the ancient {npc:248366}."] = "На юг вдоль западного края поля кустарника к заставе древних. Пока не трогайте {npc:248395}: {item:247892} с них падают только тогда, когда задание {quest:91755} от NPC {npc:248367} есть в журнале, а гайд еще вернет вас на поле за листьями и убийствами для NPC {npc:249235}. {npc:260626}, распорядительница полетов, ждет у заставы; {npc:248367} и {npc:265586} стоят рядом с древним {npc:248366}.",

	-- Step 15: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite (level 57) and patrols the shrub field: grouping up is advised."] = "{quest:91923} — элитный противник 57-го уровня. Он патрулирует поле кустарников. Лучше соберите группу.",

	-- Step 16: Soil and venison
	["Soil and venison"] = "Земля и оленина",
	-- {npc:256222} Ketharas · {npc:248709} Sunderbark
	-- plural, as words: Hyjal Stags = {npc:248041} Hyjal Stag
	["The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for {npc:256222}'s stew.\nCareful: {npc:248709} (56), an elite treant, walks the fields to the south-east around 60,78: give him room."] = "Незаражённая земля лежит на полях к югу и востоку от заставы. Там же пасутся хиджальские олени: их мясо нужно для похлёбки, которую готовит {npc:256222}.\nОсторожно: по полям к юго-востоку, около точки 60,78, бродит элитный древень {npc:248709} (56). Обходите его стороной.",

	-- Step 17: The three wrecks
	["The three wrecks"] = "Три разбитые машины",
	-- {npc:256222} Ketharas · {item:269944} Bag of Enchanted Seeds
	["The three wrecks {npc:256222} named lie at the east end of the fields: use the {item:269944} beside each, the catapult and the flying machine first, then the ballista a little north of them."] = "На восточном краю полей лежат три разбитые машины, о которых говорил {npc:256222}. Рядом с каждой используйте предмет {item:269944}: сначала у катапульты и летательной машины, затем у баллисты чуть севернее.",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266887} Ruined Catapult
	["{item:269944}: the {npc:266887}"] = "{item:269944}: {npc:266887}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266886} Ruined Flying Machine
	["{item:269944}: the {npc:266886}"] = "{item:269944}: {npc:266886}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:262036} Ruined Ballista
	["{item:269944}: the {npc:262036}"] = "{item:269944}: {npc:262036}",

	-- Step 18: The shrub field
	["The shrub field"] = "Поле кустарников",
	-- {npc:248395} Tainted Shrubbery · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	-- plural, as words: Scarlet Dart Tubers = {item:267289} Scarlet Dart Tuber
	["North into the shrub field: the {npc:248395} drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of {quest:91923} and {npc:248709}, the field's elites."] = "Идите на север, на поле кустарников. Листья выпадают с противников {npc:248395}, а клубни алой стрелы растут на открытых участках, в основном в западной половине поля. Обходите элитных противников: {quest:91923} и {npc:248709}.",

	-- Step 19: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite: grouping up is advised. He walks the shrub field."] = "{quest:91923} — элитный противник. Лучше соберите группу. Он бродит по полю кустарников.",

	-- Step 20: Ketharas
	["South-east back to the Hermit's Abode."] = "Вернитесь на юго-восток, в Обитель отшельника.",

	-- Step 21: Ketharas's shrine
	-- {npc:256222} Ketharas
	["{npc:256222}'s shrine"] = "Святилище отшельника ({npc:256222})",
	["The shrine is a pair of standing stones west of the Hermit's Abode."] = "Святилище — это два стоячих камня к западу от Обители отшельника.",

	-- Step 23: The ancients' outpost
	-- {npc:248366} Fraxinus
	["put the poultice on {npc:248366}"] = "Наложите припарку. Цель: {npc:248366}",

	-- Step 25: Fine Feathered Friend
	-- {quest:91923} Celastrus the Bitter · {npc:248366} Fraxinus · {quest:95766} Fine Feathered Friend · {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["With {quest:91923} handed in, {npc:248366} offers {quest:95766}: the {npc:257753} at {area:17050} takes it later in this guide."] = "После сдачи задания {quest:91923} вас ждёт {npc:248366} с заданием {quest:95766}. Позже по гайду в зоне {area:17050} его примет {npc:257753}.",

	-- Step 26: The Dying Ancients
	-- {npc:248709} Sunderbark
	["{npc:248709} is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised."] = "Вернитесь на восток: в центре поля кустарников стоит {npc:248709}, элитный осквернённый древень 56-го уровня. Лучше соберите группу.",

	-- Step 27: Sunderbark
	-- {npc:248709} Sunderbark
	["{npc:248709} is elite: grouping up is advised."] = "{npc:248709} — элитный противник. Лучше соберите группу.",
	["plant the seed in his remains"] = "Посадите семя в его останки",

	-- Step 29: The Curious Crow
	-- {npc:257753} Curious Crow
	["The {npc:257753}"] = "{npc:257753}",
	-- {area:17050} Felblood Scar · {npc:257753} Curious Crow
	["West of the outpost to {area:17050}: the {npc:257753} perches at its southern end."] = "Идите на запад от заставы. Ваша цель — {area:17050}. На южной оконечности шрама сидит {npc:257753}.",

	-- Step 30: Felflick
	-- {npc:263757} Felflick
	["North to {npc:263757}, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him."] = "Идите на север. Посреди шрама в клетке сидит демон {npc:263757}. Во время записи гайда его каждый раз находили в отмеченной точке, южнее места, указанного в данных задания.",

	-- Step 31: The Ashen camp
	["The Ashen camp"] = "Лагерь пепельных послушников",
	-- plural, as words: Ashen Acolytes = {npc:260422} Ashen Acolyte · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them."] = "На севере шрама разбили лагерь пепельные послушники. Записки есть не у всех: убив двенадцать послушников, продолжайте бить остальных, пока не соберёте все двенадцать записок.\nОсторожно: по шраму ползают пробудившиеся слизни из пепла Скверны (элита, 58-й уровень). Выманивайте послушников подальше от них.",

	-- Step 33: Fel-slime crystals
	["Fel-slime crystals"] = "Кристаллы слизи Скверны",
	-- {npc:263757} Felflick · {npc:257753} Curious Crow
	["The crystals grow in the scar west and south of {npc:263757}. The pristine one turned up at the scar's southern end, close to the {npc:257753}, at the spot marked."] = "Кристаллы растут в шраме к западу и югу от клетки, где сидит {npc:263757}. Нетронутый кристалл нашли на южной оконечности шрама, в отмеченной точке неподалёку от места, где сидит {npc:257753}.",

	-- Step 34: The Curious Crow
	["The Crow is just south of the pristine crystal."] = "Ворона сидит чуть южнее нетронутого кристалла.",

	-- Step 35: Slime ooze as you go
	["Slime ooze as you go"] = "Собирайте слизь по пути",
	-- plural, as words: Noxious Slimes = {npc:243509} Noxious Slime · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on.\nCareful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be."] = "Ядовитые слизни ползают по всей южной половине шрама. Слизь выпадает не из каждого, так что с этого момента убивайте всех, кто попадётся по пути.\nОсторожно: среди них ползают пробудившиеся слизни из пепла Скверны (элита, 58-й уровень). Не трогайте их.",

	-- Step 36: Prickly pinecones
	["Prickly pinecones"] = "Колючие сосновые шишки",
	-- {npc:257753} Curious Crow
	["The pinecones lie under the healthy trees on the scar's south-western rim, west of the {npc:257753}."] = "Шишки лежат под здоровыми деревьями на юго-западном краю шрама, западнее места, где сидит {npc:257753}.",

	-- Step 37: Velician
	-- {npc:278305} Velician
	["West across the slope from the pinecones: {npc:278305} waits alone."] = "От шишек идите по склону на запад. Там вас в одиночестве ждёт {npc:278305}.",

	-- Step 38: Finish the slime ooze
	["Finish the slime ooze"] = "Соберите оставшуюся слизь",
	-- {npc:257753} Curious Crow
	["The slimes are thickest in the scar's south-western corner, on your way back east to the {npc:257753}."] = "Больше всего слизней в юго-западном углу шрама. Это по пути обратно на восток, туда, где сидит {npc:257753}.",

	-- Step 41: The warlocks
	["The warlocks"] = "Чернокнижники",
	-- {npc:260440} Brashann Grimdark
	-- plural, as words: Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The three warlocks and {npc:260440} are in and around the Ashen camp at the north of the scar.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them."] = "Три чернокнижника и {npc:260440} находятся на севере шрама, в лагере пепельных послушников и вокруг него.\nОсторожно: по шраму ползают пробудившиеся слизни из пепла Скверны (элита, 58-й уровень). Держитесь от них подальше.",

	-- Step 42: The Ashen workstations: Slime Workstation
	["The Ashen workstations: Slime Workstation"] = "Столы пепельных послушников: стол для работы со слизью",
	-- {item:273323} Slimy Pinecone · {npc:263757} Felflick
	["All four workstations in the Ashen camp need a {item:273323} before you head back south to {npc:263757}."] = "Для каждого из четырёх столов в лагере пепельных послушников нужна {item:273323}. Обойдите все столы, прежде чем возвращаться на юг, где вас ждёт {npc:263757}.",
	["Slime Workstation"] = "Стол для работы со слизью",

	-- Step 43: The Ashen workstations: Alchemy Workstation
	["The Ashen workstations: Alchemy Workstation"] = "Столы пепельных послушников: алхимический стол",
	["Alchemy Workstation"] = "Алхимический стол",

	-- Step 44: The Ashen workstations: Disease Workstation
	["The Ashen workstations: Disease Workstation"] = "Столы пепельных послушников: стол для изучения болезней",
	["Disease Workstation"] = "Стол для изучения болезней",

	-- Step 45: The Ashen workstations: Vessel Workstation
	["The Ashen workstations: Vessel Workstation"] = "Столы пепельных послушников: стол для работы с сосудами",
	["Vessel Workstation"] = "Стол для работы с сосудами",

	-- Step 47: The bone pile
	["The bone pile"] = "Груда костей",
	-- {npc:264306} Awakened Fel Ash Slime
	["Handing the quest in at the pile wakes the {npc:264306}, a level 58 elite that hits hard."] = "Когда вы сдадите задание у груды костей, проснётся {npc:264306}. Это элитный противник 58-го уровня, который сильно бьёт.",

	-- Step 48: Amalgamated Marrow
	-- {npc:264306} Awakened Fel Ash Slime
	["The bone pile wakes the {npc:264306}, an elite (level 58) that hits hard: grouping up is advised."] = "У груды костей проснётся {npc:264306}. Это элитный противник 58-го уровня, который сильно бьёт. Лучше соберите группу.",

	-- Step 49: Felflick
	-- {npc:263757} Felflick
	["{npc:263757}: decide his fate"] = "{npc:263757}: решите его судьбу",

	-- Step 50: The Curious Crow
	-- {quest:91881} The Western Post · {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["{quest:91881}: for {npc:244517} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: не бросайте задание. Позже по гайду его примет {npc:244517}, зона — {area:16848}.",
	-- {quest:91881} The Western Post · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{quest:91881}: for {npc:244511} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: не бросайте задание. Позже по гайду его примет {npc:244511}, зона — {area:16848}.",

	-- Step 52: Ketharas
	["East across the foothills to the Hermit's Abode."] = "Идите на восток через предгорья к жилищу отшельника.",

	-- Step 53: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "Перелёт: {area:493}",
	-- {npc:260626} Bluebell · {area:493} Moonglade · {spell:18960} Teleport: Moonglade · {area:1769} Timbermaw Hold · {zone:1452} Winterspring · {zone:1448} Felwood
	["Back west to {npc:260626} at the ancients' outpost and fly to {area:493}. Druids: {spell:18960} is quicker. (No flight path to {area:493} yet? The road in is {area:1769}'s tunnel, from {zone:1452} or {zone:1448}.)"] = "Вернитесь на запад, на заставу древней, где вас ждёт {npc:260626}, и летите в зону {area:493}. Друиды доберутся быстрее с помощью заклинания {spell:18960}. (Маршрут полёта «{area:493}» ещё не открыт? Пройдите через туннель в локации {area:1769}. Войти можно с одной из двух сторон: {zone:1452} или {zone:1448}.)",
	-- {npc:260626} Bluebell
	["{npc:260626}, the flight mistress"] = "{npc:260626}, распорядительница полётов",

	-- Step 54: Fly to Moonglade
	-- {area:493} Moonglade · {area:2255} Everlook · {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Fly to {area:493} from {area:2255}'s flight master. No flight path to {area:493} yet? The way in is the tunnel through {area:1769}, at the western end of {zone:1452}."] = "В городе {area:2255} найдите распорядителя полётов и летите в зону {area:493}. Маршрут полёта «{area:493}» ещё не открыт? Пройдите по туннелю через локацию {area:1769}. Вход на западном краю зоны {zone:1452}.",

	-- Step 55: Dendrite Starblaze
	-- {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze
	["North into {area:2361}: {npc:11802} stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Идите на север, в деревню {area:2361}. На северо-востоке деревни вас ждёт {npc:11802}. Зайдите в его дом и поднимитесь наверх: стрелка не различает этажи.",

	-- Step 56: Orokai
	-- {npc:216289} Orokai
	["South-west to {npc:216289}, the ancient. Talk to him again when you are ready and watch what he shows you."] = "Идите на юго-запад. Там вас ждёт древень {npc:216289}. Когда будете готовы, поговорите с ним ещё раз и посмотрите, что он вам покажет.",
	-- {npc:216289} Orokai
	["{npc:216289}: ready to watch"] = "{npc:216289}: сообщите, что готовы смотреть",

	-- Step 57: Dendrite Starblaze
	-- {npc:11802} Dendrite Starblaze
	["{npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802} ждёт на верхнем этаже своего дома. Зайдите внутрь и поднимитесь наверх: стрелка не различает этажи.",
	-- {quest:93773} The Pact · {npc:256222} Ketharas
	["{quest:93773}: for {npc:256222}"] = "{quest:93773}: задание примет {npc:256222}",

	-- Step 58: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1457} Darnassus
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her the letter from {zone:1457} on the way to the flight master."] = "{quest:1123} живёт в деревне {area:2361}, в нескольких шагах от дома, где стоит {npc:11802}. По пути к распорядителю полётов передайте ей письмо из города {zone:1457}.",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}, on the next guide: keep it"] = "Не бросайте задание: в следующем гайде его примет {npc:13220}, зона — {zone:1451}.",

	-- Step 59: Rabine Saturna
	-- {zone:1457} Darnassus · {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["The letter from {zone:1457} is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "Письмо из места {zone:1457} уже у NPC {quest:1123}: возьмите у нее задание {quest:1124} в ее доме ({area:2361}).",

	-- Step 60: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1456} Thunder Bluff
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her Arch Druid Hamuul's letter from {zone:1456} on the way to the flight master."] = "{quest:1123} живёт в деревне {area:2361}, в нескольких шагах от дома, где стоит {npc:11802}. По пути к распорядителю полётов передайте ей письмо верховного друида Хамуула из города {zone:1456}.",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}: keep it"] = "Не бросайте задание: его примет {npc:13220}, зона — {zone:1451}.",

	-- Step 61: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["Arch Druid Hamuul's letter is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "{quest:1123} уже получила письмо верховного друида Хамуула. Зайдите к ней домой в деревне {area:2361} и возьмите задание {quest:1124}.",

	-- Step 62: Rabine Saturna: A Reliquary of Purity
	-- {npc:11801} Rabine Saturna · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul
	["{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it."] = "{npc:11801} даёт задание {quest:5527} с 56-го уровня, но только если вы хотя бы раз заходили в подземелье {area:2577}. Если она не предлагает задание, продолжайте без него.",
	-- {area:2738} Southwind Village
	["Worked in {area:2738} on 06-silithus"] = "Задание выполняется по гайду 06-silithus в локации {area:2738}",

	-- Step 63: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Летите сюда: {area:2255}",
	-- {area:493} Moonglade · {area:2255} Everlook · {npc:249235} Kaylaena Springwhisper
	["South to {area:493}'s flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to {area:2255} for {npc:249235}'s parts order."] = "Идите на юг к распорядителю полётов зоны {area:493}: у Альянса он на южной оконечности долины, у Орды — на юго-западной. Летите в город {area:2255} за деталями, которые заказала {npc:249235}.",

	-- Step 64: Nami
	-- {npc:228216} Nami · {area:2255} Everlook · {area:16853} Tainted Foothills · {npc:249235} Kaylaena Springwhisper
	["{npc:228216} stands between {area:2255}'s two flight masters. Her crate holds fragile cells that fizzle out in time and when knocked about: fly straight back to the {area:16853} and take it to {npc:249235} without detours or fights (about four minutes in the recording). If it fizzles out anyway, {npc:228216} fills it again."] = "{npc:228216} стоит между двумя распорядителями полётов в городе {area:2255}. В её ящике хрупкие элементы: они разряжаются со временем и от тряски. Сразу летите обратно в зону {area:16853} и доставьте ящик без обходных путей и боёв (при записи гайда ушло около четырёх минут). Получатель — {npc:249235}. Если элементы всё же разрядятся, {npc:228216} снова наполнит ящик.",

	-- Step 65: Fly to the Tainted Foothills
	-- {area:16853} Tainted Foothills
	["Fly to the {area:16853}"] = "Перелёт: {area:16853}",

	-- Step 66: Kaylaena Springwhisper's workshop
	-- {npc:260626} Bluebell
	["North from {npc:260626} to the workshop, crate first. Watch for Ghansurok, the elite chimaera (level 61) that prowls around the workshop."] = "От места, где стоит {npc:260626}, идите на север к мастерской. Первым делом доставьте ящик. Остерегайтесь Гансурока: эта элитная химера 61-го уровня бродит вокруг мастерской.",
	["deliver the crate before it fizzles"] = "Доставьте ящик, пока элементы не разрядились",
	-- {quest:92011} Rubble Rummage · {area:16866} Dae'gun
	["{quest:92011}: in {area:16866}, later in this guide; keep it"] = "{quest:92011}: не бросайте задание. Оно понадобится позже по гайду в зоне {area:16866}.",

	-- Step 67: Ketharas
	["South-east to the Hermit's Abode."] = "Идите на юго-восток к жилищу отшельника.",
	-- {quest:96930} The Capricious Corvid · {npc:257753} Curious Crow
	["{quest:96930}: for the {npc:257753}, later in this guide"] = "{quest:96930}: адресат — {npc:257753}, позже по гайду.",
	-- {quest:92171} Taking to New Heights · {npc:254131} Skylord Omnuron
	["{quest:92171}: for {npc:254131}, later in this guide"] = "{quest:92171}: адресат — {npc:254131}, позже по гайду.",

	-- Step 68: The Curious Crow
	-- {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["West across the foothills, past the ancients' outpost, to the {npc:257753} at the southern end of {area:17050}."] = "Идите на запад через предгорья, мимо заставы Древних. Ваша цель — {npc:257753} на южной окраине зоны {area:17050}.",
	-- {quest:96931} Heading Up the Mountain · {area:17145} Cradle of Tranquility
	["{quest:96931}: for the {area:17145}, later in this guide"] = "{quest:96931}: понадобится позже по гайду в зоне {area:17145}.",

	-- Step 69: Brerufa
	-- {npc:256978} Brerufa
	["North-west to Barkskin Burrow, the furbolgs' den in the hillside: {npc:256978} waits just north of its mouth. The Barkskin furbolgs show as hostile until your standing with them improves, but none of them attacked in the recording: the Deadwood furbolgs in the camps around are the ones to fight. {npc:256978} offers more only once this first quest is handed in."] = "Идите на северо-запад к берлоге Дубовой Шкуры на склоне холма. Чуть севернее входа вас ждёт {npc:256978}. Пока вы не улучшите репутацию у фурболгов Дубовой Шкуры, они отмечены как враждебные, но во время записи ни один не напал. Сражайтесь с фурболгами из племени Мертвого Леса в окрестных лагерях. Новые задания {npc:256978} даст только после сдачи первого.",

	-- Step 70: Deadwood Den Guardians
	-- plural, as words: Deadwood Den Guardians = {npc:252063} Deadwood Den Guardian
	["Deadwood Den Guardians"] = "Стражи берлоги из племени Мертвого Леса",
	-- {npc:256978} Brerufa
	["The Deadwood furbolgs camp on the slopes north and east of {npc:256978}: kill their Den Guardians."] = "От места, где стоит {npc:256978}, идите на склоны к северу и востоку. Там разбили лагеря фурболги из племени Мертвого Леса: убейте их стражей берлоги.",

	-- Step 72: Osi Mistpaw
	-- {npc:256646} Osi Mistpaw
	["Inside the burrow: {npc:256646} at the far end."] = "В дальнем конце берлоги вас ждёт {npc:256646}.",

	-- Step 73: Bear berries
	["Bear berries"] = "Медвежьи ягоды",
	-- {npc:256978} Brerufa
	["The bear berries grow on the slopes around the burrow: a few on the hill north of {npc:256978}, most of them east of the burrow.\nCareful: Grimroot, an elite treant (level 60), walks the slopes west of the burrow, around 16-20,58-66: give him room."] = "Медвежьи ягоды растут на склонах вокруг берлоги. Несколько кустов найдёте на холме к северу от места, где стоит {npc:256978}, но больше всего их к востоку от берлоги.\nОсторожно: по склонам к западу от берлоги, примерно в районе 16–20, 58–66, бродит Мрачнокорень, элитный древень 60-го уровня. Обходите его стороной.",

	-- Step 74: Barkskin Burrow
	["Barkskin Burrow"] = "Берлога Дубовой Шкуры",
	-- {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw · {area:16848} Elderwild · {area:16867} Shrine of Aviana
	["Back to Osi, then the two elders at the back of the burrow. {npc:260661} stands beside Osi, {npc:256660} a little north-west of them, where the recording met him. {npc:260661}'s moss grows around {area:16848}, later in this guide; {npc:256660}'s amulets come from the harpies at the {area:16867}, also later in this guide, and you bring both back here then."] = "Вернитесь к Оси, затем поговорите с двумя старейшинами в глубине берлоги. Рядом с Оси стоит {npc:260661}. Чуть северо-западнее них во время записи встретился {npc:256660}. Мох, который просит {npc:260661}, растёт в окрестностях зоны {area:16848}. Амулеты, которые просит {npc:256660}, добываются с гарпий в зоне {area:16867}. Позже по гайду вы побываете в обоих местах и принесёте сюда мох и амулеты.",
	-- {quest:93826} Deal Dread to Deadwood
	["{quest:93826}: on your way back here later; keep it"] = "{quest:93826}: не отказывайтесь от задания, выполните его позже на обратном пути сюда.",

	-- Step 75: The Western Post
	-- {area:16848} Elderwild · {npc:244517} Sefira Everbright · {npc:249968} Hnaz Blunderflame · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok
	["North up the valley to {area:16848}, where the Alliance outpost ({npc:244517}, {npc:249968}) and the Horde's ({npc:244511}, {npc:244512}) stand next to each other."] = "Поднимайтесь по долине на север. Ваша цель — {area:16848}, где рядом стоят заставы Альянса ({npc:244517}, {npc:249968}) и Орды ({npc:244511}, {npc:244512}).",

	-- Step 76: The Western Post
	-- {area:16848} Elderwild · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["North up the valley to {area:16848}, where the Horde outpost ({npc:244511}, {npc:244512}, {npc:265788}) and the Alliance's stand next to each other."] = "Поднимайтесь по долине на север. Ваша цель — {area:16848}, где рядом стоят заставы Орды ({npc:244511}, {npc:244512}, {npc:265788}) и Альянса.",

	-- Step 78: Elderwild
	-- {area:16848} Elderwild
	["The two outposts of {area:16848}."] = "Две заставы в зоне {area:16848}.",
	-- {npc:244512} Ortak Lomgok · {quest:96616} Herbs for the Bruised and Weary · {area:16868} Mourning's Rest
	["{npc:244512}: {quest:96616}, on the way back from {area:16868}"] = "{npc:244512}: {quest:96616} — на обратном пути из зоны {area:16868}.",

	-- Step 79: Final Death
	-- {quest:92591} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92591}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "{quest:92591}: вас ждёт {npc:260148} 59–60-го уровня. По маршруту вы дважды пройдёте через зону {area:16868}. Сожгите груду костей в один из этих заходов, когда достигнете 58-го уровня.",

	-- Step 80: Final Death
	-- {quest:92592} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92592}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "{quest:92592}: вас ждёт {npc:260148} 59–60-го уровня. По маршруту вы дважды пройдёте через зону {area:16868}. Сожгите груду костей в один из этих заходов, когда достигнете 58-го уровня.",

	-- Step 81: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92591} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92591}'s bone pile is level 59-60."] = "На вашем уровне это вариант для группы: когда вы подожжёте груду костей по заданию {quest:92591}, появится {npc:260148} 59–60-го уровня.",

	-- Step 82: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92592} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92592}'s bone pile is level 59-60."] = "На вашем уровне это вариант для группы: когда вы подожжёте груду костей по заданию {quest:92592}, появится {npc:260148} 59–60-го уровня.",

	-- Step 83: Moonveil Moss
	-- {npc:260661} Suma Mossmane · {area:16848} Elderwild
	["The moss for {npc:260661} grows around {area:16848}: by the outposts and on the slopes north of them."] = "Мох, который просит {npc:260661}, растёт в окрестностях зоны {area:16848}: у застав и на склонах к северу от них.",

	-- Step 84: Eluneth
	-- {npc:264089} Eluneth · {area:16868} Mourning's Rest
	["South-east to {npc:264089} on the slope above {area:16868}."] = "Идите на юго-восток. На склоне над зоной {area:16868} вас ждёт {npc:264089}.",

	-- Step 85: Owl feathers
	["Owl feathers"] = "Совиные перья",
	-- {npc:264089} Eluneth · {area:16848} Elderwild
	-- plural, as words: Hyjal Owls = {npc:249053} Hyjal Owl · Death Wailers = {npc:249226} Death Wailer
	["The Hyjal Owls roost on the slopes between {npc:264089} and Barkskin Burrow: their feathers are for {area:16848}. The owls' nests are small and sit low on the ground, each with a feather; the Hyjal Owls drop them too, about two kills in five, so kill the owls you pass between nests.\nCareful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth.\nCareful: Grimroot, an elite treant (level 60), walks the slopes beside {npc:264089}. He leaves you alone unless you hit him: don't, and pull the owls away from his path."] = "Хиджальские совы гнездятся на склонах между местом, где стоит {npc:264089}, и берлогой Дубовой Шкуры. Их перья нужны в зоне {area:16848}. Ищите маленькие гнёзда у самой земли: в каждом лежит перо. Перья выпадают и с самих сов, примерно с двух из пяти, так что убивайте сов по пути от гнезда к гнезду.\nОсторожно: над западными склонами парят вестники смертного плача (61-й уровень, редкая элита). Обходите их по большой дуге.\nОсторожно: по склонам рядом с местом, где стоит {npc:264089}, бродит Мрачнокорень, элитный древень 60-го уровня. Он не нападёт, если его не задеть. Не бейте его и отводите сов с его пути.",

	-- Step 86: Examine the unmarked grave
	["Examine the unmarked grave"] = "Осмотрите безымянную могилу",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["At the northern end of {area:16868}: something has dug up the grave. The Fleshflay Raveners around it carry what was taken."] = "На северной окраине зоны {area:16868} что-то разрыло могилу. Заберите пропавшее у пожирателей-живодёров поблизости.",

	-- Step 87: Mourning's Rest: Fleshflay Raveners
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["{area:16868}: Fleshflay Raveners"] = "{area:16868}: пожиратели-живодёры",
	-- {area:16868} Mourning's Rest · {area:16848} Elderwild
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Scourge Reanimators = {npc:260148} Scourge Reanimator · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Scourge hold the ruins of {area:16868}, east of {area:16848}. Pull the Fleshflay Raveners along the western edge of the ruins, staying well clear of the patrolling Scourge Reanimators, Death Wailers and Spectral Frostwyrms further east.\nCareful: Death Wailers (61, rare elites) drift over {area:16868} and Grimroot (level 60, elite) walks the slopes west of it: give both room."] = "Плеть удерживает руины в зоне {area:16868}, к востоку от зоны {area:16848}. Выманивайте пожирателей-живодёров вдоль западной окраины руин. Держитесь подальше от патрулей восточнее: там ходят воскресители Плети, вестники смертного плача и призрачные ледяные змеи.\nОсторожно: над зоной {area:16868} парят вестники смертного плача (61-й уровень, редкая элита), а по склонам к западу бродит Мрачнокорень (60-й уровень, элита). Обходите и тех и другого стороной.",

	-- Step 88: Mourning's Rest: Soldiers and Watchers
	-- {area:16868} Mourning's Rest
	["{area:16868}: Soldiers and Watchers"] = "{area:16868}: солдаты и стражи",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Forgotten Soldiers = {npc:249247} Forgotten Soldier · Death Wailers = {npc:249226} Death Wailer
	["Forgotten Soldiers and Eternal Sentries hold the northern and western ruins: pull them one at a time along the western edge.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way."] = "Забытые солдаты и вечные часовые удерживают северную и западную части руин. Выманивайте их по одному вдоль западной окраины.\nОсторожно: над зоной {area:16868} парят вестники смертного плача (61-й уровень, редкая элита). Держитесь от них подальше.",

	-- Step 89: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "На юго-восточной окраине зоны {area:16868} сожгите груду костей, используя {item:274411}. Появится {npc:260148} — заберите амулет с него.\nОсторожно: {npc:260148} — противник 59–60-го уровня. Сначала зачистите руины вокруг и полностью восстановите здоровье, а уже потом поджигайте кости.",

	-- Step 90: Final Death
	-- {npc:260148} Scourge Reanimator
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised; alone, this guide comes back past the pile later."] = "Ниже 58-го уровня это вариант для группы: когда вы подожжёте груду костей, появится {npc:260148} 59–60-го уровня. Лучше соберите группу. Если вы одни, по маршруту вы ещё пройдёте мимо груды.",

	-- Step 91: Hyjal Silphium
	-- {npc:244512} Ortak Lomgok · {area:16868} Mourning's Rest · {npc:264089} Eluneth
	-- plural, as words: Death Wailers = {npc:249226} Death Wailer
	["Gather {npc:244512}'s silphium in the meadows up the slope north-east of {area:16868}, then ride south-west to {npc:264089}.\nCareful: Death Wailers (61, rare elites) drift over these slopes: keep out of their way."] = "Соберите сильфий, который просит {npc:244512}, на лугах выше по склону к северо-востоку от зоны {area:16868}. Затем поезжайте на юго-запад: там вас ждёт {npc:264089}.\nОсторожно: над этими склонами парят вестники смертного плача (61-й уровень, редкая элита). Держитесь от них подальше.",

	-- Step 92: Eluneth and the veteran
	-- {npc:264089} Eluneth
	["{npc:264089} and the veteran"] = "{npc:264089} и ветеран",
	-- {npc:264089} Eluneth · {npc:255009} Veteran of the Third War · {area:16868} Mourning's Rest
	["Back to {npc:264089}, then the ghostly {npc:255009} on your way west. He doesn't keep to one spot: players have met him anywhere in {area:16868} from its western edge (20,60) north-east to about 25,51, so if he isn't at the arrow, look along that line."] = "Вернитесь туда, где стоит {npc:264089}, затем по пути на запад найдите призрака — это {npc:255009}. У него нет постоянного места: в зоне {area:16868} игроки встречали его на всём отрезке от западной границы (20,60) к северо-востоку, примерно до 25,51. Если у стрелки его нет, поищите вдоль этой линии.",

	-- Step 93: Elderwild
	["West to the Alliance outpost."] = "Идите на запад к аванпосту Альянса.",

	-- Step 95: To the Summit of Eternity
	-- {quest:91688} To the Summit of Eternity · {npc:254915} Thisalee Crow
	["{quest:91688}: for {npc:254915}, later in this guide; keep it"] = "{quest:91688}: оставьте в журнале. Позже по гайду задание примет {npc:254915}.",

	-- Step 96: Daythor Brellan and Sefira Everbright
	-- {npc:264521} Daythor Brellan · {npc:244517} Sefira Everbright
	["{npc:264521} and {npc:244517}"] = "{npc:264521} и {npc:244517}",
	-- {npc:244517} Sefira Everbright · {npc:264521} Daythor Brellan
	["The worker {npc:244517} means is a peasant just north of her; {npc:264521} stands between them."] = "{npc:244517} имеет в виду крестьянина чуть севернее неё. Между ними стоит {npc:264521}.",
	-- {quest:94832} Belle's Ring · {npc:2329} Michelle Belle · {area:87} Goldshire
	["{quest:94832}: {npc:2329} at the Lion's Pride Inn in {area:87}; take it only if you'll pass by"] = "{quest:94832}: задание примет {npc:2329} в таверне «Гордость льва» (зона {area:87}). Берите, только если вам по пути.",

	-- Step 97: Elderwild
	-- {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["West to the Horde outpost: {npc:244511}, then {npc:244512} and {npc:265788} beside him."] = "Идите на запад к аванпосту Орды. Сначала вам нужен {npc:244511}, затем — {npc:244512} и стоящий рядом с ним {npc:265788}.",
	-- {npc:265788} Kal'tinzan · {quest:91794} Flags of Our Forebears · {area:16866} Dae'gun
	["{npc:265788}: {quest:91794}: the flag and the heraldry are in {area:16866}, later in this guide; keep it"] = "{npc:265788} — {quest:91794}: оставьте задание в журнале. Флаг и герб находятся в зоне {area:16866}, куда вы попадёте позже по гайду.",

	-- Step 98: Maruke and Enho Runehoof
	-- {npc:265895} Maruke · {npc:265862} Enho Runehoof
	["{npc:265895} and {npc:265862}"] = "{npc:265895} и {npc:265862}",
	-- {npc:244512} Ortak Lomgok · {npc:265895} Maruke · {area:16848} Elderwild · {npc:265862} Enho Runehoof
	["{npc:244512}'s poultice is for two of the outpost's wounded: {npc:265895} lies at the north end of {area:16848}, {npc:265862} just south of {npc:244512}."] = "{npc:244512} даёт припарку для двух раненых на аванпосте. На северном краю зоны {area:16848} лежит {npc:265895}, а {npc:265862} — чуть южнее того места, где стоит {npc:244512}.",

	-- Step 99: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. {npc:244511}'s rabbit carcass lures him out in the woods by the Deadwood camps south-east of here, on part 3's way back to Barkskin Burrow; his claws come back here at the end of this guide."] = "{quest:92446} — элитное задание (по нашим данным, 60-го уровня). Лучше собрать группу. {npc:244511} даёт тушку кролика: ею можно выманить зверя в лесу у лагерей племени Мертвого Леса к юго-востоку отсюда. В части 3 вы проедете там на обратном пути в Нору Дубовой Кожи. Когти принесите сюда в конце гайда.",

	-- Step 100: The overlook
	["The overlook"] = "Смотровая площадка",
	["The veteran's spirit appears only once the scabbard is used."] = "Дух ветерана появится только после того, как вы используете ножны.",

	-- Step 101: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["{npc:255683} and {npc:267109}"] = "{npc:255683} и {npc:267109}",
	-- {area:16868} Mourning's Rest · {area:17145} Cradle of Tranquility · {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["East past {area:16868} into the {area:17145}: {npc:255683}, the great cat, waits by the path, and {npc:267109} rests in the ruins just south of her."] = "Идите на восток мимо зоны {area:16868}. Впереди — {area:17145}. У тропы ждёт большая кошка {npc:255683}, а в руинах чуть южнее неё отдыхает {npc:267109}.",

	-- Step 102: Lisbael Highfeather
	-- {npc:268168} Lisbael Highfeather
	["East across the Cradle to {npc:268168}."] = "Пересеките Колыбель Спокойствия с запада на восток. Там вас ждёт {npc:268168}.",
	-- {quest:96145} Past Wing and Claw · {npc:260825} Phoebe Highfeather
	["{quest:96145}: for {npc:260825}, later in this guide; keep it"] = "{quest:96145}: оставьте в журнале. Позже по гайду задание примет {npc:260825}.",

	-- Step 103: Jereman
	-- {npc:267158} Jereman
	["North to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158}, the crow wild god, appears."] = "Идите на север к старому мосту над Колыбелью Спокойствия. Коснитесь изваяния ворона на мосту, и появится {npc:267158} — дикий бог в облике ворона.",

	-- Step 104: The falls and the first kitten
	["The falls and the first kitten"] = "Водопад и первый котёнок",
	["fill the gourd"] = "Наполните тыквенную флягу",

	-- Step 105: Johun "Punchy" Dillas's camp
	-- {npc:249234} Johun "Punchy" Dillas
	["{npc:249234}'s camp"] = "Лагерь, где стоит {npc:249234}",
	-- {npc:249234} Johun "Punchy" Dillas
	["North to {npc:249234} and his crates. Drive the skunks out from behind the crates without attacking them."] = "Идите на север, где у своих ящиков стоит {npc:249234}. Выгоните скунсов из-за ящиков, не нападая на них.",

	-- Step 106: Brie
	-- {npc:255773} Brie · {npc:249234} Johun "Punchy" Dillas
	["{npc:255773}, the second kitten, plays just west of {npc:249234}'s camp."] = "{npc:255773}, второй котёнок, играет чуть западнее лагеря, где стоит {npc:249234}.",

	-- Step 107: Foxes
	["Foxes"] = "Лисы",
	-- {npc:249234} Johun "Punchy" Dillas · {npc:255183} Jezerelle the Swaying · {npc:256830} Bannerwing Survivor
	["The Rustleaf Foxes are thick in the woods around {npc:249234}'s camp.\nCareful: {npc:255183} (61, rare) walks the woods north of the camp, and a {npc:256830} (60, rare) can turn up there too: leave them be."] = "В лесу вокруг лагеря, где стоит {npc:249234}, много рыжелиственных лис.\nОсторожно: к северу от лагеря по лесу бродит {npc:255183} (61-й уровень, редкий противник). Там же может появиться {npc:256830} (60-й уровень, редкий противник). Не трогайте их.",

	-- Step 109: Kala'th
	-- {npc:255693} Kala'th
	["West across the Cradle to {npc:255693}, another of the wild gods."] = "Идите на запад через Колыбель Спокойствия. Там вас ждёт ещё один дикий бог — {npc:255693}.",

	-- Step 110: The burnt buildings
	["The burnt buildings"] = "Сгоревшие строения",
	-- {npc:255693} Kala'th
	["The burnt buildings stand in the meadows east of {npc:255693}: the nails and brackets lie among the rubble."] = "Сгоревшие строения стоят на лугах к востоку от того места, где находится {npc:255693}. Гвозди и скобы лежат среди обломков.",

	-- Step 111: Predatory stags
	["Predatory stags"] = "Хищные олени",
	-- {npc:255693} Kala'th
	-- plural, as words: Predatory Hyjal Stags = {npc:256809} Predatory Hyjal Stag · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Predatory Hyjal Stags roam the same meadows, east of {npc:255693}.\nCareful: Spectral Frostwyrms (61, elites) circle over the western meadows: keep out from under them."] = "Хищные хиджальские олени бродят по тем же лугам, к востоку от того места, где находится {npc:255693}.\nОсторожно: над западными лугами кружат призрачные ледяные змеи (61-й уровень, элита). Не проходите под ними.",

	-- Step 113: Marrosis
	-- {npc:267113} Marrosis · {area:16868} Mourning's Rest
	["South to {npc:267113}, another wild god, at {area:16868}'s eastern edge."] = "Идите на юг. У восточной границы зоны {area:16868} вас ждёт ещё один дикий бог — {npc:267113}.",
	-- {quest:92317} Stolen Life · {npc:256222} Ketharas
	["{quest:92317}: for {npc:256222}, later in this guide; keep it"] = "{quest:92317}: оставьте в журнале. Позже по гайду задание примет {npc:256222}.",

	-- Step 114: Bones and stolen life
	["Bones and stolen life"] = "Кости и украденная жизнь",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The sun-bleached bones lie along the western ruins of {area:16868}; the Fleshflay Raveners beside them carry the drop of stolen life. Work the western edge to keep clear of the flying level-61 patrols.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them."] = "Выбеленные солнцем кости лежат вдоль западных руин зоны {area:16868}. Каплю украденной жизни можно добыть с пожирателей-живодёров рядом с костями. Держитесь западной границы, чтобы не попасться летающим патрулям 61-го уровня.\nОсторожно: над зоной {area:16868} парят вестники смертного плача (61-й уровень, редкая элита). Не приближайтесь к ним. Над окрестными лугами кружат призрачные ледяные змеи (61-й уровень, элита). Не проходите под ними.",

	-- Step 115: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet. The hand-in waits for the ride back to {area:16848} at the end of this guide.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "На юго-восточном краю зоны {area:16868} сожгите груду костей, используя {item:274411}. Появится {npc:260148} — с него можно добыть амулет. Сдайте задание, когда вернётесь в зону {area:16848} в конце гайда.\nОсторожно: {npc:260148} — противник 59–60-го уровня. Сначала зачистите руины вокруг, а груду костей подожгите в последнюю очередь, с полным запасом здоровья.",

	-- Step 116: Final Death
	-- {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. The hand-in waits for the ride back to {area:16848} at the end of this guide."] = "Если вы ниже 58-го уровня, лучше собрать группу: когда вы сожжёте груду костей, появится {npc:260148} (59–60-й уровень). Сдайте задание, когда вернётесь в зону {area:16848} в конце гайда.",

	-- Step 117: Final Death
	-- {npc:260148} Scourge Reanimator · {npc:244511} Zet'gan · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. {npc:244511} takes the amulet on the ride back to {area:16848} at the end of this guide."] = "Если вы ниже 58-го уровня, лучше собрать группу: когда вы сожжёте груду костей, появится {npc:260148} (59–60-й уровень). Амулет примет {npc:244511}, когда вы вернётесь в зону {area:16848} в конце гайда.",

	-- Step 119: Whisperfur
	-- {npc:255771} Whisperfur · {area:16868} Mourning's Rest
	["The last kitten, {npc:255771}, plays at the southern end of {area:16868}."] = "Последний котёнок, {npc:255771}, играет на южном краю зоны {area:16868}.",

	-- Step 120: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["North to {npc:255683}, then {npc:267109} in the ruins south of her."] = "Идите на север: там вас ждёт {npc:255683}. Затем загляните в руины к югу от неё — там {npc:267109}.",

	-- Step 121: Inspect the corrupted growth
	["Inspect the corrupted growth"] = "Осмотрите осквернённый нарост",
	-- {area:16867} Shrine of Aviana · {npc:260825} Phoebe Highfeather
	["East from the Cradle towards the {area:16867}, where the Wormwing harpies nest: a corrupted growth on the shrine's western slope starts a quest for {npc:260825}."] = "Из Колыбели Спокойствия идите на восток. Впереди — {area:16867}, где гнездятся гарпии из стаи Крылозмеев. Осквернённый нарост на западном склоне святилища начинает задание, которое примет {npc:260825}.",
	["remove the corrupted knots on the trees just north-west of the shrine, on your way"] = "По пути удалите осквернённые узлы с деревьев чуть северо-западнее святилища.",

	-- Step 122: Skylord Omnuron
	-- {npc:254131} Skylord Omnuron · {npc:260825} Phoebe Highfeather · {area:16867} Shrine of Aviana
	["{npc:254131} and {npc:260825} stand together at the {area:16867}."] = "{npc:254131} и {npc:260825} стоят рядом в зоне {area:16867}.",
	-- {quest:92500} A Bit of the Sky · {npc:256222} Ketharas
	["{quest:92500}: for {npc:256222}, later in this guide"] = "{quest:92500}: позже по гайду задание примет {npc:256222}.",

	-- Step 124: The Shrine of Aviana
	-- {area:16867} Shrine of Aviana
	["The {area:16867}"] = "{area:16867}",

	-- Step 125: The harpy grounds
	["The harpy grounds"] = "Угодья гарпий",
	-- {npc:256660} Thobon Sapclaw · {object:650219} Jewel of the Horizon (no name in this language: may be words) · {npc:260826} Zarrat Wormwing
	["The Wormwing harpies nest on the slopes north-west of the shrine. They drop the pinfeathers and {npc:256660}'s amulets; the bangles lie in their nests, the {object:650219} in a nest on the western slope, and {npc:260826}, who has Omnuron's spear, is among them. The corrupted knots grow on the trees just north-west of the shrine."] = "Гарпии из стаи Крылозмеев гнездятся на склонах к северо-западу от святилища. С них можно добыть молодые перья и амулеты для {npc:256660}. Браслеты лежат в гнёздах, а {object:650219} — в гнезде на западном склоне. Среди гарпий есть и {npc:260826} с копьём Омнурона. Осквернённые узлы растут на деревьях чуть северо-западнее святилища.",

	-- Step 127: The way into the Deadwood camps
	["The way into the Deadwood camps"] = "Путь в лагеря племени Мертвого Леса",
	-- {area:17144} Malorne's Retreat · {area:16868} Mourning's Rest
	["The Deadwood camps fill {area:17144}, a sunken valley whose northern end runs in under the cliffs: there is no way down into it from {area:16868}. Go round to the valley's mouth in the south-east and follow it west, then north up into the camps, as players do."] = "Лагеря племени Мертвого Леса занимают всю долину {area:17144}. Долина лежит в низине, а ее северная часть уходит под скалы. Со стороны зоны {area:16868} спуска нет. Идите в обход, как и другие игроки: войдите в долину с юго-востока, двигайтесь по ней на запад, затем поднимитесь на север к лагерям.",
	-- {area:17144} Malorne's Retreat
	["the mouth of the valley up into {area:17144}"] = "Вход в долину, откуда идет подъем в зону {area:17144}",

	-- Step 128: The Deadwood camps
	["The Deadwood camps"] = "Лагеря племени Мертвого Леса",
	-- {quest:92446} Head Scratcher
	["South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east of the burrow hold the Totemics and Fel-Tenders. An elite named {quest:92446} (level 60) may roam the camps' eastern end."] = "Возвращайтесь на юго-запад, в сторону норы Дубовой Кожи. Тотемщики и служители Скверны находятся в лагерях племени Мертвого Леса на склонах к востоку от норы. По восточной окраине лагерей может бродить {quest:92446} (элита, уровень 60).",

	-- Step 129: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. Put {npc:244511}'s rabbit carcass down in the woods at the camps' eastern end, where the Horde players in our recordings fought him, and take his claws."] = "{quest:92446} — элита (по нашим данным, уровень 60). Лучше соберите группу. Тушку кролика, которую дал {npc:244511}, положите в лесу на восточной окраине лагерей. Именно там на наших записях игроки Орды сражались с этим противником. Заберите его когти.",

	-- Step 130: Deadwood Den
	["Deadwood Den"] = "Логово Мертвого Леса",
	-- {npc:244425} Barkskin Matriarch · {area:17145} Cradle of Tranquility · {area:17144} Malorne's Retreat · {quest:91698} Barkskin Breakout · {npc:259874} Deadwood Warden · {npc:265026} Murkborn Elemental
	["The caged {npc:244425} is inside Deadwood Den, deep under the {area:17145}: go in at its mouth at the north end of {area:17144} and follow the tunnel north-east to her. Take {quest:91698}, kill a {npc:259874} (level 58) nearby for the key, free her and escort her out of the den.\nCareful: stay on the upper path north of the den's bottom pond, where a level 59 elite {npc:265026} patrols."] = "В логове Мертвого Леса, глубоко под зоной {area:17145}, в клетке сидит {npc:244425}. Войдите в логово на северной оконечности долины {area:17144} и идите по туннелю на северо-восток до клетки. Примите {quest:91698}. Неподалеку есть {npc:259874} (уровень 58): убейте его, заберите ключ, освободите пленницу и выведите ее из логова.\nОсторожно: держитесь верхней тропы к северу от пруда на дне логова, где патрулирует {npc:265026} (элита, уровень 59).",
	["the mouth of Deadwood Den"] = "Вход в логово Мертвого Леса",
	-- {item:272936} Deadwood Key · {npc:259874} Deadwood Warden
	["{item:272936}, from {npc:259874}"] = "{item:272936} — добыча с противника {npc:259874}",
	-- {npc:244425} Barkskin Matriarch
	["escort the {npc:244425} out of Deadwood Den"] = "Выведите пленницу из логова Мертвого Леса: {npc:244425}",

	-- Step 131: Barkskin Burrow
	-- {npc:256978} Brerufa · {quest:91696} Open Season · {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw
	["Back to {npc:256978} outside the burrow's mouth for {quest:91696}, then inside to the elders, {npc:260661} and {npc:256660}."] = "Вернитесь ко входу в нору: снаружи вас ждет {npc:256978}, задание — {quest:91696}. Затем зайдите внутрь, где вас ждут старейшины {npc:260661} и {npc:256660}.",

	-- Step 132: Malorne's Retreat
	-- {npc:249549} Fenwick Togglespring
	["East from Barkskin Burrow on the way back toward the Cradle: {npc:249549}, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him.\nCareful: Fenwick's tree overhangs a sheer cliff drop to the north: stay on the south side of the tree when swinging at the branch so you do not fall off the ledge."] = "Возвращайтесь на восток от норы Дубовой Кожи в сторону Колыбели. По пути на дереве висит запутавшийся гном — летчик-испытатель {npc:249549}. Чуть южнее него лежит крепкая ветка.\nОсторожно: с севера дерево Фенвика нависает над отвесным обрывом. Когда будете бить по ветке, стойте с южной стороны дерева, чтобы не сорваться с уступа.",
	-- {npc:254501} Tree Branch
	["{npc:254501}, above Fenwick's head"] = "{npc:254501} — над головой Фенвика",

	-- Step 133: Fenwick's survival pack
	["Fenwick's survival pack"] = "Рюкзак Фенвика с набором для выживания",
	["His pack fell at the bottom of the cliff just north of the tree: ride around down the slope rather than jumping off the ledge. Its safety lock takes half a minute to discharge between the two hand-ins."] = "Рюкзак упал к подножию скалы, чуть севернее дерева. Не прыгайте с уступа — поезжайте в обход по склону. Между сдачей двух заданий подождите полминуты, пока разрядится предохранительный замок рюкзака.",

	-- Step 134: Galvinquam Leafsyre
	-- {area:17145} Cradle of Tranquility · {npc:267109} Galvinquam Leafsyre · {npc:255683} Shalla'kal
	["North-east into the {area:17145}: {npc:267109} rests in the ruins south of {npc:255683}, on your way."] = "Направляйтесь на северо-восток в зону {area:17145}. По пути в руинах отдыхает {npc:267109}; севернее находится {npc:255683}.",
	-- {quest:96991} Trail Assist · {npc:264795} Marn Euhorn · {area:16849} Summit of Eternity
	["{quest:96991}: for {npc:264795} at the {area:16849}, later in this guide"] = "{quest:96991} — сдайте позже по гайду. Вас ждет {npc:264795} в зоне {area:16849}",

	-- Step 135: Jereman
	-- {npc:267158} Jereman
	["On to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158} appears again."] = "Идите к старому мосту над Колыбелью. Коснитесь стоящего на нем изваяния вороны, и снова появится {npc:267158}.",
	-- {quest:96964} A Clever Creature · {npc:259695} Renalard · {area:16866} Dae'gun
	["{quest:96964}: for {npc:259695} in {area:16866}, just ahead"] = "{quest:96964} — принимает {npc:259695} в зоне {area:16866}, совсем близко по маршруту",

	-- Step 136: Johun "Punchy" Dillas
	-- {npc:249234} Johun "Punchy" Dillas · {area:16866} Dae'gun
	["North-east across the Cradle to {npc:249234}'s camp at the edge of {area:16866}."] = "Пересеките Колыбель на северо-восток. На границе зоны {area:16866} разбил лагерь {npc:249234}.",

	-- Step 137: Elaena Moonwhisper, Witherbeard and Yashiro
	-- {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["{npc:263406}, {npc:249052} and {npc:267121}"] = "{npc:263406}, {npc:249052} и {npc:267121}",
	-- {area:16866} Dae'gun · {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["Into {area:16866}, north of the Cradle: the ruins of a Horde base, now held by demons. {npc:263406} and {npc:249052} camp at its western edge; {npc:267121}, a blademaster, waits a little east of them. Doomguards (elites, levels 58-59) walk among the demons: pull carefully."] = "Идите на север от Колыбели в зону {area:16866}. Это руины базы Орды, захваченные демонами. На западной окраине разбили лагерь {npc:263406} и {npc:249052}, чуть восточнее ждет мастер клинка {npc:267121}. Среди демонов бродят стражи ужаса (элита, уровни 58–59). Выманивайте врагов осторожно.",

	-- Step 138: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {quest:97009} Maerion's Misery · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east to {npc:267097} at the northern ruins of {area:16866}: take {quest:97009} so the Defiling Hounds drop their spikes while you work the other errands here.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Идите на северо-восток: у северных руин зоны {area:16866} вас ждет {npc:267097}. Примите {quest:97009}, чтобы с оскверняющих гончих выпадали шипы, пока вы выполняете здесь другие задания.\nОсторожно: по лагерям зоны {area:16866} бродят исполины Легиона (редкая элита, уровень 60), а в этой части руин ходит {npc:267439} (элита, уровень 61). Держитесь от них подальше.",

	-- Step 139: Renalard
	-- {area:16866} Dae'gun · {npc:259695} Renalard
	["South-east across {area:16866} to {npc:259695}, the wild god, indoors at its south-eastern edge."] = "Пересеките зону {area:16866} на юго-восток. В здании на юго-восточной окраине вас ждет дикий бог {npc:259695}.",
	-- {quest:92335} Ashes of the Legion Ascent · {npc:256222} Ketharas
	["{quest:92335}: for {npc:256222}, later in this guide"] = "{quest:92335} — принимает {npc:256222} позже по гайду",

	-- Step 140: Dae'gun
	-- {area:16866} Dae'gun · {npc:259695} Renalard · {npc:265788} Kal'tinzan · {item:253249} Horde Flag · {object:656786} Troll Remains (no name in this language: may be words) · {quest:96998} Tribal Colors · {npc:255183} Jezerelle the Swaying · {npc:267439} Doomguard Xarkul
	-- plural, as words: Felguard Sentinels = {npc:249229} Felguard Sentinel · Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire (pull the Felguard Sentinels around it one at a time), and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "Возвращайтесь на запад через зону {area:16866}. Часовые-стражи Скверны и оскверняющие гончие встречаются повсюду, с гончих падает сущность. По всей разрушенной базе Орды разбросаны проволока, лом и навоз. По пути зажгите два костра, разведайте башню Орды в центре и заберите прах Азгалора к западу от башни. Соберите брошенные припасы: несколько лежат чуть северо-западнее того места, где стоит {npc:259695}, остальные — в западной половине базы. Пока забираете припасы, отвлеките демона: примените к нему клочок шерсти, который дал {npc:259695}.\nОрда: с местных демонов также падают обрывки геральдических знаков Орды, которые собирает {npc:265788}. В лагере к северу от южного костра до сих пор стоит старый флаг — {item:253249}. Выманивайте часовых-стражей Скверны вокруг него по одному. На восточной окраине лагеря осмотрите {object:656786}, чтобы начать {quest:96998}.\nОсторожно: по лагерям зоны {area:16866} бродят исполины Легиона (редкая элита, уровень 60). Обходите их стороной. По лагерю к северу от южного костра ходит {npc:255183} (редкий противник, уровень 61). Не приближайтесь к ней.\nОсторожно: среди демонов стоят стражи ужаса (элита, уровни 58–59), а по лагерю ходит {npc:267439} (элита, уровень 61). Выманивайте гончих и часовых к себе, подальше от них.",
	["light it"] = "зажгите его",
	["scout the Horde tower"] = "Разведайте башню Орды",
	-- {object:656786} Troll Remains (no name in this language: may be words) · {quest:96998} Tribal Colors · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{object:656786}: {quest:96998}, for {npc:244511} in {area:16848}; keep it"] = "{object:656786} — источник задания {quest:96998}. Оставьте его в журнале: задание принимает {npc:244511} в зоне {area:16848}",

	-- Step 142: Drawing Down the Malevolent
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:263406} Elaena Moonwhisper
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263406}'s eye drains them: drain each one first, then fight it. Drained, they are no longer elite and you can take them alone; players in our recordings killed both once drained."] = "{npc:263394} и {npc:252457} – элита 60-го уровня, пока глаз NPC {npc:263406} не истощит их: сначала истощите каждого, затем сражайтесь. Истощенные, они больше не элита, и с ними можно справиться в одиночку; игроки в наших записях убивали обоих после истощения.",

	-- Step 144: Bethra'zel the Feeble
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:267439} Doomguard Xarkul · {area:16866} Dae'gun
	-- plural, as words: Legion Hulks = {npc:249238} Legion Hulk
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263394} is drained. {npc:267439}, a level 61 elite, patrols this corner of {area:16866}.\nLegion Hulks (level 60 rare elites) roam {area:16866}'s camps."] = "{npc:263394} и {npc:252457} — элита 60-го уровня, пока {npc:263394} не лишится сил. Эту часть зоны {area:16866} патрулирует {npc:267439} (элита, уровень 61).\nПо лагерям зоны {area:16866} бродят исполины Легиона (редкая элита, уровень 60).",

	-- Step 145: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east back to {npc:267097}, in the corner of {area:16866} where {npc:263394} stands: the Defiling Hounds around him drop any spikes you still need.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Возвращайтесь на северо-восток. Вас ждёт {npc:267097} в том углу зоны {area:16866}, где стоит {npc:263394}. С оскверняющих гончих вокруг него можно добрать недостающие шипы.\nОсторожно: по лагерям зоны {area:16866} бродят исполины Легиона (редкая элита, 60-й уровень), а этот угол обходит {npc:267439} (элита, 61-й уровень). Держитесь от них подальше.",

	-- Step 146: Blind Vengeance
	-- {npc:252457} Mazzogore
	["South-west to the Horde Mage Tower, on the way to {npc:252457}: climb to the top floor to signal the attack.\nCareful: Doomguards (elites, 58-59) patrol the ground around the tower's base: slip inside cleanly."] = "Идите на юго-запад к башне магов Орды: она по пути к цели — {npc:252457}. Поднимитесь на верхний этаж и подайте сигнал к атаке.\nОсторожно: у подножия башни патрулируют стражи ужаса (элита, 58–59-й уровни). Проберитесь внутрь, не привлекая их внимания.",
	-- plural, as words: Explosive Runeshards = {item:276145} Explosive Runeshard
	["Explosive Runeshards detonated"] = "Взрывные рунические осколки подорваны",

	-- Step 147: Mazzogore
	-- {npc:252457} Mazzogore · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble
	["South-west to {npc:252457}, in the middle of {area:16866}: drain him with the eye first, as {npc:263394}, then kill him. Undrained, he is a level 60 elite.\nCareful: Doomguards (elites, 58-59) stand around him: pull him out to you."] = "Идите на юго-запад. В центре зоны {area:16866} стоит {npc:252457}: сначала вытяните из него силы оком, как в случае с целью {npc:263394}, затем убейте. Пока он не ослаблен, это элита 60-го уровня.\nОсторожно: вокруг него стоят стражи ужаса (элита, 58–59-й уровни). Выманите его к себе.",
	["Weaken him first"] = "Сначала ослабьте его",

	-- Step 148: Elaena Moonwhisper
	-- {quest:96025} As the Crow Flies · {npc:254915} Thisalee Crow
	["{quest:96025}: for {npc:254915} at the Summit"] = "{quest:96025}: на Вершине задание принимает {npc:254915}",

	-- Step 149: Maerion Thaelemaches
	-- {area:16866} Dae'gun · {npc:267097} Maerion Thaelemaches · {npc:259695} Renalard
	["East back across {area:16866} to {npc:267097} before heading south to {npc:259695}."] = "Возвращайтесь на восток через зону {area:16866}. Сначала вас ждёт {npc:267097}, затем на юге — {npc:259695}.",

	-- Step 150: Renalard
	-- {npc:259695} Renalard
	["South-east to {npc:259695}."] = "Идите на юго-восток: там вас ждёт {npc:259695}.",

	-- Step 151: The Summit of Eternity
	-- {area:16849} Summit of Eternity
	["The {area:16849}"] = "{area:16849}",
	-- {area:16849} Summit of Eternity · {npc:41861} Fayran Elthas · {npc:264795} Marn Euhorn · {npc:243855} Toron Rockhoof · {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane · {npc:243815} Sebelia
	["East up to the {area:16849}, the druids' camp. {npc:41861}, the flight master, stands at its north end; {npc:264795}, {npc:243855} and {npc:254915} along the path south; {npc:40833} indoors next to Thisalee; {npc:243815}, the innkeeper, at the south-east end."] = "Поднимайтесь на восток. Ваша цель — {area:16849}, лагерь друидов. На северном краю стоит распорядитель полетов {npc:41861}; вдоль тропы на юг — {npc:264795}, {npc:243855} и {npc:254915}. В доме рядом с Тисали находится {npc:40833}, а на юго-восточном краю лагеря — хозяйка таверны {npc:243815}.",
	-- {npc:41861} Fayran Elthas
	["{npc:41861}, at the flight point"] = "{npc:41861}, у точки полета",
	-- {npc:243815} Sebelia · {quest:93197} Mending Communications · {npc:11118} Innkeeper Vizzie · {area:2255} Everlook
	["{npc:243815}: {quest:93197}: for {npc:11118} in {area:2255}, at the end"] = "{npc:243815} даёт {quest:93197}. В конце маршрута задание примет {npc:11118} в городе {area:2255}.",

	-- Step 153: As the Crow Flies
	-- {npc:254915} Thisalee Crow · {npc:263406} Elaena Moonwhisper
	["{npc:254915}, at the Summit, for {npc:263406}'s message."] = "На Вершине вас ждёт {npc:254915}. Передайте ей послание, которое дала {npc:263406}.",

	-- Step 154: The Summit's Blackthorne quests
	["The Summit's Blackthorne quests"] = "Задания Вершины: Чёрный Шип",
	-- {npc:260674} Ve'han Talongrasp
	["A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunners, Priests and a Courier (60) as often as the Cultists and Adepts, with {npc:260674} (60, elite) in the middle and Ghansurok (61, elite) on the ridge. Grouping up is encouraged, look for people to do it with. Skip these if you are alone."] = "Здесь лучше собрать группу. В лагерях Чёрного Шипа к северо-востоку от Вершины элитные разведчики, жрецы и курьер (60-й уровень) встречаются так же часто, как культисты и адепты. В центре стоит {npc:260674} (элита, 60-й уровень), на гребне — Гансурок (элита, 61-й уровень). Поищите спутников. Если вы одни, пропустите эти задания.",

	-- Step 155: Fly to the Tainted Foothills
	-- {npc:260626} Bluebell · {npc:249235} Kaylaena Springwhisper · {npc:256222} Ketharas
	["Fly down to {npc:260626} for {npc:249235} and {npc:256222}."] = "Летите вниз: вас ждёт {npc:260626}, чтобы добраться до {npc:249235} и {npc:256222}.",

	-- Step 156: Kaylaena Springwhisper's workshop
	["North to the workshop. Turn the two gears and connect the two battery terminals on both sides of her glaive thrower. Ghansurok, the elite chimaera (level 61), prowls around the workshop: watch for him while you work."] = "Идите на север к мастерской. Поверните две шестерни и соедините две клеммы аккумулятора по бокам её метателя глеф. Пока работаете, следите за Гансуроком: эта элитная химера 61-го уровня бродит вокруг мастерской.",

	-- Step 157: Ketharas
	["South-east to the Hermit's Abode with what the wild gods and Omnuron gave you."] = "Идите на юго-восток в обитель отшельника с тем, что вам дали дикие боги и Омнурон.",

	-- Step 161: Final Death, still not done
	-- {quest:92591} Final Death
	["{quest:92591}, still not done"] = "{quest:92591}: всё ещё не выполнено",
	-- {area:16868} Mourning's Rest · {quest:92591} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92591}: the route doesn't come back for it."] = "Во второй раз прошли зону {area:16868}, но ещё не достигли 58-го уровня? Откажитесь от задания {quest:92591}: маршрут сюда больше не вернётся.",

	-- Step 162: Final Death, still not done
	-- {quest:92592} Final Death
	["{quest:92592}, still not done"] = "{quest:92592}: всё ещё не выполнено",
	-- {area:16868} Mourning's Rest · {quest:92592} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92592}: the route doesn't come back for it."] = "Во второй раз прошли зону {area:16868}, но ещё не достигли 58-го уровня? Откажитесь от задания {quest:92592}: маршрут сюда больше не вернётся.",

	-- Step 163: Back to Elderwild
	-- {area:16848} Elderwild
	["Back to {area:16848}"] = "Возвращение в зону {area:16848}",
	-- {area:16848} Elderwild · {npc:265788} Kal'tinzan · {npc:244511} Zet'gan
	["Horde: ride west across the foothills and north up the valley to {area:16848}, about four minutes, for {npc:265788}'s flags, {npc:244511}'s amulet and his war paint wrap, then back up to the Summit."] = "Орда: скачите на запад через предгорья, затем на север вверх по долине. До зоны {area:16848} около четырёх минут. Там вас ждёт {npc:265788} по поводу флагов и {npc:244511} по поводу амулета и свёртка с боевой краской. Затем поднимайтесь обратно на Вершину.",
	-- {npc:244511} Zet'gan · {quest:96999} Wrap Return · {npc:3187} Tai'tasi · {area:367} Sen'jin Village · {zone:1411} Durotar
	["{npc:244511}: {quest:96999}, for {npc:3187} in {area:367}, {zone:1411}; take it only if you'll pass by"] = "{npc:244511} даёт {quest:96999}. Задание принимает {npc:3187} ({area:367}, {zone:1411}). Берите, только если вам по пути.",

	-- Step 164: Back to Elderwild
	-- {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["Alliance: the amulet from the second pass goes to {npc:244517}: ride west across the foothills and north up the valley to {area:16848}, about four minutes, then back up to the Summit."] = "Альянс: амулет со второго захода принимает {npc:244517}. Скачите на запад через предгорья, затем на север вверх по долине. До зоны {area:16848} около четырёх минут. Затем поднимайтесь обратно на Вершину.",

	-- Step 166: To the Summit of Eternity
	-- {npc:244517} Sefira Everbright · {npc:254915} Thisalee Crow
	["{npc:244517}: for {npc:254915} at the Summit, next"] = "{npc:244517} даёт задание. Дальше вас ждёт {npc:254915} на Вершине.",

	-- Step 167: To the Summit of Eternity
	-- {npc:244511} Zet'gan · {npc:254915} Thisalee Crow
	["{npc:244511}: for {npc:254915} at the Summit, next"] = "{npc:244511} даёт задание. Дальше вас ждёт {npc:254915} на Вершине.",

	-- Step 168: Zet'gan
	-- {quest:92446} Head Scratcher
	["{quest:92446}'s claws"] = "Когти для задания {quest:92446}",

	-- Step 169: Tiala Whitemane
	-- {area:16849} Summit of Eternity · {npc:40833} Tiala Whitemane · {npc:254915} Thisalee Crow
	["Back up to the {area:16849}: {npc:40833} waits indoors next to {npc:254915}."] = "Поднимайтесь обратно в лагерь {area:16849}. В доме вас ждёт {npc:40833}, рядом — {npc:254915}.",

	-- Step 170: Thisalee Crow
	-- {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane
	["{npc:254915}, next to {npc:40833} at the Summit."] = "На Вершине вас ждёт {npc:254915}, рядом стоит {npc:40833}.",

	-- Step 171: Cleansing Winds
	-- plural, as words: Mountain Squallclimbers = {npc:249491} Mountain Squallclimber · Wildbreath Chimaeroks = {npc:249490} Wildbreath Chimaerok
	["Hunt Mountain Squallclimbers (level 58) on the slopes east of the Summit camp and Wildbreath Chimaeroks (level 58) west and south-west of the Blackthorne camps, staying clear of the Blackthorne cultists and their elites to the north."] = "Охотьтесь на горных бурелазов (58-й уровень) на склонах к востоку от лагеря на Вершине и на дикодышащих химероков (58-й уровень) к западу и юго-западу от лагерей Чёрного Шипа. Держитесь подальше от культистов Чёрного Шипа и их элиты на севере.",

	-- Step 173: Arch Absolution
	-- {npc:264795} Marn Euhorn
	["Ride north-east to Archimonde's remains and let {npc:264795}'s incense ward the air around them, keeping west of the Blackthorne elites."] = "Скачите на северо-восток к останкам Архимонда, держась западнее элиты Чёрного Шипа. Пусть благовония, которые дал {npc:264795}, защитят воздух вокруг останков.",

	-- Step 176: The Blackthorne camps
	["The Blackthorne camps"] = "Лагеря Чёрного Шипа",
	-- {npc:260674} Ve'han Talongrasp · {npc:40833} Tiala Whitemane
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "Культисты Чёрного Шипа разбили лагеря на склонах к северо-востоку от Вершины. Они 60-го уровня, среди них есть элитные разведчики, жрецы и курьер. Выманивайте врагов осторожно. Здесь же стоит их предводитель {npc:260674} (элита, 60-й уровень) — не трогайте его. По гребню к северу от лагерей бродит Гансурок, элитная химера 61-го уровня.\nПосох, который дала {npc:40833}, снимает защиту с участника Пакта. Культисты и адепты засчитываются и для задания Тисали. Крис добывается с культистов, посох — с адептов, а семена шиповника лежат здесь же в лесу.",

	-- Step 177: The Blackthorne camps
	-- {npc:260674} Ve'han Talongrasp
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "Культисты Чёрного Шипа разбили лагеря на склонах к северо-востоку от Вершины. Они 60-го уровня, среди них есть элитные разведчики, жрецы и курьер. Выманивайте врагов осторожно. Здесь же стоит их предводитель {npc:260674} (элита, 60-й уровень) — не трогайте его. По гребню к северу от лагерей бродит Гансурок, элитная химера 61-го уровня.\nКрис добывается с культистов, посох — с адептов, а семена шиповника лежат здесь же в лесу.",

	-- Step 180: Fly to Everlook
	-- {area:2255} Everlook · {npc:41861} Fayran Elthas
	["Hearth back to {area:2255} (still bound from the start of this guide), or fly there with {npc:41861}."] = "Вернитесь в город {area:2255} камнем возвращения: он всё ещё привязан туда с начала гайда. Можно и долететь: вас отправит {npc:41861}.",

	-- Step 181: Innkeeper Vizzie
	-- {npc:11118} Innkeeper Vizzie · {area:2255} Everlook · {zone:1452} Winterspring
	["{npc:11118} is in {area:2255}'s inn. She has more mail for you in {zone:1452}, outside this guide."] = "{npc:11118} ждёт в таверне города {area:2255}. У неё для вас есть ещё почта для доставки в зоне {zone:1452}, но это уже за рамками гайда.",
}
