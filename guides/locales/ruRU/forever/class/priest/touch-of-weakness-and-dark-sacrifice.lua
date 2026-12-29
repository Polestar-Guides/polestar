-- Russian (ruRU): the guide forever/class/priest/touch-of-weakness-and-dark-sacrifice (forever/class/priest/touch-of-weakness-and-dark-sacrifice.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:2652} Touch of Weakness · {quest:5644} Dark Sacrifice
	["{spell:2652} and {quest:5644}"] = "{spell:2652} и {quest:5644}",
	-- {spell:2652} Touch of Weakness · {quest:5644} Dark Sacrifice
	["The Undead priest spells: {spell:2652} at 10, {quest:5644} (new in Forever) at 20. Free, no objectives."] = "Заклинания жрецов-нежити: {spell:2652} на 10-м уровне, {quest:5644} (новое в Forever) на 20-м. Бесплатно, без задач.",

	-- Step 1: Touch of Weakness: Tai'jin
	-- {zone:1411} Durotar · {npc:3706} Tai'jin · {area:362} Razor Hill · {spell:2652} Touch of Weakness · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["At 10 in {zone:1411}, {npc:3706}, the priest trainer inside the barracks of {area:362}, hands you a {spell:2652} letter for {npc:4606} in the {zone:1458}."] = "На 10-м уровне отправляйтесь в казармы ({zone:1411}, {area:362}). Там учитель жрецов {npc:3706} даст письмо о заклинании «{spell:2652}». Получатель — {npc:4606} ({zone:1458}).",
	-- {npc:3706} Tai'jin · {spell:2652} Touch of Weakness
	["{npc:3706}: take his {spell:2652} letter"] = "{npc:3706}: возьмите у него письмо о заклинании «{spell:2652}»",

	-- Step 2: Touch of Weakness: Ur'kyo
	-- {zone:1454} Orgrimmar · {npc:6018} Ur'kyo · {object:172961} Valley of Spirits · {spell:2652} Touch of Weakness · {npc:4606} Aelthalyste · {zone:1458} Undercity · {zone:1420} Tirisfal Glades
	["At 10 in {zone:1454}, {npc:6018} in the {object:172961} hands you a {spell:2652} letter for {npc:4606} in the {zone:1458}. The zeppelin to {zone:1420} leaves from the tower outside {zone:1454}'s front gate."] = "На 10-м уровне {npc:6018} даст письмо о заклинании «{spell:2652}». Ищите его здесь: {zone:1454}, {object:172961}. Получатель — {npc:4606} ({zone:1458}). Дирижабль в зону {zone:1420} отправляется с башни снаружи, у главных ворот города {zone:1454}.",
	-- {npc:6018} Ur'kyo · {spell:2652} Touch of Weakness
	["{npc:6018}: take his {spell:2652} letter"] = "{npc:6018}: возьмите у него письмо о заклинании «{spell:2652}»",

	-- Step 3: Touch of Weakness: Var'jun
	-- {zone:1412} Mulgore · {npc:11407} Var'jun · {area:222} Bloodhoof Village · {spell:2652} Touch of Weakness · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["At 10 in {zone:1412}, {npc:11407}, just south-west of {area:222}, hands you a {spell:2652} letter for {npc:4606} in the {zone:1458}."] = "На 10-м уровне отправляйтесь в зону {zone:1412}. Ваш ориентир — {area:222}: чуть юго-западнее вас ждёт {npc:11407}. Он даст письмо о заклинании «{spell:2652}». Получатель — {npc:4606} ({zone:1458}).",
	-- {npc:11407} Var'jun · {spell:2652} Touch of Weakness
	["{npc:11407}: take the {spell:2652} letter"] = "{npc:11407}: возьмите письмо о заклинании «{spell:2652}»",

	-- Step 4: Touch of Weakness: Miles Welsh
	-- {zone:1456} Thunder Bluff · {npc:3044} Miles Welsh · {area:1640} Spirit Rise · {spell:2652} Touch of Weakness · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["At 10 in {zone:1456}, {npc:3044}, the priest trainer in the cave under {area:1640}, hands you a {spell:2652} letter for {npc:4606} in the {zone:1458}."] = "На 10-м уровне отправляйтесь в город {zone:1456}. Ваш ориентир — {area:1640}: в пещере под вершиной учитель жрецов {npc:3044} даст письмо о заклинании «{spell:2652}». Получатель — {npc:4606} ({zone:1458}).",
	-- {npc:3044} Miles Welsh · {spell:2652} Touch of Weakness
	["{npc:3044}: take his {spell:2652} letter"] = "{npc:3044}: возьмите у него письмо о заклинании «{spell:2652}»",

	-- Step 5: Touch of Weakness: Aelthalyste
	-- {npc:4606} Aelthalyste · {zone:1458} Undercity · {object:36070} War Quarter · {quest:5658} Touch of Weakness · {area:159} Brill
	["At 10, go to {npc:4606}, the priest trainer in the {zone:1458}'s {object:36070}: she gives {quest:5658} and takes it back at once. No letter needed. From {area:159}, follow the road south to the ruined city of Lordaeron; the {zone:1458}'s lifts are at the back of the throne room. {quest:5658} strikes the next melee attacker for Shadow damage and lowers its melee attack power for 2 minutes."] = "На 10-м уровне вас ждёт учитель жрецов {npc:4606} ({zone:1458}, {object:36070}). Примите у неё задание {quest:5658} и сразу сдайте. Письмо не нужно. Начало пути — {area:159}. Идите по дороге на юг к руинам Лордерона. Лифты в город {zone:1458} находятся в глубине тронного зала. Заклинание «{quest:5658}» наносит урон от тёмной магии следующему противнику, который атакует вас в ближнем бою, и снижает его силу атаки ближнего боя на 2 минуты.",

	-- Step 6: Touch of Weakness: Tai'jin's letter
	-- {quest:5660} Touch of Weakness · {npc:3706} Tai'jin
	["{quest:5660}: {npc:3706}'s letter"] = "{quest:5660}: письмо (отправитель — {npc:3706})",
	-- {npc:4606} Aelthalyste · {zone:1458} Undercity · {object:36070} War Quarter · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades
	["Hand the letter to {npc:4606} in the {zone:1458}'s {object:36070}: the zeppelin from the tower outside {zone:1454} lands in {zone:1420}, a short walk from the {zone:1458}."] = "Передайте письмо: вас ждёт {npc:4606} ({zone:1458}, {object:36070}). С башни за городом {zone:1454} летите на дирижабле в зону {zone:1420}. От места посадки до города {zone:1458} недалеко пешком.",

	-- Step 7: Touch of Weakness: Var'jun's letter
	-- {quest:5661} Touch of Weakness · {npc:11407} Var'jun
	["{quest:5661}: {npc:11407}'s letter"] = "{quest:5661}: письмо (отправитель — {npc:11407})",
	-- {npc:4606} Aelthalyste · {zone:1458} Undercity · {object:36070} War Quarter · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades
	["Hand the letter to {npc:4606} in the {zone:1458}'s {object:36070}: travel to {zone:1454} and take the zeppelin to {zone:1420}."] = "Передайте письмо: вас ждёт {npc:4606} ({zone:1458}, {object:36070}). Отправляйтесь в город {zone:1454}, затем летите на дирижабле в зону {zone:1420}.",

	-- Step 8: Touch of Weakness: Ur'kyo's letter
	-- {quest:5662} Touch of Weakness · {npc:6018} Ur'kyo
	["{quest:5662}: {npc:6018}'s letter"] = "{quest:5662}: письмо (отправитель — {npc:6018})",
	-- {npc:4606} Aelthalyste · {zone:1458} Undercity · {object:36070} War Quarter · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades
	["Hand the letter to {npc:4606} in the {zone:1458}'s {object:36070}: the zeppelin from the tower outside {zone:1454} lands in {zone:1420}."] = "Передайте письмо: вас ждёт {npc:4606} ({zone:1458}, {object:36070}). С башни за городом {zone:1454} летите на дирижабле в зону {zone:1420}.",

	-- Step 9: Touch of Weakness: Miles Welsh's letter
	-- {quest:5663} Touch of Weakness · {npc:3044} Miles Welsh
	["{quest:5663}: {npc:3044}'s letter"] = "{quest:5663}: письмо (отправитель — {npc:3044})",

	-- Step 10: Dark Sacrifice: Ur'kyo
	-- {zone:1454} Orgrimmar · {npc:6018} Ur'kyo · {object:172961} Valley of Spirits · {quest:5644} Dark Sacrifice · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["At 20 in {zone:1454}, {npc:6018} in the {object:172961} hands you a {quest:5644} letter for {npc:4606} in the {zone:1458}."] = "На 20-м уровне {npc:6018} даст письмо по заданию «{quest:5644}». Ищите его здесь: {zone:1454}, {object:172961}. Получатель — {npc:4606} ({zone:1458}).",
	-- {npc:6018} Ur'kyo · {quest:5644} Dark Sacrifice
	["{npc:6018}: take his {quest:5644} letter"] = "{npc:6018}: возьмите у него письмо по заданию «{quest:5644}»",

	-- Step 11: Dark Sacrifice: Miles Welsh
	-- {zone:1456} Thunder Bluff · {npc:3044} Miles Welsh · {area:1640} Spirit Rise · {quest:5644} Dark Sacrifice · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["At 20 in {zone:1456}, {npc:3044} in the cave under {area:1640} hands you a {quest:5644} letter for {npc:4606} in the {zone:1458}."] = "На 20-м уровне отправляйтесь в город {zone:1456}. Ваш ориентир — {area:1640}: в пещере под вершиной {npc:3044} даст письмо по заданию «{quest:5644}». Получатель — {npc:4606} ({zone:1458}).",
	-- {npc:3044} Miles Welsh · {quest:5644} Dark Sacrifice
	["{npc:3044}: take his {quest:5644} letter"] = "{npc:3044}: возьмите у него письмо по заданию «{quest:5644}»",

	-- Step 12: Dark Sacrifice: Aelthalyste
	-- {npc:4606} Aelthalyste · {object:36070} War Quarter · {quest:5679} Dark Sacrifice · {spell:2944} Devouring Plague
	["At 20, {npc:4606} in the {object:36070} teaches {quest:5679} with a quest she gives and takes back at once (its text still speaks of {spell:2944}, which every priest now learns from the trainer)."] = "На 20-м уровне {npc:4606} (район {object:36070}) научит вас заклинанию «{quest:5679}»: примите у неё задание и сразу сдайте. В тексте задания всё ещё упоминается заклинание «{spell:2944}», хотя теперь все жрецы изучают его у учителя.",

	-- Step 13: Dark Sacrifice: Ur'kyo's letter
	-- {quest:5646} Dark Sacrifice · {npc:6018} Ur'kyo
	["{quest:5646}: {npc:6018}'s letter"] = "{quest:5646}: письмо (отправитель — {npc:6018})",

	-- Step 14: Dark Sacrifice: Miles Welsh's letter
	-- {quest:5644} Dark Sacrifice · {npc:3044} Miles Welsh
	["{quest:5644}: {npc:3044}'s letter"] = "{quest:5644}: письмо (отправитель — {npc:3044})",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10, go to {npc:4606} in the {zone:1458}'s {object:36070}. Priest trainers elsewhere ({npc:6018} in {zone:1454}, {npc:3706} in {area:362}, {npc:3044} in {zone:1456}) send you to her with a quest of the same name."] = "На 10-м уровне идите к NPC {npc:4606} ({zone:1458}, {object:36070}). Учителя жрецов в других местах ({npc:6018} — {zone:1454}, {npc:3706} — {area:362}, {npc:3044} — {zone:1456}) отправляют вас к ней с одноименным заданием.",
	-- ["At 20, {npc:4606} teaches {quest:5644}. {npc:6018} in {zone:1454} and {npc:3044} in {zone:1456} send you to her with a quest of the same name."] = "На 20-м уровне {npc:4606} обучает заклинанию {quest:5644}. {npc:6018} ({zone:1454}) и {npc:3044} ({zone:1456}) отправляют вас к ней с одноименным заданием.",
	-- ["The Undead priest spells: {spell:2652} at 10, {quest:5644} at 20."] = "Заклинания жрецов-нежити: {spell:2652} на 10-м уровне, {quest:5644} на 20-м.",
}
