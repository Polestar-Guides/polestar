-- Russian (ruRU): the guide forever/class/warrior/quelserrar (forever/class/warrior/quelserrar.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2577} Dire Maul · {npc:10184} Onyxia
	["A tank sword at 60: a {area:2577} book, then {npc:10184}'s breath tempers the blade (the sword is not in Forever's items yet)."] = "Танковый меч на 60-м уровне: книга из {area:2577}, затем дыхание {npc:10184} закаляет клинок (меча пока нет среди предметов Forever).",
	["Shen'dralar reputation"] = "Репутация у Шен'дралар",

	-- Step 1: Nostro's Compendium of Dragon Slaying
	-- {area:2577} Dire Maul · {npc:11496} Immol'thar · {npc:11501} King Gordok · {zone:1444} Feralas
	["The book is a rare random drop from the bosses of all three {area:2577} wings (Alzzin, Hydrospawn and the rest of the East, Tendris, Illyanna, Kalendris, {npc:11496} and the West, {npc:11501} and the North's guards) and very rarely from the tribute chest; it can be traded, so the auction house may have one. {area:2577} is a five-player dungeon in the ruins of central {zone:1444}: needs a group of five. Right-click the book to start the quest; it stays in your bags."] = "Книга с небольшим шансом выпадает с боссов всех трёх крыльев подземелья {area:2577}: на востоке это Алззин, Гидротварь и остальные боссы; на западе — Тендрис, Иллианна, Календрис, {npc:11496} и другие; на севере — {npc:11501} и стражники. Очень редко книга попадается и в сундуке с данью. Её можно передавать, так что проверьте аукцион. {area:2577} — подземелье на пять игроков в руинах в центре зоны {zone:1444}. Соберите группу из пяти человек. Нажмите на книгу правой кнопкой мыши, чтобы начать задание. Книга останется в сумке.",
	-- {item:18401} Nostro's Compendium of Dragon Slaying
	["from {item:18401}"] = "Источник задания: {item:18401}",

	-- Step 2: Lorekeeper Lydros
	-- {npc:14368} Lorekeeper Lydros · {item:18249} Crescent Key · {item:18513} A Dull and Flat Elven Blade · {item:18489} Unfired Ancient Blade
	["{npc:14368} stands in the Athenaeum, the library at the far end of Dire Maul West, past the Court of the Highborne and the Prison of Immol'thar. The West door needs the {item:18249}, which Pusillin drops in Dire Maul East (he runs; chase him), or a rogue to pick it. Clearing to the library needs your group of five. He takes the book, hands you {item:18513} to give straight back, then the {item:18489}. Keep that blade: lose it, and you must abandon the quest and take it again."] = "{npc:14368} стоит в Атенеуме — библиотеке в дальнем конце западного крыла Забытого Города, за Двором Высокорожденных и Тюрьмой Бессмер'тера. Чтобы открыть дверь в западное крыло, нужен {item:18249}. Он выпадает с Пузиллина в восточном крыле Забытого Города (Пузиллин убегает — следуйте за ним). Дверь также может вскрыть разбойник. Пробивайтесь к библиотеке группой из пяти человек. Сказитель заберёт книгу. Сначала вам достанется {item:18513} — сразу верните его. Затем вы получите другой клинок — {item:18489}. Берегите его: если потеряете, придётся отказаться от задания и взять его заново.",
	-- {npc:14368} Lorekeeper Lydros
	["{npc:14368}, in the Athenaeum"] = "{npc:14368} в Атенеуме",
	-- {npc:14368} Lorekeeper Lydros
	["{npc:14368}: hand back the Dull and Flat Elven Blade"] = "{npc:14368}: верните тупой плоский эльфийский клинок",

	-- Step 3: Onyxia's breath
	-- {npc:10184} Onyxia
	["{npc:10184}'s breath"] = "Дыхание: {npc:10184}",
	-- {npc:10184} Onyxia · {area:2159} Onyxia's Lair · {area:511} Wyrmbog · {zone:1445} Dustwallow Marsh · {item:18489} Unfired Ancient Blade · {object:179562} Ancient Heated Blade · {item:18488} Heated Ancient Blade
	["{npc:10184} is the 40-player raid boss of {area:2159}, a cave in the {area:511} of southern {zone:1445}; she returns once a week. Tell the raid first. Late in the fight (around 10-15% health, when she has landed again) use the {item:18489} to plant it in the path of her fire breath, usually by the main tank's feet. When her breath has heated it, click the {object:179562} to take the {item:18488}: from then you have 20 minutes. Her breath can kill you while you plant or pick up the blade; if you die and nobody brings you back before she dies, wait for next week. Planted in the wrong place? Abandon the quest, take it again from Lydros for a new blade."] = "{npc:10184} — босс для рейда на 40 игроков. Её пещера — {area:2159}, в местности {area:511} на юге зоны {zone:1445}. Она появляется раз в неделю. Заранее предупредите рейд. Под конец боя, когда она снова приземлится и у неё останется около 10–15% здоровья, используйте {item:18489}: воткните клинок в землю на пути огненного дыхания, обычно у ног основного танка. Когда дыхание раскалит клинок, нажмите на объект «{object:179562}» и заберите {item:18488}. С этого момента у вас 20 минут. Дыхание может убить вас, пока вы втыкаете или подбираете клинок. Если вы погибнете и вас не воскресят до её смерти, придётся ждать следующей недели. Воткнули клинок не туда? Откажитесь от задания и снова возьмите его у Лидроса, чтобы получить новый клинок.",
	-- {item:18489} Unfired Ancient Blade
	["{item:18489}: plant it in her breath"] = "{item:18489}: воткните клинок на пути её огненного дыхания",
	["click the heated blade on the ground"] = "Нажмите на раскалённый клинок на земле",

	-- Step 4: Onyxia's corpse
	-- {npc:10184} Onyxia
	["{npc:10184}'s corpse"] = "{npc:10184}: труп",
	-- {npc:10184} Onyxia · {item:18488} Heated Ancient Blade · {item:18492} Treated Ancient Blade
	["Kill {npc:10184}, then target her corpse and use the {item:18488} on it before the 20 minutes run out. It becomes the {item:18492}, with no time limit."] = "Ваша цель — {npc:10184}. Убейте её, затем возьмите её труп в цель и примените к нему {item:18488}, пока не истекли 20 минут. Получится {item:18492} — уже без ограничения по времени.",
	-- {item:18488} Heated Ancient Blade
	["{item:18488}, on her corpse"] = "{item:18488}: примените к её трупу",

	-- Step 5: The Forging of Quel'Serrar
	-- {npc:14368} Lorekeeper Lydros · {item:18249} Crescent Key
	["Back to {npc:14368} in the Athenaeum of Dire Maul West: through the West door with the {item:18249} again, and a group to reach the library."] = "Вернитесь в библиотеку западной части Забытого Города: там вас ждёт {npc:14368}. Чтобы снова пройти через западную дверь, понадобится {item:18249}, а чтобы добраться до библиотеки — группа.",
}
