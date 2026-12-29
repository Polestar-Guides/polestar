-- Russian (ruRU): the guide forever/class/priest/confounding-flash-and-contingency-plan (forever/class/priest/confounding-flash-and-contingency-plan.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94817} Confounding Flash · {quest:94818} Contingency Plan
	["{quest:94817} and {quest:94818}"] = "{quest:94817} и {quest:94818}",
	-- {quest:94817} Confounding Flash · {quest:94818} Contingency Plan
	["The Gnome priest spells, new in Forever: {quest:94817} at 10, {quest:94818} at 20. Free, no objectives."] = "Заклинания жрецов-гномов, новые в Forever: {quest:94817} на 10-м уровне, {quest:94818} на 20-м. Бесплатно, без задач.",

	-- Step 1: Confounding Flash: Maxan Anvol
	-- {npc:1226} Maxan Anvol · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {quest:94817} Confounding Flash · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["At 10, {npc:1226}, the priest trainer inside the {area:2102} in {area:131}, hands you a {quest:94817} letter for {npc:258785} in {zone:1455}. {area:131} is on the road up to the city."] = "На 10-м уровне учитель жрецов {npc:1226} даст вам письмо по заданию {quest:94817}. Ищите его внутри: поселение — {area:131}, здание — {area:2102}. Адресат — {npc:258785}, город — {zone:1455}. По дороге наверх в город вы проедете через поселение {area:131}.",
	-- {npc:1226} Maxan Anvol · {quest:94817} Confounding Flash
	["{npc:1226}: take his {quest:94817} letter"] = "{npc:1226}: возьмите у него письмо по заданию {quest:94817}",

	-- Step 2: Confounding Flash: Priestess Josetta
	-- {zone:1429} Elwynn Forest · {npc:377} Priestess Josetta · {area:87} Goldshire · {quest:94817} Confounding Flash · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["At 10 in {zone:1429}, {npc:377}, upstairs in the Lion's Pride Inn in {area:87}, hands you a {quest:94817} letter for {npc:258785} in {zone:1455}."] = "На 10-м уровне {npc:377} даст вам письмо по заданию {quest:94817}. Она на верхнем этаже таверны «Гордость льва»: поселение — {area:87}, зона — {zone:1429}. Адресат — {npc:258785}, город — {zone:1455}.",
	-- {npc:377} Priestess Josetta · {quest:94817} Confounding Flash
	["{npc:377}: take her {quest:94817} letter"] = "{npc:377}: возьмите у неё письмо по заданию «{quest:94817}»",

	-- Step 3: Confounding Flash: High Priestess Laurena
	-- {zone:1453} Stormwind · {npc:376} High Priestess Laurena · {quest:94817} Confounding Flash · {npc:258785} High Priestess Mims · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {object:28027} Dwarven District
	["At 10 in {zone:1453}, {npc:376} at the altar of the Cathedral of Light hands you a {quest:94817} letter for {npc:258785} in {zone:1455} (the {area:2257} from the {object:28027})."] = "На 10-м уровне отправляйтесь в город {zone:1453}. У алтаря в Соборе Света {npc:376} даст вам письмо по заданию «{quest:94817}». Получатель — {npc:258785}, город — {zone:1455}. Туда идёт {area:2257}; место отправления — {object:28027}.",
	-- {npc:376} High Priestess Laurena · {quest:94817} Confounding Flash
	["{npc:376}: take her {quest:94817} letter"] = "{npc:376}: возьмите у неё письмо по заданию «{quest:94817}»",

	-- Step 4: Confounding Flash: High Priestess Mims
	-- {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:11406} High Priest Rohan · {quest:94817} Confounding Flash
	["At 10, go to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362} (north-west of the city), right beside {npc:11406}: she gives {quest:94817} and takes it back at once. No letter needed. {quest:94817} confuses up to five enemies around you for 3 seconds (any damage wakes them) on a 2-minute cooldown: time to step back and heal, or to run."] = "На 10-м уровне отправляйтесь в город {zone:1455}, в район {object:32362} на северо-западе города. Найдите {object:32386}: там рядом с {npc:11406} стоит {npc:258785}. Она даст задание «{quest:94817}», и вы сможете тут же его сдать. Письмо не нужно. {quest:94817} дезориентирует до пяти противников вокруг вас на 3 секунды. Любой урон снимает эффект. Восстановление — 2 минуты. Дезориентация даёт время отступить и подлечиться или убежать.",

	-- Step 5: Confounding Flash: Maxan Anvol's letter
	-- {quest:94824} Confounding Flash · {npc:1226} Maxan Anvol
	["{quest:94824}: {npc:1226}'s letter"] = "{quest:94824}: письмо даёт {npc:1226}",
	-- {area:131} Kharanos · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {quest:94824} Confounding Flash
	["Follow the road up from {area:131} into {zone:1455} and to the {object:32362}: {npc:258785} in the {object:32386} takes the letter and teaches {quest:94824}."] = "Поднимайтесь по дороге: {area:131} → {zone:1455} → {object:32362}. Найдите {object:32386}: там {npc:258785} примет письмо и научит вас заклинанию «{quest:94824}».",

	-- Step 6: Confounding Flash: Josetta's letter
	-- {quest:94822} Confounding Flash
	["{quest:94822}: Josetta's letter"] = "{quest:94822}: письмо Жозетты",
	-- {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Hand the letter to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}: the {area:2257} from {zone:1453}'s {object:28027}."] = "Отправляйтесь по маршруту: {zone:1453} → {object:28027} → {area:2257} → {zone:1455} → {object:32362} → {object:32386}. Там вас ждёт {npc:258785}. Передайте ей письмо.",

	-- Step 7: Confounding Flash: Laurena's letter
	-- {quest:94821} Confounding Flash
	["{quest:94821}: Laurena's letter"] = "{quest:94821}: письмо Лорены",

	-- Step 8: Confounding Flash: a letter from another trainer
	-- {quest:94823} Confounding Flash
	["{quest:94823}: a letter from another trainer"] = "{quest:94823}: письмо другого учителя",
	-- {quest:94823} Confounding Flash · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["Any {quest:94823} letter goes to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Любое письмо по заданию «{quest:94823}» примет {npc:258785}. Ищите её здесь: {zone:1455} → {object:32362} → {object:32386}.",

	-- Step 9: Confounding Flash: a letter from another trainer
	-- {quest:94825} Confounding Flash
	["{quest:94825}: a letter from another trainer"] = "{quest:94825}: письмо другого учителя",
	-- {quest:94825} Confounding Flash · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["Any {quest:94825} letter goes to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Любое письмо по заданию «{quest:94825}» примет {npc:258785}. Ищите её здесь: {zone:1455} → {object:32362} → {object:32386}.",

	-- Step 10: Confounding Flash: a letter from another trainer
	-- {quest:94826} Confounding Flash
	["{quest:94826}: a letter from another trainer"] = "{quest:94826}: письмо другого учителя",
	-- {quest:94826} Confounding Flash · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["Any {quest:94826} letter goes to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Любое письмо по заданию «{quest:94826}» примет {npc:258785}. Ищите её здесь: {zone:1455} → {object:32362} → {object:32386}.",

	-- Step 11: Contingency Plan: High Priestess Laurena
	-- {zone:1453} Stormwind · {npc:376} High Priestess Laurena · {quest:94818} Contingency Plan · {npc:258785} High Priestess Mims · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {object:28027} Dwarven District
	["At 20 in {zone:1453}, {npc:376} at the altar of the Cathedral of Light hands you a {quest:94818} letter for {npc:258785} in {zone:1455} (the {area:2257} from the {object:28027})."] = "На 20-м уровне отправляйтесь в город {zone:1453}. У алтаря в Соборе Света {npc:376} даст вам письмо по заданию «{quest:94818}». Получатель — {npc:258785}, город — {zone:1455}. Туда идёт {area:2257}; место отправления — {object:28027}.",
	-- {npc:376} High Priestess Laurena · {quest:94818} Contingency Plan
	["{npc:376}: take her {quest:94818} letter"] = "{npc:376}: возьмите у неё письмо по заданию «{quest:94818}»",

	-- Step 12: Contingency Plan: High Priestess Mims
	-- {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {quest:94818} Contingency Plan · {spell:139} Renew · {spell:17} Power Word: Shield
	["At 20, {npc:258785} in the {object:32386} teaches {quest:94818} with a quest she gives and takes back at once. {quest:94818} wards a friend for 30 seconds: if they drop below 35% health, they get a shield and a heal over time at once (it stacks with {spell:139} and {spell:17}). 5-minute cooldown."] = "На 20-м уровне найдите {object:32386}. Там {npc:258785} научит вас заклинанию «{quest:94818}»: возьмите у неё задание и тут же сдайте. {quest:94818} защищает союзника на 30 секунд: если его здоровье упадёт ниже 35%, он сразу получит и щит, и эффект периодического исцеления. Защита сочетается с заклинаниями «{spell:139}» и «{spell:17}». Восстановление — 5 минут.",

	-- Step 13: Contingency Plan: Laurena's letter
	-- {quest:94819} Contingency Plan
	["{quest:94819}: Laurena's letter"] = "{quest:94819}: письмо Лорены",
	-- {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Hand Laurena's letter to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}: the {area:2257} from {zone:1453}'s {object:28027}."] = "Отправляйтесь по маршруту: {zone:1453} → {object:28027} → {area:2257} → {zone:1455} → {object:32362} → {object:32386}. Там вас ждёт {npc:258785}. Передайте ей письмо Лорены.",

	-- Step 14: Contingency Plan: a letter from another trainer
	-- {quest:94820} Contingency Plan
	["{quest:94820}: a letter from another trainer"] = "{quest:94820}: письмо другого учителя",
	-- {quest:94820} Contingency Plan · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["Any {quest:94820} letter goes to {npc:258785} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Любое письмо по заданию «{quest:94820}» примет {npc:258785}. Ищите её здесь: {zone:1455} → {object:32362} → {object:32386}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10, go to {npc:258785} in the {object:32386}, in {zone:1455}'s {object:32362}. {npc:1226} in {area:131}, {npc:377} in {area:87} and {npc:376} in {zone:1453} send you to her with a quest of the same name (its text may say {zone:1453}: Mims is in {zone:1455})."] = "На 10-м уровне идите к NPC {npc:258785} ({object:32386}, {object:32362}, {zone:1455}). {npc:1226} ({area:131}), {npc:377} ({area:87}) и {npc:376} ({zone:1453}) отправляют вас к ней с одноименным заданием (в его тексте может быть указан город {zone:1453}: Мимс находится в городе {zone:1455}).",
	-- ["At 20, {npc:258785} teaches {quest:94818}. {npc:376} in {zone:1453} sends you to her with a quest of the same name."] = "На 20-м уровне {npc:258785} обучает заклинанию {quest:94818}. {npc:376} ({zone:1453}) отправляет вас к ней с одноименным заданием.",
	-- ["The Gnome priest spells, new in Forever: one at 10, one at 20."] = "Заклинания жрецов-гномов, новые в Forever: одно на 10-м уровне, другое на 20-м.",
}
