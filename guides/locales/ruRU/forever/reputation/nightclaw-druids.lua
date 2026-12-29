-- Russian (ruRU): the guide forever/reputation/nightclaw-druids (forever/reputation/nightclaw-druids.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- plural, as words: Nightclaw Druids = {npc:254152} Nightclaw Druid
	["Nightclaw Druids Reputation"] = "Репутация: Друиды Ночного Когтя",
	-- {zone:2521} Zephras Isle
	["{zone:2521}'s hidden druids: five cultist ears pay 200 reputation after the opening storyline and first ear hand-in."] = "{zone:2521}: здесь скрываются друиды. Пройдите начальную цепочку и впервые сдайте уши. После этого за каждые пять ушей культистов дают 200 очков репутации.",
	-- {skill:164} Blacksmithing · {skill:165} Leatherworking · {skill:197} Tailoring
	["48 {skill:164}, {skill:165} and {skill:197} patterns"] = "48 рецептов: {skill:164}, {skill:165} и {skill:197}",

	-- Step 1: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "Небесный корабль: {area:279}",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island, open to everyone. A skyboat leaves the north side of {area:279} about every five minutes; another flies from north of {zone:1456}, and either faction may take either."] = "{zone:2521} — стартовый остров небеснорождённых, доступный всем. Примерно раз в пять минут с северной стороны города {area:279} отправляется воздушный корабль. Другой вылетает с места к северу от города {zone:1456}. Оба маршрута доступны обеим фракциям.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "Небесный корабль: {zone:2521}",

	-- Step 2: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "Небесный корабль: {zone:1456}",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island, open to everyone. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes; another flies from {area:279}, and either faction may take either."] = "{zone:2521} — стартовый остров небеснорождённых, доступный всем. Примерно раз в пять минут воздушный корабль отправляется со скал: к югу от них находится {zone:1456}, а к северу — {area:17045}. Другой вылетает из города {area:279}. Оба маршрута доступны обеим фракциям.",

	-- Step 3: Lotheluum Starbreeze
	-- {npc:252359} Lotheluum Starbreeze · {area:16638} Valanaar
	["{npc:252359} stands in {area:16638}, the Skyborne town in the south of the isle, and has heard nothing from the druids up north. His errand is the start of the Nightclaw storyline (level 8 and up, any race). Every quest of it pays Nightclaw reputation: 4100 in all, enough for Friendly. Players' turn-ins paid their full reputation well above these quests' level."] = "{npc:252359} ждёт в городе небеснорождённых на юге острова ({area:16638}). От друидов с севера у него нет вестей. Его поручение начинает цепочку друидов Когтя Ночи для персонажей любой расы с 8-го уровня. Каждое задание даёт репутацию с друидами: всего 4 100 очков, достаточно для дружелюбия. Игроки получали полную репутацию за сдачу, даже когда их уровень был намного выше уровня заданий.",

	-- Step 4: Elegael Thornpaw
	-- {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw
	["Head north into the {area:16631}. {npc:257944} holds the druids' camp in its north-east."] = "Идите на север. Ваша цель — {area:16631}. На северо-востоке леса лагерем друидов командует {npc:257944}.",

	-- Step 5: Vayn Moongaze
	-- {npc:254151} Vayn Moongaze · {npc:257944} Elegael Thornpaw · {area:16720} Nightclaw Cavern
	["{npc:254151}, the druids' quartermaster, waits inside their den: the cave just across the clearing north-east of {npc:257944} ({area:16720} on the map; {npc:257944} calls it the Nightfang Den). Take his ear quest now: the cultists you fight for {npc:257944} drop ears for it."] = "{npc:254151}, интендант друидов, ждёт в их логове. От места, где стоит {npc:257944}, пройдите через поляну на северо-восток до пещеры. На карте это {area:16720}, а {npc:257944} называет её Логовом Ночного Клыка. Сразу возьмите у интенданта задание на уши: они выпадают с культистов, которых просит убить {npc:257944}.",

	-- Step 6: Shadowgale Forest
	-- {npc:257944} Elegael Thornpaw · {item:265105} Lady's Tear Moss
	-- plural, as words: Al'Aketh Footsoldiers = {npc:252665} Al'Aketh Footsoldier · Bloody Heirlooms = {item:265141} Bloody Heirloom · Shadowgale Shrieklings = {npc:256092} Shadowgale Shriekling
	["The Al'Aketh Footsoldiers and Stormchasers camp just north of {npc:257944} and drop the Bloody Heirlooms (and ears, about one kill in four). The Shadowgale Shrieklings flying west of her drop the feathers; the {item:265105} grows on the trees along the stream west of her."] = "Сразу к северу от места, где стоит {npc:257944}, разбили лагерь ал'акетские пехотинцы и охотники за бурей. С них выпадают окровавленные реликвии и уши (примерно с каждого четвёртого). Перья выпадают с теневейных крикунов, летающих к западу от неё. Там же, на деревьях вдоль ручья, растёт {item:265105}.",
	-- {npc:254151} Vayn Moongaze
	["ears for {npc:254151}: keep every one"] = "Сохраняйте все уши: их принимает {npc:254151}",

	-- Step 7: Elegael Thornpaw's next tasks
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}'s next tasks"] = "Следующие задания: {npc:257944}",
	["500 reputation"] = "500 очков репутации",

	-- Step 8: The Nightfang Den and Commander Haalien
	-- {npc:253622} Commander Haalien
	["The Nightfang Den and {npc:253622}"] = "Логово Ночного Клыка и {npc:253622}",
	-- {npc:257944} Elegael Thornpaw · {npc:258134} Naaleos Leafwhisper · {npc:258130} Jorel Windsinger · {npc:253622} Commander Haalien · {quest:94490} Ripped Missive
	["The Nightfang Den is the cave north across the clearing from {npc:257944}. Heal the seven injured druids inside ({npc:258134} among them) and find {npc:258130}. {npc:253622} stands east of the den: he drops his head and a {quest:94490}; right-click the missive to start its quest."] = "От места, где стоит {npc:257944}, пройдите на север через поляну. Пещера за ней — Логово Ночного Клыка. Исцелите внутри семерых раненых друидов (среди них {npc:258134}) и найдите {npc:258130}. К востоку от логова стоит {npc:253622}. С него выпадают голова и {quest:94490}. Щёлкните по посланию правой кнопкой мыши, чтобы начать задание.",
	-- {npc:253622} Commander Haalien
	["from {npc:253622}"] = "Источник: {npc:253622}",

	-- Step 9: Elegael Thornpaw, the den's fate
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}, the den's fate"] = "{npc:257944}: судьба логова",
	["1000 reputation"] = "1 000 очков репутации",

	-- Step 10: Ears at the Shrine of Akir
	-- {area:16629} Shrine of Akir
	["Ears at the {area:16629}"] = "Сбор ушей: {area:16629}",
	-- {area:16629} Shrine of Akir · {area:16626} Gustberry Lowlands · {area:16638} Valanaar
	-- plural, as words: Honor Guards = {npc:3083} Honor Guard
	["The best ears are south of the forest at the {area:16629}: Skypriests drop one in more than half their kills, Guardians in four of ten, Spiritcallers and Honor Guards in a third. The {area:16626} just north-west of {area:16638} are next best (Brawlers and Pillagers, about four in ten). All cultists are level 8 to 10."] = "Лучшее место для сбора ушей — {area:16629} к югу от леса. Ухо выпадает более чем с половины небесных жрецов, с четырёх стражей из десяти и с трети заклинателей духов и почётных стражников. На втором месте — {area:16626}, чуть северо-западнее города {area:16638}: там уши выпадают примерно с четырёх драчунов или мародёров из десяти. Все культисты — 8–10-го уровня.",

	-- Step 11: Mercy Falls on Deaf Ears
	-- {npc:254151} Vayn Moongaze
	["Back to {npc:254151} inside the den. Five ears for 1000 reputation and a green piece: leather gloves, cloth pants or mail boots. {npc:254151} then takes ears five at a time, for 200 reputation each, as often as you like. Forever pays low-level quests in full at any level. The Legacy perk Diplomat adds up to 10% to every gain."] = "Вернитесь в логово, где ждёт {npc:254151}. За пять ушей вы получите 1 000 очков репутации и зелёный предмет на выбор: кожаные перчатки, тканевые штаны или кольчужные сапоги. Затем {npc:254151} принимает уши по пять штук за 200 очков репутации. Повторять можно сколько угодно. В Forever задания низкого уровня дают полную репутацию на любом уровне. Бонус наследия «Дипломат» увеличивает каждый прирост репутации на величину до 10%.",

	-- Step 12: Back to Valanaar
	-- {area:16638} Valanaar
	["Back to {area:16638}"] = "Назад: {area:16638}",
	-- {npc:252359} Lotheluum Starbreeze · {area:16638} Valanaar · {area:16626} Gustberry Lowlands
	["{npc:252359} waits in {area:16638}. Hand in on your way to a skyboat or to the {area:16626}."] = "{npc:252359} ждёт в городе {area:16638}. Сдайте задание по пути к воздушному кораблю или в низины ({area:16626}).",

	-- Step 13: Friendly to Honored
	["Friendly to Honored"] = "«Дружелюбие» — «Уважение»",
	-- {npc:254151} Vayn Moongaze
	["The storyline and {npc:254151}'s first quest leave you at Friendly with 2100 to spare. Honored is 3900 more: 20 turn-ins of five ears (100 ears) at 200 each. Friendly opens 32 of {npc:254151}'s patterns, in two colours, Cloudy and Azure: Blacksmithing Skyforged Wristguards and Chain (skill 50, 9s 50c), Gauntlets and Greaves (55, 11s); Leatherworking Gustwoven and Windraveled bracers and belts (50) and gloves and boots (55); Tailoring Stormsewn Cuffs and Cord (50), Handwraps and Shoes (55). They bind when you buy them, so buy them on the crafter."] = "Пройдите сюжетную цепочку и первое задание интенданта ({npc:254151}): получите дружелюбие и ещё 2 100 очков сверх порога. До уважения останется 3 900 очков: сдайте по пять ушей 20 раз (всего 100 ушей), получая по 200 очков. При дружелюбии {npc:254151} продаёт 32 рецепта в двух расцветках — облачной и лазурной. Кузнечное дело: небеснокованые наручи и пояс-цепь (навык 50, 9 сер. 50 мед.), рукавицы и наголенники (55, 11 сер.). Кожевничество: наручи и пояса из двух комплектов — тканого ветром и сплетённого ветром (50), а также перчатки и сапоги (55). Портняжное дело: прошитые бурей манжеты и шнурованный пояс (50), повязки на руки и туфли (55). Рецепты становятся персональными при покупке, поэтому покупайте их персонажем с нужной профессией.",
	["five ears per turn-in"] = "По пять ушей за сдачу",
	-- {quest:93459} More Al'Aketh Ears · {npc:254151} Vayn Moongaze
	-- was: ["{quest:93459}: 1000 reputation, handed in from {npc:254151}'s window"] = "{quest:93459}: 1000 репутации, сдается через окно NPC {npc:254151}"
	["{quest:93459}: 200 reputation, handed in from {npc:254151}'s window"] = "{quest:93459}: 200 очков репутации. Сдайте через окно диалога (собеседник — {npc:254151}).",
	-- {npc:254151} Vayn Moongaze
	["{npc:254151}'s patterns"] = "Рецепты: {npc:254151}",

	-- Step 14: Honored to Revered
	["Honored to Revered"] = "«Уважение» — «Почтение»",
	["Honored opens the chest and leg patterns (skill 60, 12s 50c): Skyforged chainmail and legguards, Gustwoven harness and trousers, Windraveled jerkin and pants, Stormsewn vest and leggings. Revered is 12000 more: 60 turn-ins (300 ears, about 800 cultist kills at the Shrine) at 200 each."] = "При уважении открываются рецепты нагрудников и штанов (навык 60, 12 сер. 50 мед.): небеснокованые кольчуга и поножи, тканые ветром перевязь и брюки, сплетённые ветром куртка и штаны, прошитые бурей жилет и поножи. До почтения нужно ещё 12 000 очков: 60 сдач по 200 очков (300 ушей, около 800 убитых культистов в святилище).",

	-- Step 15: Revered to Exalted
	["Revered to Exalted"] = "От «Почтения» до «Превознесения»",
	-- {item:280347} Shadowgale Squirrel
	["Revered opens the {item:280347}, a companion pet, for 50s. Exalted is 21000 more: 105 turn-ins (525 ears, about 1400 kills) at 200 each."] = "При почтении становится доступен питомец {item:280347} за 50 сер. До превознесения нужно ещё 21 000 очков: 105 сдач по 200 очков (525 ушей, около 1 400 убийств).",
	-- {item:280347} Shadowgale Squirrel
	["{item:280347}, 50s"] = "{item:280347}, 50 с",

	-- Step 16: The Nightclaw Mantle
	-- {item:280363} Nightclaw Mantle
	["The {item:280363}"] = "{item:280363}",
	-- {item:280363} Nightclaw Mantle
	["Exalted opens the {item:280363}, green cloth shoulders for level 15, for 8s 16c."] = "При превознесении можно купить зелёные тканевые наплечники на 15-й уровень: {item:280363} за 8 сер. 16 мед.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{quest:93459}: 1000 reputation, handed in from {npc:254151}'s window"] = "{quest:93459}: 1000 репутации, сдается через окно NPC {npc:254151}",
	-- ["{zone:2521}'s hidden druids: five cultist ears pay 1000 reputation, best done before you outlevel the isle."] = "Скрытые друиды зоны {zone:2521}: пять ушей культистов дают 1000 репутации. Лучше выполнить, пока ваш уровень не перерос остров.",
}
