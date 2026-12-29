-- Russian (ruRU): the guide forever/class/shaman/call-of-air-alliance (forever/class/shaman/call-of-air-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94789} Call of Air
	["{quest:94789} and the Tempest's Weapons (Alliance)"] = "{quest:94789} и оружие Бури (Альянс)",
	-- {item:5178} Air Totem
	["The {item:5178} that lets you place air totems, then a weapon of your choice at 40."] = "{item:5178}, позволяющий ставить тотемы воздуха, затем оружие на выбор на 40-м уровне.",

	-- Step 1: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:259023} Veyric Thunderhame · {zone:1417} Arathi Highlands · {spell:10596} Nature Resistance · {item:5178} Air Totem
	["At 30 {npc:258098}, the shaman trainer in {zone:1455}, sends you to {npc:259023} in {zone:1417}. Your level 30 air totems (Grounding, {spell:10596}) need the {item:5178} he gives."] = "На 30-м уровне {npc:258098}, учитель шаманов ({zone:1455}), отправляет вас к персонажу {npc:259023} ({zone:1417}). Для ваших тотемов воздуха 30-го уровня («Тотем заземления», {spell:10596}) нужен {item:5178}, который он дает.",

	-- Step 2: Veyric Thunderhame
	-- {npc:259023} Veyric Thunderhame · {area:321} Hammerfall · {area:320} Refuge Pointe
	["{npc:259023} camps in the hills just west of {area:321}, the Horde town in the north-east of Arathi: mind its guards. Fly to {area:320} and head north-east."] = "{npc:259023} разбил лагерь в холмах чуть западнее города Орды {area:321} на северо-востоке Арати. Остерегайтесь городской стражи. Летите в {area:320}, затем направляйтесь на северо-восток.",
	-- {npc:259023} Veyric Thunderhame · {item:5178} Air Totem
	["{npc:259023}: your {item:5178}"] = "{npc:259023}: ваш {item:5178}",

	-- Step 3: Veyric Thunderhame
	-- {quest:96264} Elemental Aid · {npc:4421} Charlga Razorflank · {area:1717} Razorfen Kraul · {npc:259023} Veyric Thunderhame
	["{quest:96264} sends you to {npc:4421}, a level 33 elite at the end of {area:1717}: {npc:259023}'s next quest waits for 32."] = "Цель задания {quest:96264} — {npc:4421}, элитный противник 33-го уровня в конце подземелья {area:1717}. Следующее задание {npc:259023} даст только на 32-м уровне.",

	-- Step 4: Charlga Razorflank
	-- {area:1717} Razorfen Kraul · {zone:1413} Barrens · {npc:4421} Charlga Razorflank · {spell:8292} Chain Bolt · {spell:139} Renew · {item:274463} Tattered Note
	["{area:1717} is a five-player dungeon at the southern edge of the {zone:1413} (the arrow points at its entrance); {npc:4421} (level 33 elite) is its last boss. She casts {spell:8292}, {spell:139} on her allies and Purity; the {item:274463} drops only from her."] = "{area:1717} – подземелье для пяти игроков на южном краю зоны {zone:1413} (стрелка указывает на вход); {npc:4421} (элитный противник 33-го уровня) – его последний босс. Она применяет {spell:8292}, {spell:139} на союзников и «Чистоту»; {item:274463} падает только с нее.",
	-- {item:274463} Tattered Note · {npc:4421} Charlga Razorflank
	["{item:274463}, from {npc:4421}"] = "{item:274463}: с персонажа {npc:4421}",

	-- Step 6: Twisted Fire Totems
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem
	["Twisted Fire Totems"] = "Изуродованные тотемы огня",
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {npc:3560} Healing Ward
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem · Fire Nova Totems = {npc:5879} Fire Nova Totem
	["Five Twisted Fire Totems. The Stonevault troggs (Skullthumpers, Bonesnappers and Shamans, level 37-41) south of {area:338} in the {zone:1418} carry them; the Shamans drop Fire Nova Totems and a {npc:3560}, the Bonesnappers run for help when hurt. Respawn about five minutes."] = "Соберите пять искажённых тотемов огня. Они выпадают с троггов из племени Каменного Свода (дуболомов, костегрызов и шаманов 37–41-го уровня) к югу от {area:338} в зоне {zone:1418}. Шаманы ставят тотемы кольца огня и {npc:3560}, а раненые костегрызы бегут за подмогой. Трогги появляются снова примерно через пять минут.",

	-- Step 7: Twisted Earth Totems
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem
	["Twisted Earth Totems"] = "Изуродованные тотемы земли",
	-- {area:75} Stonard · {zone:1435} Swamp of Sorrows
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem · The Lost Ones = {npc:256028} The Lost One
	["Five Twisted Earth Totems. The Lost Ones (murlocs, level 34-39) north and north-east of {area:75} in the {zone:1435} carry them; most run for help when hurt."] = "Соберите пять искажённых тотемов земли. Они выпадают с Заблудших — мурлоков 34–39-го уровня к северу и северо-востоку от поселения {area:75} в зоне {zone:1435}. Большинство из них при ранении бежит за подмогой.",

	-- Step 8: Twisted Water Totems
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Twisted Water Totems"] = "Изуродованные тотемы воды",
	-- {area:496} Brackenwall Village · {zone:1445} Dustwallow Marsh
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Five Twisted Water Totems. The Mirefin murlocs (level 35-38) north-east of {area:496} in northern {zone:1445} carry them."] = "Соберите пять искажённых тотемов воды. Они выпадают с мурлоков из племени Болотного Плавника 35–38-го уровня на севере зоны {zone:1445}, к северо-востоку от {area:496}.",

	-- Step 9: Twisted Air Totems
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Twisted Air Totems"] = "Изуродованные тотемы воздуха",
	-- {area:2408} Shadowprey Village · {zone:1443} Desolace · {spell:9654} Jumping Lightning
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Five Twisted Air Totems. The Maraudine centaurs (level 36-40) north and north-east of {area:2408} in western {zone:1443} carry them; the Scouts drop one nearly every other kill. Wranglers Net and Disarm, Windchasers heal, Stormers throw {spell:9654}: pull one at a time. Respawn about five minutes."] = "Соберите пять искажённых тотемов воздуха. Они выпадают с кентавров из племени Мародин 36–40-го уровня на западе зоны {zone:1443}, к северу и северо-востоку от {area:2408}. Тотем есть почти у каждого второго разведчика. Пастухи бросают сети и обезоруживают, ветроловы лечат, а буревестники применяют заклинание {spell:9654}. Выманивайте кентавров по одному. Они появляются снова примерно через пять минут.",

	-- Step 11: The steam pools
	["The steam pools"] = "Паровые озера",
	-- {npc:259023} Veyric Thunderhame · {item:268582} Corrupted Totems · {zone:1441} Thousand Needles · {area:489} Thalanaar · {zone:1444} Feralas · {area:484} Freewind Post · {npc:216474} Ravaging Tempest · {item:212792} Eye of the Tempest
	["{npc:259023} hands over the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or the flight to {area:489} on the {zone:1444} border and east into the canyon. The totems at the steam pools north-west of {area:484} call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: one or two friends at least. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} выдаст вам {item:268582}. До зоны {zone:1441} путь неблизкий: плывите на корабле в Терамор и дальше езжайте по дороге на запад. Другой вариант — летите в {area:489} на границе зоны {zone:1444}, затем направляйтесь на восток в каньон. У дымящихся водоёмов к северо-западу от {area:484} тотемы призовут осквернённых элементалей, а затем появится {npc:216474}. Во время ритуала в бой вступят свинобразы из племени Иглогривых. Это групповое задание: возьмите с собой хотя бы одного-двух друзей. {item:212792} выпадает примерно с каждого второго убитого противника, и забрать его может каждый участник группы.",
	-- {item:212792} Eye of the Tempest · {npc:216474} Ravaging Tempest
	["{item:212792}, from the {npc:216474}"] = "{item:212792}: {npc:216474}",

	-- Step 13: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {zone:1416} Alterac Mountains · {area:272} Tarren Mill · {item:280607} Lightning's Grasp · {item:280605} Tidebringer's Claw · {item:280604} Rage of the Storm
	["{npc:6176} camps in the ruins in the east of {zone:1416}: from {area:272} follow the river east of town north into the hills. Pick your weapon: {item:280607}, {item:280605} or {item:280604}."] = "{npc:6176} разбил лагерь в руинах на востоке зоны {zone:1416}. Начните путь в городке {area:272}: выйдите к реке восточнее городка и идите вдоль неё на север, в холмы. Выберите оружие: {item:280607}, {item:280605} или {item:280604}.",
	-- {npc:6176} Bath'rah the Windwatcher · {item:280696} Elementalist's Guard
	["{npc:6176}: the {item:280696} and your weapon"] = "{npc:6176}: {item:280696} и ваше оружие",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Lost Ones in the north of the {zone:1435} carry the Twisted Earth Totems."] = "Изуродованные тотемы земли носят Заблудшие на севере зоны {zone:1435}.",
	-- ["The Maraudine centaurs of western {zone:1443} carry the Twisted Air Totems."] = "Изуродованные тотемы воздуха носят кентавры Мародин на западе зоны {zone:1443}.",
	-- ["The Mirefin murlocs of northern {zone:1445} carry the Twisted Water Totems."] = "Изуродованные тотемы воды носят мурлоки из племени Болотного Плавника на севере зоны {zone:1445}.",
	-- ["The Stonevault troggs in the south of the {zone:1418} carry the Twisted Fire Totems."] = "Изуродованные тотемы огня носят трогги из племени Каменного Свода на юге зоны {zone:1418}.",
	-- ["{npc:259023} camps in the northern hills of {zone:1417}."] = "{npc:259023} стоит лагерем в северных холмах зоны {zone:1417}.",
	-- ["{npc:259023} hands you the {item:268582}: place them at the steam pools of {zone:1441} and defeat the {npc:216474} they call. {quest:96135} is an elite quest: grouping up is advised."] = "{npc:259023} дает вам {item:268582}: установите их у паровых озер ({zone:1441}) и победите того, кого они призовут: {npc:216474}. {quest:96135} – элитное задание: лучше собрать группу.",
	-- ["{npc:6176} camps in the east of {zone:1416}, north-east of {area:272}."] = "{npc:6176} стоит лагерем на востоке зоны {zone:1416}, к северо-востоку от места {area:272}.",
}
