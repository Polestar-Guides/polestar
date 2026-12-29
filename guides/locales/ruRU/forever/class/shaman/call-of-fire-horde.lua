-- Russian (ruRU): the guide forever/class/shaman/call-of-fire-horde (forever/class/shaman/call-of-fire-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:1522} Call of Fire
	["{quest:1522} (Horde)"] = "{quest:1522} (Орда)",
	-- {item:5176} Fire Totem · {spell:3599} Searing Totem · {item:263412} Totem of Charged Flames
	["Your {item:5176} for every fire totem, {spell:3599} with it, and Forever's {item:263412}."] = "Ваш {item:5176} для всех тотемов огня, {spell:3599} с его помощью и {item:263412} сервера Forever.",

	-- Step 1: Swart
	-- {npc:3173} Swart · {area:362} Razor Hill · {npc:5907} Kranal Fiss · {zone:1413} Barrens · {npc:5892} Searn Firewarder · {zone:1454} Orgrimmar
	["At 10 {npc:3173}, the shaman trainer on the east side of {area:362}, sends you to {npc:5907} in the {zone:1413}. Already carry {npc:5892}'s letter from {zone:1454}? It goes to {npc:5907} too: skip {npc:3173}."] = "На 10-м уровне вас направит дальше {npc:3173}, учитель шаманов в восточной части поселения {area:362}. Вас ждёт {npc:5907} в зоне {zone:1413}. Уже несёте письмо, которое дал {npc:5892} в городе {zone:1454}? Адресат тот же — {npc:5907}. Шаг «{npc:3173}» пропустите.",

	-- Step 2: Narm Skychaser
	-- {npc:3066} Narm Skychaser · {area:222} Bloodhoof Village · {npc:5907} Kranal Fiss · {zone:1413} Barrens · {npc:5906} Xanis Flameweaver · {zone:1456} Thunder Bluff
	["At 10 {npc:3066}, the shaman trainer in {area:222}, sends you to {npc:5907} in the {zone:1413}. Already carry {npc:5906}'s letter from {zone:1456}? It goes to {npc:5907} too: skip Narm."] = "На 10-м уровне вас направит дальше {npc:3066}, учитель шаманов. Его местонахождение — {area:222}. Вас ждёт {npc:5907} в зоне {zone:1413}. Уже несёте письмо, которое дал {npc:5906} в городе {zone:1456}? Адресат тот же — {npc:5907}. К Нарму идти не нужно.",

	-- Step 3: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {zone:1411} Durotar · {area:1704} Grol'dom Farm · {area:379} Far Watch Post · {zone:1440} Ashenvale
	["{npc:5907} is not in the Crossroads: take the road north from the Crossroads and fork east towards {zone:1411}; past {area:1704} he paces by a tall tower east of the road (from {zone:1411}: over the Southfury bridge, past {area:379}). If you reach {zone:1440} you went too far."] = "{npc:5907} не в Перекрёстке. Выходите из Перекрёстка по дороге на север, на развилке сверните на восток в сторону зоны {zone:1411}. Когда позади останется {area:1704}, ищите его у высокой башни к востоку от дороги: он ходит рядом. Если идёте из зоны {zone:1411}, перейдите мост через реку Строптивую и идите дальше, пока позади не останется {area:379}. Если вы уже в зоне {zone:1440}, то зашли слишком далеко.",

	-- Step 4
	-- {npc:5907} Kranal Fiss · {npc:3173} Swart
	["{npc:5907}: {npc:3173}'s letter"] = "{npc:5907}: письмо, которое дал {npc:3173}",

	-- Step 5
	-- {npc:5907} Kranal Fiss · {npc:5892} Searn Firewarder
	["{npc:5907}: {npc:5892}'s letter"] = "{npc:5907}: письмо, которое дал {npc:5892}",

	-- Step 6
	-- {npc:5907} Kranal Fiss · {npc:3066} Narm Skychaser
	["{npc:5907}: {npc:3066}'s letter"] = "{npc:5907}: письмо, которое дал {npc:3066}",

	-- Step 7
	-- {npc:5907} Kranal Fiss · {npc:5906} Xanis Flameweaver
	["{npc:5907}: {npc:5906}'s letter"] = "{npc:5907}: письмо, которое дал {npc:5906}",

	-- Step 8: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {item:6653} Torch of the Dormant Flame
	["{npc:5907} hands you the {item:6653}: keep it until the end of the chain."] = "{npc:5907} даст вам {item:6653}. Сохраните факел до конца цепочки заданий.",

	-- Step 9: Telf Joolam
	-- {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Back east over the bridge, then south along the {zone:1411} bank of the river to where the mountains meet the water. The trail up starts at the foot of the mountain beside a small dark stone carved with symbols, near the quilboar camp; it is narrow, and a slip costs fall damage. {npc:5900} keeps the shrine at the top."] = "Вернитесь по мосту на восток, затем идите на юг вдоль реки по берегу со стороны зоны {zone:1411}, пока горы не подступят к воде. У подножия горы, неподалёку от лагеря иглогривов, ищите небольшой тёмный камень с высеченными знаками. Рядом начинается узкая тропа наверх. Ступайте осторожно: если сорвётесь, получите урон от падения. На вершине {npc:5900} охраняет святилище.",

	-- Step 10: Fire Tar
	-- {item:5026} Fire Tar
	-- plural, as words: Fireballs = {spell:133} Fireball
	["The Razormane casters north-east of the Crossroads drop the {item:5026} three times in four: Water Seekers and Thornweavers (level 10-11), Geomancers (level 12-13, they throw Fireballs and run for help when hurt) and Mystics (level 13-14, they heal themselves at low health). Pull them one at a time."] = "С заклинателей из племени Дыбогривов к северо-востоку от Перекрёстка в трёх случаях из четырёх выпадает {item:5026}. Подойдут водоискатели и терноплёты (10–11-й уровень), геоманты (12–13-й уровень, бросают огненные шары и, получив урон, бегут за подмогой) и мистики (13–14-й уровень, исцеляют себя, когда у них мало здоровья). Выманивайте их по одному.",

	-- Step 11: Reagent Pouch
	-- {spell:348} Immolate · {area:371} Dustwind Cave · {area:362} Razor Hill · {area:817} Skull Rock · {zone:1454} Orgrimmar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["The Burning Blade Cultists (level 10-11, they call imps and cast {spell:348}) live deep in {area:371} north of {area:362}: climb the ramp just north-east of town and stay on the high ground above the ravines. The orcs at the cave mouth are not cultists; the cultists are further in, off to the left. Three kills in four drop a pouch. {area:817} by {zone:1454} is the wrong cave."] = "Сектанты Пылающего Клинка (10–11-й уровень) призывают бесов и применяют {spell:348}. Их логово — {area:371} к северу от поселения {area:362}. Поднимитесь по склону чуть северо-восточнее поселения и держитесь на возвышенности над оврагами. Орки у входа в пещеру — не сектанты. Ищите сектантов глубже внутри, слева. Мешочек выпадает с трёх сектантов из четырёх. {area:817} у города {zone:1454} — не та пещера.",

	-- Step 12: Telf Joolam
	-- {npc:5900} Telf Joolam · {quest:1464} Fire Sapta
	["Back up the trail to {npc:5900}. He makes the {quest:1464} from the tar and the pouch and hands it to you with the torch: keep both."] = "Вернитесь вверх по тропе туда, где стоит {npc:5900}. Из смолы и мешочка он приготовит зелье {quest:1464} и даст его вам вместе с факелом. Сохраните и зелье, и факел.",

	-- Step 13: Lost the Fire Sapta?
	-- {quest:1464} Fire Sapta
	["Lost the {quest:1464}?"] = "Пропала {quest:1464}?",
	-- {quest:1464} Fire Sapta · {npc:5900} Telf Joolam
	["Only if the {quest:1464} is gone from your bags: {npc:5900} gives you another."] = "Только если из сумок пропала {quest:1464}: {npc:5900} даст вам новую.",
	-- {npc:5900} Telf Joolam · {quest:1464} Fire Sapta
	["{npc:5900}: a new {quest:1464}"] = "{npc:5900}: новая {quest:1464}",

	-- Step 14: The Minor Manifestation of Fire
	-- {npc:5893} Minor Manifestation of Fire
	["The {npc:5893}"] = "{npc:5893}",
	-- {item:6636} Fire Sapta · {object:63674} Shaman Shrine · {spell:8017} Rockbiter Weapon · {spell:8042} Earth Shock · {item:6655} Glowing Ember
	["Drink the {item:6636} beside the {object:63674}, the big grey stone just below the summit, then climb to the plateau. Of the fire elementals there only the one in the middle can be attacked: it is level 12, immune to fire and grows stronger the longer the fight lasts, so open at once with {spell:8017} and {spell:8042} and leave the others alone. Its {item:6655} drops every time."] = "Выпейте зелье {item:6636} у большого серого камня чуть ниже вершины — это {object:63674}. Затем поднимитесь на плато. Из огненных элементалей там можно атаковать только того, что в центре. Он 12-го уровня, невосприимчив к огню и становится сильнее, чем дольше длится бой. Сразу используйте {spell:8017} и {spell:8042}, остальных не трогайте. С него всегда выпадает {item:6655}.",
	-- {item:6636} Fire Sapta · {object:63674} Shaman Shrine
	["{item:6636}, beside the {object:63674}"] = "{item:6636} — рядом с объектом «{object:63674}»",

	-- Step 15: The Brazier of the Dormant Flame
	-- {object:61934} Brazier of the Dormant Flame
	["The {object:61934}"] = "{object:61934}",
	-- {object:61934} Brazier of the Dormant Flame · {item:277329} Torch of Eternal Flame
	["The {object:61934} on the plateau takes the ember with the torch in the bags. The next quest, the lit {item:277329}, does not open by itself: it takes a second click."] = "На плато вас ждёт {object:61934}. Чтобы отдать уголёк, держите факел в сумках. Следующее задание — зажжённый {item:277329} — само не откроется: нажмите на жаровню ещё раз.",

	-- Step 16: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {item:5176} Fire Totem
	["Down the trail, back over the bridge to {npc:5907} by his tower. Keep the {item:5176} in your bags for good: every fire totem needs it."] = "Спуститесь по тропе и вернитесь через мост. У своей башни вас ждёт {npc:5907}. Пусть {item:5176} всегда лежит в сумках: без него не поставить ни один тотем огня.",
	-- {npc:5907} Kranal Fiss · {spell:3599} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:5907}: {spell:3599}, your {item:5176} and the {item:263412}"] = "{npc:5907}: {spell:3599}, ваш {item:5176} и {item:263412}",

	-- Step 17: Sessaria Skystride
	-- {npc:252382} Sessaria Skystride · {npc:251968} Ayessa Dawnsinger · {area:16638} Valanaar · {item:6653} Torch of the Dormant Flame · {npc:254082} Aarnor Galestrike · {quest:97243} Call of Fire · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {spell:8050} Flame Shock · {npc:268605} Kuramaa
	["At 10 {npc:252382}, the shaman trainer beside {npc:251968} in {area:16638}, hands you the {item:6653} ({npc:254082} offers the same quest). Already left the isle? A {quest:97243} sends you back to them: take the skycutter from the cliffs south of {area:17045}, north of {zone:1456}. Learn {spell:8050} from her now: {npc:268605}, later in the chain, only takes fire damage."] = "На 10-м уровне вас ждёт {npc:252382}, учитель шаманов. Рядом с ней стоит {npc:251968}, место — {area:16638}. Она выдаст предмет {item:6653} (то же задание предлагает {npc:254082}). Уже покинули остров? Задание {quest:97243} приведёт вас обратно к ним. Садитесь на небесный катер у скал: к северу от них — {area:17045}, к югу — {zone:1456}. Сразу выучите у неё {spell:8050}: дальше по цепочке вам встретится {npc:268605}, которому вредит только огонь.",

	-- Step 18: Olariaan Swiftburn
	-- {area:16638} Valanaar · {area:16663} Windfield Orchard · {npc:268592} Olariaan Swiftburn
	["The Shrine of Flames hides on the island's outer rim south-west of {area:16638}, just south-east of {area:16663}: {npc:268592} keeps it."] = "Святилище Пламени скрыто на краю острова. Если идти от {area:16638}, держите путь на юго-запад; ближайший ориентир к северо-западу от святилища — {area:16663}. Его хранитель — {npc:268592}.",

	-- Step 19: Skypriest Faladiel
	-- {npc:268602} Skypriest Faladiel · {area:16638} Valanaar · {area:16629} Shrine of Akir · {area:17675} East Pylon Watchtower
	["{npc:268602} (level 10, a turncoat Windshaper with a single spawn) holds the farm north-east past {area:16638}, just south of the {area:16629}, on the hill west of the falls north of the {area:17675}. Kill him and take his heart."] = "{npc:268602} — отступник из заклинателей ветра 10-го уровня, появляется только в одном месте. Идите на северо-восток мимо {area:16638} до его фермы. Чуть севернее фермы — {area:16629}. Ферма стоит на холме к западу от водопада, а к югу от водопада — {area:17675}. Убейте отступника и заберите его сердце.",

	-- Step 20: Olariaan Swiftburn
	-- {npc:268592} Olariaan Swiftburn
	["Back to {npc:268592} at the Shrine of Flames."] = "Вернитесь в Святилище Пламени. Там вас ждёт {npc:268592}.",

	-- Step 21: Kuramaa
	-- {object:660848} Kuramaa's Stump (no name in this language: may be words) · {area:16638} Valanaar · {npc:268605} Kuramaa · {spell:8050} Flame Shock
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["{object:660848} is the twisted stump on the hilltop by the Shen'dar Highlands Anchor Pylon, west of {area:16638}, in the hills south of the Windsong Crawlers' lakes. Knock on it to call {npc:268605} (level 10). The spirit shrugs off most magic: only fire hurts it, so keep {spell:8050} on it. Take its wooden mask."] = "{object:660848} — скрученный пень на вершине холма у якорного пилона Шен'дарского нагорья. К востоку отсюда — {area:16638}, к северу от холмов — озёра, где водятся ползуны Песни Ветра. Постучите по пню: появится {npc:268605} (10-й уровень). Дух невосприимчив к большинству заклинаний: ему вредит только огонь, так что поддерживайте на нём {spell:8050}. Заберите его деревянную маску.",
	-- {object:660848} Kuramaa's Stump (no name in this language: may be words)
	["{object:660848}: knock on the bark"] = "{object:660848}: постучите по коре",

	-- Step 22: The Eternal Flame
	-- {object:148418} Eternal Flame
	["The {object:148418}"] = "{object:148418}",
	-- {object:148418} Eternal Flame · {npc:268679} Brazier of Eternal Flame · {npc:252382} Sessaria Skystride · {area:16638} Valanaar · {npc:268592} Olariaan Swiftburn
	["Once taken, the {object:148418} lasts six minutes, so the walk to the {npc:268679} beside {npc:252382} in {area:16638} has no room for detours. If it runs out, the quest can be taken again from {npc:268592}."] = "",
	-- {npc:268679} Brazier of Eternal Flame · {area:16638} Valanaar
	["the ritual, then the {npc:268679} in {area:16638}"] = "Сначала ритуал, затем — {npc:268679}; место — {area:16638}",

	-- Step 23: Sessaria Skystride
	-- {item:5176} Fire Totem
	["Keep the {item:5176} in your bags for good: every fire totem needs it."] = "Пусть {item:5176} всегда лежит в сумках: без него не поставить ни один тотем огня.",
	-- {npc:252382} Sessaria Skystride · {spell:3599} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:252382}: {spell:3599}, your {item:5176} and the {item:263412}"] = "{npc:252382}: {spell:3599}, ваш {item:5176} и {item:263412}",
}
