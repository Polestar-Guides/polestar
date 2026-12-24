-- Russian (ruRU): the guide forever/class/warlock/voidwalker-alliance (forever/class/warlock/voidwalker-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Voidwalker (Alliance)"] = "Демон Бездны (Альянс)",
	-- {npc:6122} Gakin the Darkbinder
	["Your tank demon at 10: the voidwalker, after a dark sorceress's choker and a fight in {npc:6122}'s crypt."] = "Ваш демон-танк на 10-м уровне: демон Бездны. Нужно добыть чокер темной колдуньи и победить в склепе NPC {npc:6122}.",

	-- Step 1: Gakin's Summons (Humans)
	-- {quest:1685} Gakin's Summons
	["{quest:1685} (Humans)"] = "{quest:1685} (люди)",
	-- {npc:6121} Remen Marcot · {area:87} Goldshire · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind
	["At 10 {npc:6121}, in the cellar of the Lion's Pride Inn in {area:87} (the stairs down are in the back room past the butcher's table), sends you to {npc:6122} in {zone:1453}."] = "На 10-м уровне задание даёт {npc:6121}. Место: {area:87}, подвал таверны «Гордость льва». Лестница вниз — в дальней комнате за мясницким столом. Вас ждёт {npc:6122} в городе {zone:1453}.",
	-- {npc:6121} Remen Marcot
	["{npc:6121}, Lion's Pride Inn cellar"] = "{npc:6121}, подвал таверны «Гордость льва»",

	-- Step 2: The Slaughtered Lamb (Gnomes)
	-- {quest:1715} The Slaughtered Lamb
	["{quest:1715} (Gnomes)"] = "{quest:1715} (гномы)",
	-- {npc:6120} Lago Blackwrench · {zone:1455} Ironforge · {object:32383} Forlorn Cavern · {npc:6122} Gakin the Darkbinder · {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:171524} Tinker Town
	["At 10 {npc:6120}, the warlock trainer in {zone:1455}'s {object:32383}, sends you to {npc:6122} in {zone:1453}. Take the {area:2257} from {object:171524}. If {npc:6120} does not offer it, go to {npc:6122} anyway: he still gives you the next quest."] = "На 10-м уровне задание даёт учитель чернокнижников {npc:6120}. Место: {zone:1455}, {object:32383}. Вас ждёт {npc:6122} в городе {zone:1453}. Отправляйтесь в район {object:171524} и сядьте там на {area:2257}. Если {npc:6120} не предлагает задание, всё равно поезжайте: {npc:6122} даст следующее.",

	-- Step 3: Gakin the Darkbinder
	-- {quest:1715} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{quest:1715} is the tavern in the {object:2101}; {npc:6122} is in its cellar, down the stairs inside."] = "{quest:1715} — таверна в районе {object:2101}. Войдите и спуститесь по лестнице в подвал: там вас ждёт {npc:6122}.",

	-- Step 4: Surena Caledon
	-- {npc:881} Surena Caledon · {area:62} Brackwell Pumpkin Patch · {npc:473} Morgan the Collector
	["{npc:881} (level 9) is inside the farmhouse at the {area:62}, south-east Elwynn near the Redridge road. {npc:473} (level 10) and a warrior stand with her and join the fight; Morgan gouges and goes for your imp, so keep him Feared. Put your damage over time on {npc:881} first, Fear the others, and loot her choker before you finish them: it stays yours even if you die after. She throws fireballs from range and is back three minutes after she dies. Have the quest before you kill her, or the choker does not drop."] = "{npc:881} (уровень 9) находится в фермерском доме в местности {area:62}, на юго-востоке Элвиннского леса у дороги в Красногорье. Рядом стоят {npc:473} (уровень 10) и воин; оба вступят в бой. Морган применяет «Парализующий удар» и бросается на вашего беса, так что держите Моргана под «Страхом». Первая цель для заклинаний периодического урона — {npc:881}. На остальных применяйте «Страх». Заберите с неё колье, прежде чем добивать остальных: оно останется у вас, даже если вы потом погибнете. Она бьёт огненными шарами издалека и появляется снова через три минуты после гибели. Возьмите задание до того, как убьёте её, иначе колье не выпадет.",

	-- Step 5: The Binding
	-- {npc:6122} Gakin the Darkbinder · {item:6928} Bloodstone Choker · {spell:14868} Curse of Agony · {spell:348} Immolate
	["Back to {npc:6122}. He hands you the {item:6928}. The circle is hard to find: take the stairs behind {npc:6122} down; part way along the lowest corridor a side stair on the left leads into a room with a glowing purple circle in the middle. Stand on it and use the choker. The voidwalker (level 10, not elite) gets dangerous below 30% health: {spell:14868}, Corruption and {spell:348} with your imp on it, Fear when it gets close. If it beats you, use the choker again. Keep the choker: {npc:6122} takes it back."] = "Вернитесь за колье: {npc:6122} даст вам предмет {item:6928}. Круг найти непросто. Спуститесь по лестнице, перед которой стоит {npc:6122}. Пройдите часть пути по самому нижнему коридору и сверните на боковую лестницу слева. Она ведёт в комнату со светящимся фиолетовым кругом посередине. Встаньте на круг и используйте колье. Демон Бездны (уровень 10, не элита) становится опасен, когда у него остаётся меньше 30% здоровья. Пошлите на него беса и применяйте заклинания {spell:14868}, «Порча» и {spell:348}. Когда демон приблизится, примените «Страх». Если он победит, используйте колье ещё раз. Сохраните колье: {npc:6122} заберёт его обратно.",
	-- {item:6928} Bloodstone Choker
	["{item:6928}, on the circle in the crypt"] = "{item:6928} — используйте на круге в склепе",
}
