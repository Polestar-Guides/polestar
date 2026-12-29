-- Russian (ruRU): the guide forever/class/druid/bloodpetal-poison (forever/class/druid/bloodpetal-poison.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Experience in Un'Goro at 50 and two healing potions; the Classic item choice may be gone in Forever."] = "Опыт в Кратере Ун'Горо на 50-м уровне и два лечебных зелья; в Forever выбора предмета из Classic может не быть.",

	-- Step 1: Loganaar
	-- {spell:18960} Teleport: Moonglade · {npc:12042} Loganaar · {area:2361} Nighthaven · {npc:3033} Turak Runetotem · {npc:4217} Mathrengyl Bearwalker · {zone:1453} Stormwind
	["Cast {spell:18960}. {npc:12042} stands in {area:2361}; your class trainer ({npc:3033}, {npc:4217} or Theridran in {zone:1453}) offers the same quest."] = "Примените {spell:18960}. {npc:12042} стоит здесь: {area:2361}; ваш учитель класса ({npc:3033}, {npc:4217} или Теридран в городе {zone:1453}) дает то же задание.",

	-- Step 2: Torwa Pathfinder
	-- {area:976} Gadgetzan · {zone:1449} Un'Goro Crater · {npc:9619} Torwa Pathfinder
	["Fly to {area:976}, ride west to the long ramp down into {zone:1449}: {npc:9619} camps at its foot, in the south-east corner of the crater."] = "Летите сюда: {area:976}. Скачите на запад к длинному спуску в {zone:1449}: {npc:9619} разбил лагерь у его подножия, в юго-восточном углу кратера.",

	-- Step 3: Gorishi Stings and Bloodcap
	-- {item:22434} Bloodcap
	-- plural, as words: Gorishi Stings = {item:22435} Gorishi Sting
	["Gorishi Stings and {item:22434}"] = "Жала Гориши и {item:22434}",
	-- {area:540} Slithering Scar · {spell:8137} Silithid Pox · {area:541} Marshal's Refuge · {item:22434} Bloodcap
	-- plural, as words: Gorishi Wasps = {npc:6551} Gorishi Wasp · Bloodpetal Sprouts = {object:164958} Bloodpetal Sprout
	["Eight of each. The Gorishi Wasps and Stingers (level 51-52) in and around the {area:540}, the hive in the south-west of the crater, drop a sting about one kill in seven; the wasps share spawn points with the other bugs, so kill whatever stands near you to make room for more wasps (respawn five minutes). The bugs' {spell:8137} makes you take more physical damage for 30 minutes; Workers call for help when hurt. The Bloodpetal Sprouts grow all over the crater (around {area:541} and the western half): open them, about every other one gives a {item:22434}, back in three to five minutes."] = "Соберите по восемь штук. Осы Гориши и острожалы Гориши (51–52-й уровень) водятся в улье на юго-западе кратера и вокруг него. Название улья — {area:540}. Жало выпадает примерно с каждого седьмого убитого насекомого этих двух видов. Осы появляются там же, где и другие насекомые: убивайте всех поблизости, чтобы освободить место для ос. Время возрождения — пять минут. Насекомые накладывают эффект {spell:8137}: вы получаете больше физического урона в течение 30 минут. Раненые рабочие зовут на помощь. Побеги кровоцвета растут по всему кратеру, в том числе возле точки {area:541} и в западной половине кратера. Открывайте побеги: примерно в каждом втором найдётся {item:22434}. Побеги вновь появляются через три-пять минут.",

	-- Step 5: Toxic Test
	-- {spell:14099} Mighty Blow · {spell:339} Entangling Roots · {item:22432} Devilsaur Barb · {spell:2637} Hibernate · {npc:6499} Ironhide Devilsaur · {npc:9619} Torwa Pathfinder
	-- plural, as words: Tyrant Devilsaurs = {npc:6500} Tyrant Devilsaur
	["Any Devilsaur counts, the Ironhide and Tyrant Devilsaurs too. They are elite (level 54-55), hit with {spell:14099} and outrun travel form. Grouping up is encouraged, but a druid can do it alone: Hibernate or {spell:339} it from range, stab it with the {item:22432} (the barb does not break {spell:2637}), then leave. The credit counts the moment the barb lands, even if you die after. The arrow points at the plain Devilsaurs of the west and north; an {npc:6499} roams the middle of the crater's south, nearer {npc:9619}."] = "Подойдёт любой девизавр, в том числе железношкурый девизавр или девизавр-тиран. Это элита 54–55-го уровня. Девизавры применяют {spell:14099} и бегают быстрее друида в походном облике. Лучше собрать группу, но друид справится и один: издалека примените «Спячку» или {spell:339}, затем используйте {item:22432}, чтобы уколоть девизавра, и уходите. Укол не снимает эффект {spell:2637}. Зачёт даётся сразу при попадании, даже если потом вы погибнете. Стрелка указывает на обычных девизавров на западе и севере. В центре южной части кратера бродит {npc:6499}, ближе к тому месту, где стоит {npc:9619}.",
	-- {item:22432} Devilsaur Barb
	-- was: ["{npc:6498}: stab it with the {item:22432}"] = "{npc:6498}: уколите его ({item:22432})"
	["Devilsaur: stab it with the {item:22432}"] = "Девизавр: используйте {item:22432}, чтобы уколоть его",
	-- {item:22432} Devilsaur Barb
	["Stab a Devilsaur with the {item:22432}"] = "Используйте {item:22432}, чтобы уколоть девизавра",

	-- Step 7: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:75} Stonard · {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {area:1477} The Temple of Atal'Hakkar · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {npc:8580} Atal'alarion · {spell:12887} Sweeping Slam · {spell:6524} Ground Tremor · {item:22444} Putrid Vine
	["A five-player dungeon: needs a group of five, about level 50-55. Horde: fly to {area:75}; Alliance: fly to {area:1438} in the {zone:1419} and ride north. {area:1477} stands in the middle of the {area:74} in the {zone:1435}: climb the stairs on the ruin's south side, dive into the flooded hall, swim down through it and follow the stairs and passages down to the portal. {npc:8580} (level 50 elite, {spell:12887} and {spell:6524}) only appears when the six serpent statues on the balcony ring above the altar pit are clicked in order: South, North, South-west, South-east, North-west, North-east (each turns green when right; a wrong order fails). Clear the trash by each statue and the pit below first; jumping down into the water is the quick way down, but a knockback near the edge can kill. The {item:22444} always drops."] = "Для этого подземелья нужна группа из пяти игроков примерно 50–55-го уровня. Орда: летите в {area:75}. Альянс: ваш пункт перелёта — {area:1438} в зоне {zone:1419}; оттуда езжайте на север. {area:1477} стоит посреди водоёма {area:74} в зоне {zone:1435}. Поднимитесь по лестнице с южной стороны руин, нырните в затопленный зал, плывите через него вниз и спускайтесь по лестницам и переходам до портала. {npc:8580} (элита 50-го уровня, применяет {spell:12887} и {spell:6524}) появится, только если нажать на шесть статуй змей на кольцевом балконе над ямой с алтарём в таком порядке: южная, северная, юго-западная, юго-восточная, северо-западная, северо-восточная. При верном выборе статуя зеленеет; если нарушить порядок, ничего не выйдет. Сначала убейте всех обычных противников у каждой статуи и в яме внизу. Быстрее всего спрыгнуть в воду, но будьте осторожны: если вас отбросят у края, можно разбиться. {item:22444} выпадает всегда.",

	-- Step 8: A Better Ingredient
	-- {npc:9619} Torwa Pathfinder · {zone:1449} Un'Goro Crater
	["Back to {npc:9619} in the south-east corner of {zone:1449}."] = "Вернитесь к Землепроходцу {npc:9619} в юго-восточный угол кратера: {zone:1449}.",
	-- {npc:9619} Torwa Pathfinder
	["{npc:9619}: the old item choice may be gone, count on the experience"] = "{npc:9619}: возможно, предмет на выбор больше не дают. Рассчитывайте на опыт.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Experience in Un'Goro at 50 and two healing potions; Forever removed the Classic item choice."] = "Опыт в Кратере Ун'Горо на 50-м уровне и два лечебных зелья; в Forever убрали выбор предмета из Classic.",
	-- ["The Gorishi wasps, workers and reavers of the hive in the south of the crater drop the stings; the Bloodpetal Sprouts that give the {item:22434} grow all over the crater's western half."] = "Осы, рабочие и разорители из улья Гориши на юге кратера оставляют жала; побеги кровоцвета, дающие {item:22434}, растут по всей западной половине кратера.",
	-- ["Use the {item:22432} on a {npc:6498}. Devilsaurs are elite (level 54-55) and roam the crater: grouping up is advised."] = "Используйте {item:22432} на цели {npc:6498}. Девизавры — элитные (уровень 54-55) и бродят по кратеру: лучше собрать группу.",
	-- ["{area:1477} lies in the {area:74} in the {zone:1435}. {npc:8580} guards the bottom of the temple: a dungeon boss, so bring a group."] = "{area:1477} находится здесь: {area:74} ({zone:1435}). {npc:8580} охраняет дно храма: это босс подземелья, так что возьмите группу.",
	-- ["{npc:6498}: stab it with the {item:22432}"] = "{npc:6498}: уколите его ({item:22432})",
}
