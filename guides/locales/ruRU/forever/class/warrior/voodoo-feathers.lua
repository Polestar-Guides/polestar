-- Russian (ruRU): the guide forever/class/warrior/voodoo-feathers (forever/class/warrior/voodoo-feathers.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:1417} Sunken Temple
	["Experience at 50, ending in the {area:1417}; Classic's item choice may be gone on Forever."] = "Опыт на 50-м уровне, финал – здесь: {area:1417}; в Forever выбора предметов из Classic может не быть.",
	["Experience"] = "Опыт",

	-- Step 1: A Troubled Spirit (Stormwind)
	-- {npc:5479} Wu Shen · {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:5479}, beside {npc:5480} in the warrior trainers' building of {object:2100}, sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:5479}, рядом с NPC {npc:5480} в здании учителей воинов ({object:2100}), отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 2: A Troubled Spirit (Ironforge)
	-- {npc:5113} Kelv Sternhammer · {zone:1455} Ironforge · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:5113}, the warrior trainer of {zone:1455}, sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:5113}, учитель воинов ({zone:1455}), отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 3: A Troubled Spirit (Darnassus)
	-- {npc:7315} Darnath Bladesinger · {zone:1457} Darnassus · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:7315}, the warrior trainer of {zone:1457}, sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:7315}, учитель воинов ({zone:1457}), отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 4: A Troubled Spirit (Orgrimmar)
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:3354} in the {object:172958} sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:3354} ({object:172958}) отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 5: A Troubled Spirit (Thunder Bluff)
	-- {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:3041}, the warrior trainer of {zone:1456}, sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:3041}, учитель воинов ({zone:1456}), отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 6: A Troubled Spirit (Undercity)
	-- {npc:4593} Christoph Walker · {zone:1458} Undercity · {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows
	["At 50, {npc:4593}, a warrior trainer of the {zone:1458}, sends you to the {npc:7572} in the {zone:1435}."] = "На 50-м уровне {npc:4593}, учитель воинов ({zone:1458}), отправит вас сюда: {npc:7572} ({zone:1435}).",

	-- Step 7: The Fallen Hero of the Horde
	-- {npc:7572} Fallen Hero of the Horde
	["The {npc:7572}"] = "{npc:7572}",
	-- {npc:7572} Fallen Hero of the Horde · {zone:1435} Swamp of Sorrows · {zone:1419} Blasted Lands · {area:75} Stonard · {area:1438} Nethergarde Keep
	["The {npc:7572}, a ghost, stands in the south-west of the {zone:1435}, at the pass into the {zone:1419}, a short ride south-west of {area:75}. Horde: fly to {area:75}. Alliance: fly to {area:1438} in the {zone:1419} and ride north through the pass. High-level beasts roam the way."] = "{npc:7572} — призрак на юго-западе зоны {zone:1435}. Он стоит у перевала в зону {zone:1419}, недалеко к юго-западу от города {area:75}. Орда: летите в город {area:75}. Альянс: летите в крепость {area:1438} в зоне {zone:1419}, затем езжайте на север через перевал. По пути бродят высокоуровневые звери.",

	-- Step 8: Helboars
	-- plural, as words: Helboars = {npc:5993} Helboar
	["Helboars"] = "Зловепри",
	-- {zone:1419} Blasted Lands · {area:1438} Nethergarde Keep · {spell:8349} Fire Nova
	-- plural, as words: Helboars = {npc:5993} Helboar
	["Seven Helboars (level 52-53, not elite) roam the north-west of the {zone:1419}, south-west of {area:1438}; some stand near the ogres on the mountainside by the road. They charge from 25 yards and cast {spell:8349}. They share spawn points with the Felbeasts and scorpids: if no boars are around, kill those and boars may appear instead. Back in 5 minutes."] = "Семь зловепрей (52–53-го уровня, не элита) бродят на северо-западе зоны {zone:1419}. Ориентир — {area:1438}: ищите к юго-западу от неё. Некоторые стоят возле огров на склоне у дороги. Зловепри совершают рывок с 25 м и применяют {spell:8349}. Они появляются в тех же местах, что и звери Скверны и скорпиды. Если зловепрей нет, убивайте этих зверей: вместо них могут появиться зловепри. Время возрождения — 5 минут.",

	-- Step 10: Shadowsworn camps
	["Shadowsworn camps"] = "Лагеря Культа Приверженцев Тени",
	-- {area:1440} Serpent's Coil · {area:1438} Nethergarde Keep · {area:72} Dark Portal · {spell:1766} Kick
	["The Shadowsworn camp around the mouth of the {area:1440} cave, south of {area:1438} on the way to the {area:72}. You need 20 Adepts (level 52-53, they leech blood and heal hurt allies: kill them first), 10 Cultists (51-52, they throw from range, so close in) and 20 Thugs (52-53, Thrash and {spell:1766}). Thugs can run short before the others: kill every Shadowsworn you pass."] = "Приверженцы Тени разбили лагерь вокруг входа в пещеру {area:1440}. Ориентиры: к северу — {area:1438}, дальше по дороге — {area:72}. Убейте 20 адептов (52–53-го уровня, вытягивают кровь и лечат раненых союзников — убивайте их первыми), 10 сектантов (51–52-го уровня, атакуют бросками издалека — подойдите вплотную) и 20 головорезов (52–53-го уровня, применяют взбучку и {spell:1766}). Головорезы могут закончиться раньше остальных, поэтому убивайте всех приверженцев Тени на пути.",

	-- Step 12: The Sunken Temple
	-- {area:1417} Sunken Temple
	["The {area:1417}"] = "{area:1417}",
	-- {area:1417} Sunken Temple · {npc:5710} Jammal'an the Prophet · {npc:5716} Zul'Lor · {area:74} Pool of Tears · {zone:1435} Swamp of Sorrows · {spell:9081} Shadow Bolt Volley · {spell:8282} Curse of Blood · {spell:139} Renew · {npc:3560} Healing Ward · {spell:331} Healing Wave
	["You need two feathers of each colour from the six Atal'ai troll guardians (level 51-52, elite) on the {area:1417}'s balcony, who hold the barrier in front of {npc:5710}: Gasher and {npc:5716} drop the amber, Hukku and Mijan the blue, Zolo and Loro the green, every kill; each player on the quest loots their own set. The {area:1417} is a five-player dungeon: needs a group of five. It lies in the {area:74} in eastern {zone:1435}: climb the temple's outer steps, dive into the flooded hall and follow the stairs down to the entrance. Inside, reach the balcony by the stairs or the path on the right, not the spiral stairs. Hukku calls guardians and casts {spell:9081} and {spell:8282}; Mijan heals the others ({spell:139}, a {npc:3560}, {spell:331} below half health): kill her or her ward fast; {npc:5716} cleaves."] = "Соберите по два пера каждого цвета. Их дают шесть троллей-стражей из племени Атал'ай (элита 51–52-го уровня) на балконе подземелья {area:1417}. Стражи поддерживают барьер, за которым стоит {npc:5710}. Ранокол и {npc:5716} дают янтарные перья, Хукку и Миджан — синие, Золо и Лоро — зелёные. Перья выпадают при каждом убийстве, и каждый игрок с заданием забирает свой набор. {area:1417} — подземелье на пять игроков: соберите полную группу. Оно находится в водоёме {area:74} на востоке зоны {zone:1435}. Поднимитесь по наружным ступеням храма, нырните в затопленный зал и спуститесь по лестнице ко входу. Внутри поднимитесь на балкон по ступеням или по дорожке справа, не по винтовой лестнице. Хукку призывает стражей и применяет {spell:9081} и {spell:8282}. Миджан лечит союзников: использует {spell:139}, ставит тотем «{npc:3560}», а когда здоровье падает ниже половины, применяет {spell:331}. Быстро убейте её или уничтожьте тотем. {npc:5716} бьёт рассекающим ударом.",
	-- {item:20606} Amber Voodoo Feather · {npc:5716} Zul'Lor
	["{item:20606}, from Gasher and {npc:5716}"] = "{item:20606}: дают Ранокол и {npc:5716}",
	-- {item:20607} Blue Voodoo Feather
	["{item:20607}, from Hukku and Mijan"] = "{item:20607}: дают Хукку и Миджан",
	-- {item:20608} Green Voodoo Feather
	["{item:20608}, from Zolo and Loro"] = "{item:20608}: дают Золо и Лоро",

	-- Step 13: Back to the Fallen Hero
	-- {npc:10996} Fallen Hero
	["Back to the {npc:10996}"] = "Назад: {npc:10996}",
	-- {npc:10996} Fallen Hero · {item:20130} Diamond Flask · {item:20521} Fury Visor · {item:20517} Razorsteel Shoulders
	["In Classic the {npc:10996} let you choose the {item:20130}, the {item:20521} or the {item:20517} here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in."] = "В Classic {npc:10996} предлагал здесь награду на выбор: {item:20130}, {item:20521} или {item:20517}. В списке изменений Forever сказано, что выбора больше нет, хотя на странице задания всё ещё указаны три награды без названий. Проверьте окно наград перед сдачей.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Experience at 50, ending in the {area:1417}; Forever removed the Classic item choice."] = "Опыт на 50-м уровне, финал – здесь: {area:1417}; в Forever убран выбор предметов из Classic.",
	-- ["The Helboars roam the north of the {zone:1419}, south of the {npc:10996}."] = "Зловепри бродят на севере зоны {zone:1419}, к югу от NPC {npc:10996}.",
	-- ["The Shadowsworn cultists hold the east of the {zone:1419}."] = "Сектанты Культа Приверженцев Тени занимают восток зоны {zone:1419}.",
	-- ["The {area:1417} lies under the {area:74} in the east of the {zone:1435}. Each of the six Atal'ai trolls on the balcony drops a voodoo feather: Gasher or {npc:5716} the amber, Hukku or Mijan the blue, Zolo or Loro the green. The {area:1417} is a dungeon and the trolls are elite: grouping up is advised."] = "{area:1417} находится под местом {area:74} на востоке зоны {zone:1435}. С каждого из шести троллей племени Атал'ай на балконе падает перо вуду: янтарное – с Ранокола или NPC {npc:5716}, синее – с Хукку или Миджана, зеленое – с Золо или Лоро. {area:1417} – подземелье, тролли элитные: лучше собрать группу.",
	-- ["The {npc:7572} stands in the south-west of the {zone:1435}, at the entrance to the {zone:1419}."] = "{npc:7572} стоит на юго-западе зоны {zone:1435}, у входа в зону {zone:1419}.",
}
