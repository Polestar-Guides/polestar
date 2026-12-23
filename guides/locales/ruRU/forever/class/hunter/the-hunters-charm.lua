-- Russian (ruRU): the guide forever/class/hunter/the-hunters-charm (forever/class/hunter/the-hunters-charm.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {area:1417} Sunken Temple
	["Experience at 50 through {zone:1447} and the {area:1417}; Classic's item choice may be gone on Forever."] = "Опыт на 50-м уровне: {zone:1447} и {area:1417}; в Forever выбора предмета из Classic может не быть.",
	["Experience"] = "Опыт",

	-- Step 1: The Hunter's Charm (Alliance)
	-- {quest:8151} The Hunter's Charm
	["{quest:8151} (Alliance)"] = "{quest:8151} (Альянс)",
	-- {npc:5516} Ulfir Ironbeard · {zone:1453} Stormwind · {object:28027} Dwarven District · {npc:5116} Olmin Burningbeard · {zone:1455} Ironforge · {object:32390} Hall of Arms · {zone:1457} Darnassus
	["At 50 any Alliance hunter trainer offers it: {npc:5516} in {zone:1453}'s {object:28027}, {npc:5116} in {zone:1455}'s {object:32390} or Dorion in {zone:1457}' Cenarion Enclave."] = "На 50-м уровне его дает любой учитель охотников Альянса: {npc:5516} ({zone:1453}, {object:28027}), {npc:5116} ({zone:1455}, {object:32390}) или Дорион ({zone:1457}, Анклав Кенария).",

	-- Step 2: The Hunter's Charm (Horde)
	-- {quest:8151} The Hunter's Charm
	["{quest:8151} (Horde)"] = "{quest:8151} (Орда)",
	-- {npc:3352} Ormak Grimshot · {zone:1454} Orgrimmar · {object:172958} Valley of Honor · {npc:3039} Holt Thunderhorn · {area:1641} Hunter Rise · {zone:1456} Thunder Bluff
	["At 50 any Horde hunter trainer offers it: {npc:3352} in {zone:1454}'s {object:172958} or {npc:3039} on {area:1641} in {zone:1456}."] = "На 50-м уровне его дает любой учитель охотников Орды: {npc:3352} ({zone:1454}, {object:172958}) или {npc:3039} ({area:1641}, {zone:1456}).",

	-- Step 3: Ogtinc
	-- {npc:8405} Ogtinc · {area:1221} Ruins of Eldarath · {zone:1447} Azshara · {area:3137} Talrendis Point · {area:1237} Valormok
	["{npc:8405} lives on a raised spot on the cliffs at the north-east rim of the {area:1221}, west-central {zone:1447}. Keep to the high ridges around the ruins: the pit below does not lead up to him. Alliance: fly to {area:3137}; Horde: fly to {area:1237}, a short ride west of him."] = "{npc:8405} живёт на возвышении среди скал. Ориентир — {area:1221}: вам нужен северо-восточный край руин в центрально-западной части зоны {zone:1447}. Держитесь высоких гребней вокруг руин: из ямы внизу к нему не подняться. Альянс: ваш пункт назначения — {area:3137}. Орда: летите в {area:1237}, оттуда до него недалеко на восток верхом.",

	-- Step 4: Courser Antlers
	-- {zone:1447} Azshara · {area:1220} Thalassian Base Camp · {area:1237} Valormok · {area:1234} Lake Mennar
	-- plural, as words: Perfect Courser Antlers = {item:20017} Perfect Courser Antler · Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["You need two Perfect Courser Antlers. Mosshoof Coursers (level 52-53, deer) graze all over {zone:1447} and drop one about one kill in twelve, so expect two dozen kills. Good herds: north of the {area:1220} in the north, and the hills north-east and south-east of {area:1237}; the {area:1234} area also has elite giants and dragonkin. They Enrage at 30% health. Coursers share spawn points with the Thunderhead hippogryphs: if none are around, kill the hippogryphs and coursers may spawn instead. Respawn is about five and a half minutes."] = "Вам нужны два великолепных рога бегового оленя. Мохоногие олени 52–53-го уровня, которые пасутся по всей зоне {zone:1447}. Рог выпадает примерно с каждого двенадцатого: рассчитывайте примерно на 24 убийства. Хорошие стада есть на севере: ориентир — {area:1220}, ищите севернее. Ещё одно хорошее место — холмы к северо-востоку и юго-востоку от {area:1237}. Другой ориентир — {area:1234}: в этом районе встречаются также элитные великаны и дракониды. При 30% здоровья олени впадают в ярость. Они появляются в тех же местах, что и громоголовые гиппогрифы: если оленей нет, убивайте гиппогрифов — вместо них могут появиться олени. Время возрождения — около пяти с половиной минут.",
	-- {item:20017} Perfect Courser Antler
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["{item:20017}, from Mosshoof Coursers"] = "{item:20017} — с мохоногих оленей",

	-- Step 6: Wavethrashing
	-- {item:20087} Wavethrasher Scales · {zone:1447} Azshara · {area:1229} Tower of Eldara · {spell:1494} Track Beasts
	-- plural, as words: Young Wavethrashers = {npc:6347} Young Wavethrasher · Great Wavethrashers = {npc:6349} Great Wavethrasher
	["You need six {item:20087}. Wavethrashers (three-headed sea beasts) live along {zone:1447}'s coasts, mostly underwater: the Young Wavethrashers (level 51-52) of the north-east shore drop a scale about one kill in three, the Wavethrashers (52-53) of the east coast by the {area:1229} about as often (a few walk the beach there), the Great Wavethrashers (53-54) of the south-east shore about one in seven. {spell:1494} does not show them; fight them where you can breathe, and bring water breathing if you can. Elite sharks swim the deeper water."] = "Вам нужна {item:20087} — 6 штук. Волношлёпы — трёхголовые морские звери, обитающие вдоль берегов зоны {zone:1447}, в основном под водой. На северо-восточном берегу чешуя выпадает примерно с каждого третьего молодого волношлёпа (51–52-й уровень). Примерно такой же шанс у волношлёпов 52–53-го уровня на восточном побережье, ориентир — {area:1229}; несколько из них ходят по пляжу. На юго-восточном берегу чешуя выпадает примерно с каждого седьмого большого волношлёпа (53–54-й уровень). {spell:1494} их не показывает. Сражайтесь там, где можно дышать, и по возможности запаситесь средством для подводного дыхания. На глубине плавают элитные акулы.",

	-- Step 8: Morphaz in the Sunken Temple
	-- {area:1417} Sunken Temple
	["Morphaz in the {area:1417}"] = "Морфаз. Локация: {area:1417}",
	-- {area:1417} Sunken Temple · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {area:75} Stonard · {area:1438} Nethergarde Keep · {area:42} Darkshire · {npc:5710} Jammal'an the Prophet · {spell:12533} Acid Breath · {spell:11019} Wing Flap
	["Morphaz is an elite green drake (level 52) inside the {area:1417}, a five-player dungeon: needs a group of five. The temple stands in the {area:74} in eastern {zone:1435}: climb its outer steps, dive into the flooded hall and follow the stairs down to the entrance. Horde: fly to {area:75}; Alliance: fly to {area:1438} or {area:42} and ride on. He is not there when you arrive: first kill the six troll guardians on the platforms around the upper ring, which opens the way down to {npc:5710} in the Pit of Sacrifice. Jammal'an's death brings out two drakes, Weaver and Dreamscythe (pull them one at a time); when both are dead, Morphaz and Hazzas appear together and cannot be split. Clear the dragonkin around the pit first, because they call for help. Morphaz uses {spell:12533} and {spell:11019}. The tooth always drops. Warriors in the group may want the same run for the voodoo feathers of the balcony trolls."] = "Морфаз — элитный зелёный дракон 52-го уровня. Он обитает в подземелье {area:1417}, куда нужна группа из пяти игроков. Ориентир — {area:74} на востоке зоны {zone:1435}: храм стоит в озере. Поднимитесь по наружным ступеням, нырните в затопленный зал и спускайтесь по лестнице до входа. Орда: летите в город {area:75}. Альянс: летите до точки {area:1438} или {area:42}, дальше — верхом. Сразу Морфаза не будет. Сначала убейте шестерых троллей-стражей на площадках по верхнему кольцу. Тогда откроется путь вниз, в Яму Жертвоприношений, где вас ждёт {npc:5710}. После смерти Джаммал'ана появятся два дракона — Ткачик и Жнец Снов. Выманивайте их по одному. Когда оба погибнут, вместе появятся Морфаз и Хаззас; разделить их нельзя. Заранее убейте драконидов вокруг ямы: они зовут на помощь. Морфаз использует {spell:12533} и {spell:11019}. Зуб выпадает всегда. Воинам в группе за этот же поход могут понадобиться перья вуду с троллей на балконах.",
	-- {item:20019} Tooth of Morphaz · {area:1417} Sunken Temple
	["{item:20019}, inside the {area:1417}"] = "{item:20019}, внутри подземелья {area:1417}",

	-- Step 9: The Green Drake
	-- {item:19991} Devilsaur Eye · {item:19992} Devilsaur Tooth · {item:20083} Hunting Spear
	["In Classic Ogtinc let you choose the {item:19991}, the {item:19992} or the {item:20083} here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in."] = "В Classic Огтинк предлагал здесь награду на выбор: {item:19991}, {item:19992} или {item:20083}. По списку изменений Forever выбора больше нет, хотя на странице задания всё ещё указаны три награды без названий. Перед сдачей проверьте окно наград.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Experience at 50 through {zone:1447} and the {area:1417}; Forever removed the Classic item choice."] = "Опыт на 50-м уровне: {zone:1447} и {area:1417}; в Forever убрали выбор предмета из Classic.",
	-- ["Morphaz is an elite dragon boss inside the {area:1417}, a five-player dungeon: bring a group. The temple stands in the middle of the {area:74}; swim down into it to reach the entrance. Horde: fly to {area:75}; Alliance: fly to {area:42} or {area:1438} and ride on."] = "Морфаз — элитный босс-дракон внутри подземелья {area:1417} для пяти игроков: возьмите группу. Храм стоит посреди места {area:74}; нырните в него, чтобы добраться до входа. Орда: летите сюда: {area:75}; Альянс: летите сюда: {area:42} или {area:1438}, а дальше верхом.",
	-- ["Mosshoof Coursers graze all over {zone:1447}; one in a dozen or so drops a pair of Perfect Courser Antlers."] = "Мохоногие олени пасутся по всей зоне {zone:1447}; примерно с одного из дюжины падает пара великолепных рогов бегового оленя.",
	-- ["Wavethrashers crawl along {zone:1447}'s coasts: Young Wavethrashers on the north-east shore and Wavethrashers on the east coast drop the scales about twice as often as the Great Wavethrashers of the south shore."] = "Волношлепы ползают по побережьям зоны {zone:1447}: молодые волношлепы на северо-восточном берегу и волношлепы на восточном побережье оставляют чешую примерно вдвое чаще, чем большие волношлепы южного берега.",
	-- ["{npc:8405} lives atop the cliffs north-east of the {area:1221}. Alliance: fly to {area:3137}; Horde: fly to {area:1237}."] = "{npc:8405} живет на вершине утесов к северо-востоку от места {area:1221}. Альянс: летите сюда: {area:3137}; Орда: летите сюда: {area:1237}.",
}
