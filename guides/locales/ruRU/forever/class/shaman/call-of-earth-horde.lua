-- Russian (ruRU): the guide forever/class/shaman/call-of-earth-horde (forever/class/shaman/call-of-earth-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:1516} Call of Earth
	["{quest:1516} (Horde)"] = "{quest:1516} (Орда)",
	-- {item:5175} Earth Totem · {spell:8071} Stoneskin Totem
	["Your {item:5175}: without it no earth totem can be cast. {spell:8071} comes with it at level 4."] = "Ваш {item:5175}: без него нельзя использовать ни один тотем земли. Вместе с ним на 4-м уровне становится доступен {spell:8071}.",

	-- Step 1: Canaga Earthcaller
	-- {npc:5887} Canaga Earthcaller · {area:363} Valley of Trials
	["{npc:5887} stands just outside the Den, the cave in the middle of the {area:363}. The quest opens at level 4."] = "{npc:5887} стоит снаружи, у входа в Логово — пещеру в центре зоны {area:363}. Задание доступно с 4-го уровня.",

	-- Step 2: Felstalker Hooves
	["Felstalker Hooves"] = "Копыта ловцов Скверны",
	-- {area:365} Burning Blade Coven · {npc:3102} Felstalker
	-- plural, as words: Felstalkers = {npc:3102} Felstalker · Vile Familiars = {npc:3101} Vile Familiar
	["Felstalkers (level 3-4) prowl the slope below the {area:365}, the cave in the north of the valley, and just inside its mouth among the Vile Familiars. Nearly every {npc:3102} drops a hoof (four kills in five); they respawn in a little over three minutes."] = "Ловцы Скверны (3–4-й уровень) бродят по склону ниже пещеры {area:365} на севере долины и внутри, у самого входа, среди злобных фамилиаров. Почти каждый {npc:3102} оставляет копыто (четыре из пяти). Ловцы появляются вновь чуть больше чем через три минуты.",

	-- Step 3: Canaga Earthcaller
	-- {npc:5887} Canaga Earthcaller · {quest:1462} Earth Sapta
	["Back to {npc:5887} outside the Den. She hands you the {quest:1462}: do not drink it yet."] = "Вернитесь ко входу в Логово. Снаружи вас ждёт {npc:5887}. Она даст вам напиток {quest:1462}. Пока не пейте его.",

	-- Step 4: Lost the Earth Sapta?
	-- {quest:1463} Earth Sapta
	["Lost the {quest:1463}?"] = "Пропала {quest:1463}?",
	-- {quest:1463} Earth Sapta · {npc:5887} Canaga Earthcaller
	["Only if the {quest:1463} is gone from your bags (drunk away from the rock, or sold): {npc:5887} gives you another."] = "Только если из сумок пропала {quest:1463} (вы выпили её не у камня или продали), {npc:5887} даст вам ещё одну.",
	-- {npc:5887} Canaga Earthcaller · {quest:1463} Earth Sapta
	["{npc:5887}: a new {quest:1463}"] = "{npc:5887}: ещё одна {quest:1463}",

	-- Step 5: Spirit Rock
	-- {area:639} Spirit Rock · {area:638} Hidden Path · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["{area:639} sits on a ledge in the hills just south of the Den. The {area:638} up starts at the foot of the hills south-west of the Den, between two idle peons; it climbs south-west into the hills, then bends back east to the rock. Stand right beside the stone and drink the {item:6635}: the {npc:5891} appears for a short while, so speak to it at once (walk almost under it if it does not answer). Coming back, you can drop down the ledge towards the Den instead of walking the path."] = "{area:639} стоит на уступе в холмах чуть южнее Логова. Наверх ведёт {area:638}. Она начинается между двумя праздными батраками у подножия холмов к юго-западу от Логова, ведёт вверх на юго-запад, а затем поворачивает обратно на восток, к камню. Встаньте вплотную к камню и выпейте напиток {item:6635}. Ненадолго появится {npc:5891}: сразу поговорите с ним (если не отвечает, подойдите почти под него). На обратном пути можно спрыгнуть с уступа в сторону Логова, чтобы не идти по тропе.",
	-- {item:6635} Earth Sapta · {area:639} Spirit Rock
	["{item:6635}, beside {area:639}"] = "{item:6635}: выпейте там, где стоит {area:639}",
	-- {item:6656} Rough Quartz
	["it hands you the {item:6656}: keep it"] = "Вам достанется {item:6656}. Сохраните его.",

	-- Step 6: Canaga Earthcaller
	-- {item:6656} Rough Quartz · {npc:5887} Canaga Earthcaller · {item:5175} Earth Totem
	["Bring the {item:6656} back to {npc:5887} outside the Den. Keep the {item:5175} she gives you in your bags for good: every earth totem needs it."] = "Вернитесь ко входу в Логово и передайте {item:6656} той, кто ждёт вас снаружи: это {npc:5887}. Взамен вы получите {item:5175}. Всегда носите его в сумках: без него не поставить ни одного тотема земли.",
	-- {npc:5887} Canaga Earthcaller · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5887}: {spell:8071} and your {item:5175}"] = "{npc:5887}: {spell:8071} и ваш {item:5175}",
	["the level 4 shaman spells"] = "Заклинания шамана 4-го уровня",

	-- Step 7: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache
	["{npc:5888} stands in {area:221}. She may show no quest mark over her head: speak to her anyway. The quest opens at level 4."] = "{npc:5888} находится в {area:221}. Даже если над ней нет значка задания, поговорите с ней. Задание доступно с 4-го уровня.",

	-- Step 8: Ritual Salve
	-- {area:358} Brambleblade Ravine · {spell:403} Lightning Bolt
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["The Bristleback Shamans (level 3-4) stand among the quilboar huts of {area:358}, east of the camp, and throw the odd {spell:403}. Four kills in five drop a salve; they respawn in about four minutes."] = "Шаманы из племени Дыбогривов (3–4-й уровень) стоят среди хижин свинобразов в зоне {area:358} к востоку от лагеря и изредка применяют заклинание {spell:403}. Мазь выпадает с четырёх шаманов из пяти. Шаманы появляются вновь примерно через четыре минуты.",

	-- Step 9: Seer Ravenfeather
	-- {area:221} Camp Narache · {quest:1462} Earth Sapta
	["Back to the Seer in {area:221}. She hands you the {quest:1462}: do not drink it yet."] = "Вернитесь к провидице в {area:221}. Она даст вам напиток {quest:1462}. Пока не пейте его.",

	-- Step 10: Lost the Earth Sapta?
	-- {quest:1462} Earth Sapta
	["Lost the {quest:1462}?"] = "Пропала {quest:1462}?",
	-- {quest:1462} Earth Sapta
	["Only if the {quest:1462} is gone from your bags: the Seer gives you another."] = "Только если из сумок пропала {quest:1462}, провидица даст вам ещё одну.",
	-- {npc:5888} Seer Ravenfeather · {quest:1462} Earth Sapta
	["{npc:5888}: a new {quest:1462}"] = "{npc:5888}: ещё одна {quest:1462}",

	-- Step 11: Kodo Rock
	-- {area:637} Kodo Rock · {npc:2991} Greatmother Hawkwind · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["{area:637} is a small pillar on a low mound due east of {npc:2991}'s well, east of the camp; it only shows from about fifteen yards away, and hostile boars graze around it. Stand beside it and drink the {item:6635}, then speak to the {npc:5891} before it fades (drink again if it does)."] = "{area:637} — небольшой столб на низком холме строго к востоку от колодца, который принадлежит {npc:2991}, к востоку от лагеря. Столб становится виден лишь примерно с пятнадцати ярдов. Вокруг пасутся враждебные кабаны. Встаньте рядом со столбом и выпейте напиток {item:6635}. Появится {npc:5891}: поговорите с ним, пока оно не исчезло (если исчезнет, выпейте ещё раз).",
	-- {item:6635} Earth Sapta · {area:637} Kodo Rock
	["{item:6635}, beside {area:637}"] = "{item:6635}: выпейте там, где стоит {area:637}",

	-- Step 12: Seer Ravenfeather
	-- {item:6656} Rough Quartz · {item:5175} Earth Totem
	["Bring the {item:6656} back to the Seer. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "Вернитесь к провидице и передайте ей {item:6656}. Всегда носите в сумках {item:5175}: без него не поставить ни одного тотема земли.",
	-- {npc:5888} Seer Ravenfeather · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {spell:8071} and your {item:5175}"] = "{npc:5888}: {spell:8071} и ваш {item:5175}",

	-- Step 13: Windshaper Boro
	-- {npc:251374} Windshaper Boro · {area:16635} Thendal Village
	["{npc:251374}, the shaman trainer, stands in {area:16635}. The quest opens at level 3."] = "{npc:251374}, учитель шаманов, находится в {area:16635}. Задание доступно с 3-го уровня.",

	-- Step 14: Signet of Akir
	-- {item:251924} Signet of Akir · {npc:252095} Hanaa Nightwind
	["Any Al'Aketh cultist can carry the {item:251924}: the Converts (level 2-3) around the standing stones just east of the village, or the Brutes and Neophytes (level 4) in the camp beyond {npc:252095}, south-west of the village. Keep killing until one drops it."] = "{item:251924} может выпасть с любого культиста Ал'Акета. Новообращённые (2–3-й уровень) стоят у каменных столбов чуть восточнее деревни. Громилы и неофиты (4-й уровень) — в лагере к юго-западу от деревни, за тем местом, где стоит {npc:252095}. Убивайте культистов, пока не выпадет перстень.",

	-- Step 15: Windshaper Boro
	-- {area:16635} Thendal Village · {quest:1462} Earth Sapta
	["Back to Boro in {area:16635}. He hands you the {quest:1462}: do not drink it yet."] = "Вернитесь к Боро в {area:16635}. Он даст вам напиток {quest:1462}. Пока не пейте его.",

	-- Step 16: The Rise of Spirits
	-- {area:16988} Rise of Spirits
	["The {area:16988}"] = "{area:16988}",
	-- {area:16988} Rise of Spirits · {item:6635} Earth Sapta · {npc:251166} Minor Manifestation of Earth
	["The {area:16988} is the hilltop shrine north-east of Boro: the path up starts on the hill just above the clearing where the flies were. Drink the {item:6635} beside the shrine and speak to the {npc:251166} before it fades."] = "{area:16988} — святилище на вершине холма к северо-востоку от Боро. Тропа наверх начинается на склоне чуть выше поляны, где были мухи. У святилища выпейте напиток {item:6635}. Появится {npc:251166}: поговорите с ним, пока оно не исчезло.",
	-- {item:6635} Earth Sapta
	["{item:6635}, beside the shrine"] = "{item:6635}: выпейте у святилища",

	-- Step 17: Windshaper Boro
	-- {item:6656} Rough Quartz · {item:5175} Earth Totem
	["Bring the {item:6656} back to Boro. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "Вернитесь к Боро и передайте ему {item:6656}. Всегда носите в сумках {item:5175}: без него не поставить ни одного тотема земли.",
	-- {npc:251374} Windshaper Boro · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:251374}: {spell:8071} and your {item:5175}"] = "{npc:251374}: {spell:8071} и ваш {item:5175}",
}
