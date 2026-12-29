-- Russian (ruRU): the guide forever/class/warrior/heirloom-weapon (forever/class/warrior/heirloom-weapon.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:71} Defensive Stance
	["{spell:71} and a Weapon (Horde)"] = "{spell:71} и оружие (Орда)",
	-- {spell:71} Defensive Stance · {npc:5810} Uzzek · {area:159} Brill
	["{spell:71} at 10 and a one-hand weapon of your choice: {npc:5810}'s road, {area:159}'s crypt, or the Skybreaker shield."] = "{spell:71} на 10-м уровне и одноручное оружие на выбор: путь через {npc:5810}, склеп у {area:159} или щит Небесного Разрушителя.",

	-- Step 1: Seena Skybreaker in Valanaar
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar
	["{npc:252377} in {area:16638}"] = "{npc:252377} ({area:16638})",
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["At 10, {npc:252377} stands with the trainers by {area:16638}'s west gate. A cultist, {npc:257196}, holds her family's shield at the {area:16629}."] = "На 10-м уровне вас ждёт {npc:252377}: она стоит с учителями у западных ворот города {area:16638}. Её семейный щит находится у культиста {npc:257196}. Его местонахождение — {area:16629}.",

	-- Step 2: Zaal Stormshield
	-- {area:16638} Valanaar · {area:16629} Shrine of Akir · {npc:257196} Zaal Stormshield · {item:263993} Skybreaker Bulwark
	["Head north-west from {area:16638} to the {area:16629}. {npc:257196} stands west of the shrine's approach, among the cult's Guardians, Spiritcallers and Blademasters: pull them one at a time before you take him. He drops the {item:263993}."] = "Начните путь в городе {area:16638} и идите на северо-запад. Ваша цель — {area:16629}. {npc:257196} стоит западнее подхода к святилищу среди стражей, призывателей духов и мастеров клинка из культа. Выманивайте их по одному, прежде чем вступать с ним в бой. С него выпадает {item:263993}.",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}, from {npc:257196}"] = "{item:263993}, у персонажа {npc:257196}",

	-- Step 3: The Skybreaker Bulwark
	-- {npc:252377} Seena Skybreaker · {area:16638} Valanaar · {spell:71} Defensive Stance · {item:275290} Stormforged Protector · {npc:5810} Uzzek
	["Back to {npc:252377} in {area:16638}. She teaches {spell:71} and gives you the {item:275290}, a shield to use it with. {npc:5810}'s road below still gives a weapon later, once you reach Kalimdor."] = "Вернитесь туда, где вас ждёт {npc:252377} (место: {area:16638}). Она обучит вас способности «{spell:71}» и даст для неё щит — {item:275290}. Позже, когда доберётесь до Калимдора, вы всё равно сможете получить оружие по цепочке заданий, которую предлагает {npc:5810}.",

	-- Step 4: Veteran Uzzek (Razor Hill)
	-- {npc:3169} Tarshaw Jaggedscar · {area:362} Razor Hill · {npc:5810} Uzzek · {zone:1413} Barrens · {zone:1454} Orgrimmar · {object:172958} Valley of Honor · {zone:1420} Tirisfal Glades · {npc:2131} Austil de Mon · {area:159} Brill
	["At 10, {npc:3169}, the warrior trainer in the barracks of {area:362}, sends you to {npc:5810} in the {zone:1413}. Sorek in {zone:1454}'s {object:172958} offers it too. Any Horde warrior may take one of the two roads, never both: heading to {zone:1420} at 10 anyway? {npc:2131} in {area:159}'s inn offers the other: one fight by {area:159}'s graveyard for the same stance, then the Agamand crypt for an heirloom weapon."] = "На 10-м уровне {npc:3169}, учитель воинов в казармах (поселение: {area:362}), даст вам поручение. Вас ждёт {npc:5810} (зона: {zone:1413}). То же задание даёт Сорек (город: {zone:1454}, район: {object:172958}). Любой воин Орды может выбрать один из двух путей, но не оба. На 10-м уровне у вас и так в планах {zone:1420}? Другой путь предлагает {npc:2131} в таверне (поселение: {area:159}). За один бой у местного кладбища (поселение: {area:159}) вы освоите ту же стойку, а затем отправитесь в усыпальницу Агамондов за фамильным оружием.",

	-- Step 5: Veteran Uzzek (Mulgore)
	-- {npc:3063} Krang Stonehoof · {area:222} Bloodhoof Village · {npc:5810} Uzzek · {zone:1413} Barrens · {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff
	["At 10, {npc:3063}, the warrior trainer of {area:222}, sends you to {npc:5810} in the {zone:1413}. {npc:3041} in {zone:1456} offers it too."] = "На 10-м уровне {npc:3063}, учитель воинов (поселение: {area:222}), даст вам поручение. Вас ждёт {npc:5810} (зона: {zone:1413}). То же задание даёт {npc:3041} (город: {zone:1456}).",

	-- Step 6: Uzzek at Far Watch Post
	-- {npc:5810} Uzzek · {area:379} Far Watch Post
	["{npc:5810} at {area:379}"] = "{npc:5810} ({area:379})",
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:5810} is easy to miss: he stands under a small canopy by a large tree just west of {area:379}, below the road's south side, with the post in sight to his east. Going straight south from the post does not lead to him. From {zone:1411} cross the bridge west; from {zone:1412} head north past the Crossroads."] = "{npc:5810} стоит в неприметном месте: под небольшим навесом у большого дерева, ниже дороги с её южной стороны. Чуть восточнее видна {area:379}. Если пойдёте от заставы прямо на юг, вы его не найдёте. Если ваша исходная зона — {zone:1411}, перейдите мост на запад; если {zone:1412} — идите на север мимо Перекрёстка.",

	-- Step 7: Singed Scales in Thunder Ridge
	-- {area:369} Thunder Ridge
	-- plural, as words: Singed Scales = {item:6486} Singed Scale
	["Singed Scales in {area:369}"] = "Оплавленная чешуя: {area:369}",
	-- {area:369} Thunder Ridge · {zone:1411} Durotar · {zone:1454} Orgrimmar · {zone:1413} Barrens · {spell:5401} Lizard Bolt
	-- plural, as words: Singed Scales = {item:6486} Singed Scale · Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["You need five Singed Scales. Thunder Lizards (level 9-10) and Lightning Hides (10-11) live down in the {area:369} crevasse in north-west {zone:1411}, south of {zone:1454}: from the {zone:1413} bridge turn left and follow the river north into it. Both drop a scale about four kills in five; both cast {spell:5401}."] = "Соберите пять оплавленных чешуек. Громовые ящерицы (9–10-й уровень) и молниешкуры (10–11-й) обитают на дне расщелины в местности {area:369}. Это северо-запад зоны {zone:1411}, к югу от города {zone:1454}. У моста, ведущего в зону {zone:1413}, поверните налево и идите вдоль реки на север до расщелины. С обоих видов чешуя выпадает примерно в четырёх случаях из пяти. Оба применяют заклинание «{spell:5401}».",
	-- {item:6486} Singed Scale
	["{item:6486}, from the lizards"] = "{item:6486} — с ящериц",

	-- Step 8: Path of Defense
	-- {npc:5810} Uzzek · {area:379} Far Watch Post
	["Back to {npc:5810} under his tree west of {area:379}."] = "Возвращайтесь к дереву, под которым стоит {npc:5810}. Ориентир: {area:379}, дерево к западу от заставы.",

	-- Step 9: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:1699} Thorn Hill
	["{npc:5878}'s hut sits on top of {area:1699}, east of the Crossroads. Most slopes are too steep: climb the broad ridge on the north or east side."] = "{npc:5878} живёт в хижине на вершине холма к востоку от Перекрёстка (местность: {area:1699}). Большинство склонов слишком крутые. Поднимитесь по широкому гребню с севера или востока.",

	-- Step 10: Forged Steel
	-- {object:58369} Stolen Iron Chest · {npc:5878} Thun'grim Firegaze
	["The {object:58369} stands by a broken wagon in the Razormane camp north-west of {npc:5878}, north-east of the Crossroads. Two Razormanes guard it and their hunters pull more quilboar: clear them one at a time, then open the chest (it refills within seconds, so a friend can loot it too)."] = "{object:58369} стоит у сломанной повозки в лагере Иглогривых, к северо-западу от места, где живёт {npc:5878}, и к северо-востоку от Перекрёстка. Сундук охраняют двое Иглогривых, а их охотники приводят за собой других свинобразов. Убейте их по одному, затем откройте сундук. Содержимое появится снова через несколько секунд, так что ваш товарищ тоже сможет его забрать.",
	-- {item:6534} Forged Steel Bars · {object:58369} Stolen Iron Chest
	["{item:6534}, from the {object:58369}"] = "{item:6534}, из ящика ({object:58369})",

	-- Step 11: Speak with Dillinger
	-- {npc:2131} Austil de Mon · {area:159} Brill · {npc:1496} Deathguard Dillinger · {npc:5810} Uzzek · {quest:1505} Veteran Uzzek · {quest:1498} Path of Defense
	["At 10, {npc:2131}, the warrior trainer inside the inn of {area:159}, sends you to {npc:1496} by the graveyard on {area:159}'s west edge. This road and {npc:5810}'s exclude each other: drop {quest:1505} or {quest:1498} from your log if you hold one."] = "На 10-м уровне {npc:2131}, учитель воинов в таверне (поселение: {area:159}), отправит вас к кладбищу на западной окраине поселения {area:159}. Там вас ждёт {npc:1496}. Этот путь несовместим с тем, который предлагает {npc:5810}. Если в журнале заданий есть {quest:1505} или {quest:1498}, откажитесь от этого задания.",

	-- Step 12: Deathguard Dillinger
	-- {area:159} Brill · {quest:1818} Speak with Dillinger · {npc:2131} Austil de Mon · {npc:5810} Uzzek
	["Dillinger stands by the graveyard on {area:159}'s west edge. An Orc, Troll, Tauren or Skyborne who took {quest:1818} from {npc:2131} instead of {npc:5810}'s road is led through {area:159} from here."] = "Диллинжер стоит у кладбища на западной окраине поселения {area:159}. Если вы орк, тролль, таурен или небеснорождённый и вместо пути, который предлагает {npc:5810}, выбрали задание {quest:1818} (его даёт {npc:2131}), отсюда ваш путь лежит через поселение {area:159}.",

	-- Step 13: Ulag the Cleaver
	-- {npc:6390} Ulag the Cleaver
	["{npc:6390} sleeps in the mausoleum in the graveyard just north of Dillinger. To wake him, click the flat skull plaque on the ground, left of the path to the mausoleum door; the seal lifts and {npc:6390} (level 11, not elite) walks out. Start at full health."] = "{npc:6390} спит в мавзолее на кладбище чуть севернее Диллинжера. Чтобы разбудить его, нажмите на плоскую плиту с черепом на земле слева от дорожки к двери мавзолея. Печать спадёт, и наружу выйдет {npc:6390} (11-й уровень, не элита). Начинайте бой с полным здоровьем.",

	-- Step 14: Coleman Farthing
	-- {npc:1500} Coleman Farthing · {area:2119} Gallows' End Tavern · {area:159} Brill
	["{npc:1500} is in the {area:2119}, the inn on {area:159}'s east side."] = "{npc:1500} – здесь: {area:2119}, таверна в восточной части места {area:159}.",

	-- Step 15: The Agamand Family Crypt
	-- {area:158} Agamand Family Crypt
	["The {area:158}"] = "{area:158}",
	-- {area:158} Agamand Family Crypt · {area:157} Agamand Mills · {area:159} Brill
	-- plural, as words: Agamand Weapon Racks = {object:105169} Agamand Weapon Rack
	["The four Agamand Weapon Racks are inside the {area:158} at the north end of {area:157}, north of {area:159}, one rack per room: one in the lowest room, two in the pair of rooms up the stairs, one in the room above those. The axe rack stands in a dark corner. The crypt's undead come in packs of three or more and return quickly; the ones in the top room are not linked. The axe, dagger and mace racks take 15 minutes to refill after someone loots them."] = "К северу от поселения {area:159}, на северной окраине местности {area:157}, находится {area:158}. Внутри четыре стойки с оружием Агамондов, по одной в каждой комнате: первая — в самом низу, ещё две — в двух комнатах выше по лестнице, последняя — в комнате над ними. Стойка с топорами стоит в тёмном углу. Нежить в усыпальнице нападает группами по трое и больше и быстро появляется снова. В верхней комнате врагов можно выманивать по одному. Если кто-то забрал оружие со стойки с топорами, кинжалами или булавами, оно появится на стойке снова через 15 минут.",

	-- Step 16: Back to Coleman Farthing
	-- {npc:1500} Coleman Farthing
	["Back to {npc:1500}"] = "Вернитесь: {npc:1500}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The four Agamand Weapon Racks stand among the buildings of {area:157}, north of {area:159}. The mills' undead attack on sight."] = "Четыре оружейные стойки Агамонда стоят среди построек места {area:157}, к северу от {area:159}. Нежить мельниц нападает сразу.",
	-- ["{npc:1496} stands in {area:159}. {npc:6390} waits in the mausoleum on the hill just north of town: open the gate and fight him."] = "{npc:1496} стоит здесь: {area:159}. {npc:6390} ждет в склепе на холме чуть севернее городка: откройте ворота и сразитесь с ним.",
	-- ["{spell:71} and a one-hand weapon of your choice at 10."] = "{spell:71} и одноручное оружие на выбор на 10-м уровне.",
}
