-- Russian (ruRU): the guide forever/class/priest/desperate-prayer-and-chastise (forever/class/priest/desperate-prayer-and-chastise.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:5634} Desperate Prayer · {quest:5641} Chastise
	["{quest:5634} and {quest:5641}"] = "{quest:5634} и {quest:5641}",
	-- {quest:5634} Desperate Prayer · {quest:5641} Chastise
	["The Dwarf priest spells: {quest:5634} at 10, {quest:5641} (new in Forever) at 20. Free, no objectives."] = "Заклинания жрецов-дворфов: {quest:5634} на 10-м уровне, {quest:5641} (новое в Forever) на 20-м. Бесплатно, без задач.",

	-- Step 1: Desperate Prayer: Maxan Anvol
	-- {npc:1226} Maxan Anvol · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10, {npc:1226}, the priest trainer inside the {area:2102} in {area:131}, hands you a {quest:5634} letter for {npc:11406}. {area:131} is on the road up to {zone:1455}."] = "На 10-м уровне отправляйтесь в поселение {area:131}. Найдите {area:2102} и зайдите внутрь: там учитель жрецов {npc:1226} даст вам письмо по заданию «{quest:5634}». Получатель — {npc:11406}. {area:131} находится на дороге, ведущей вверх в город {zone:1455}.",
	-- {npc:1226} Maxan Anvol · {quest:5634} Desperate Prayer
	["{npc:1226}: take his {quest:5634} letter"] = "{npc:1226}: возьмите у него письмо по заданию «{quest:5634}»",

	-- Step 2: Desperate Prayer: Priestess Josetta
	-- {zone:1429} Elwynn Forest · {npc:377} Priestess Josetta · {area:87} Goldshire · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["At 10 in {zone:1429}, {npc:377}, upstairs in the Lion's Pride Inn in {area:87}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455} (the {area:2257} from {zone:1453}'s {object:28027})."] = "На 10-м уровне отправляйтесь в поселение {area:87} (зона — {zone:1429}). На втором этаже таверны «Гордость льва» {npc:377} даст вам письмо по заданию «{quest:5634}». Получатель — {npc:11406}, город — {zone:1455}. Маршрут туда: {zone:1453} → {object:28027} → {area:2257}.",
	-- {npc:377} Priestess Josetta · {quest:5634} Desperate Prayer
	["{npc:377}: take her {quest:5634} letter"] = "{npc:377}: возьмите у неё письмо по заданию «{quest:5634}»",

	-- Step 3: Desperate Prayer: Nara Meideros
	-- {zone:1453} Stormwind · {npc:11397} Nara Meideros · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {npc:376} High Priestess Laurena
	["At 10 in {zone:1453}, {npc:11397}, the priest trainer in the Park (the night elf quarter on the city's west side), hands you a {quest:5634} letter for {npc:11406} in {zone:1455}. {npc:376} in the Cathedral has none for Dwarves."] = "На 10-м уровне отправляйтесь в город {zone:1453}, в Парк — квартал ночных эльфов на западе города. Там учитель жрецов {npc:11397} даст вам письмо по заданию «{quest:5634}». Получатель — {npc:11406}, город — {zone:1455}. В соборе {npc:376} не даёт дворфам такого письма.",
	-- {npc:11397} Nara Meideros · {quest:5634} Desperate Prayer
	["{npc:11397}: take her {quest:5634} letter"] = "{npc:11397}: возьмите у неё письмо по заданию «{quest:5634}»",

	-- Step 4: Desperate Prayer: Laurna Morninglight
	-- {zone:1438} Teldrassil · {npc:3600} Laurna Morninglight · {area:186} Dolanaar · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10 in {zone:1438}, {npc:3600}, in the building at the north edge of {area:186}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455}."] = "На 10-м уровне отправляйтесь в поселение {area:186} (зона — {zone:1438}). В здании на северной окраине {npc:3600} даст вам письмо по заданию «{quest:5634}». Получатель — {npc:11406}, город — {zone:1455}.",
	-- {npc:3600} Laurna Morninglight · {quest:5634} Desperate Prayer
	["{npc:3600}: take her {quest:5634} letter"] = "{npc:3600}: возьмите у неё письмо по заданию «{quest:5634}»",

	-- Step 5: Desperate Prayer: Priestess Alathea
	-- {zone:1457} Darnassus · {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {quest:5634} Desperate Prayer · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 10 in {zone:1457}, {npc:11401}, on the upper balcony of the Temple of the Moon beside {npc:7999}, hands you a {quest:5634} letter for {npc:11406} in {zone:1455}."] = "На 10-м уровне отправляйтесь в город {zone:1457}. Письмо вам даст {npc:11401}: она стоит на верхнем балконе Храма Луны, рядом — {npc:7999}. Задание — «{quest:5634}», получатель — {npc:11406}, город — {zone:1455}.",
	-- {npc:11401} Priestess Alathea · {quest:5634} Desperate Prayer
	["{npc:11401}: take her {quest:5634} letter"] = "{npc:11401}: возьмите у неё письмо по заданию «{quest:5634}»",

	-- Step 6: Desperate Prayer: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {quest:5639} Desperate Prayer
	["At 10, go to {npc:11406} in the {object:32386}, in {zone:1455}'s {object:32362} (north-west of the city): he gives {quest:5639} and takes it back at once. No letter needed. {quest:5639} heals you instantly, costs no mana and has a long cooldown: keep it for emergencies."] = "На 10-м уровне отправляйтесь в город {zone:1455}. На северо-западе города найдите район {object:32362}, затем {object:32386}. Там вас ждёт {npc:11406}: возьмите у него задание «{quest:5639}» и тут же сдайте. Письмо не нужно. {quest:5639} мгновенно исцеляет вас и не расходует ману, но долго восстанавливается. Приберегите заклинание на крайний случай.",

	-- Step 7: Desperate Prayer: Maxan Anvol's letter
	-- {quest:5637} Desperate Prayer · {npc:1226} Maxan Anvol
	["{quest:5637}: {npc:1226}'s letter"] = "{quest:5637}: письмо даёт {npc:1226}",
	-- {area:131} Kharanos · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {quest:5637} Desperate Prayer · {zone:1453} Stormwind
	["Follow the road up from {area:131} into {zone:1455} and west to the {object:32362}: {npc:11406} in the {object:32386} takes the letter and teaches {quest:5637}. The letter tells you to head to {zone:1453}, but the one who wants you is Rohan in {zone:1455}."] = "Поднимайтесь по дороге: {area:131} → {zone:1455}. В городе идите на запад в район {object:32362}, затем найдите {object:32386}. Там {npc:11406} примет письмо и научит вас заклинанию «{quest:5637}». В письме указан город {zone:1453}, но вас ждёт Рохан в городе {zone:1455}.",

	-- Step 8: Desperate Prayer: Josetta's letter
	-- {quest:5635} Desperate Prayer
	["{quest:5635}: Josetta's letter"] = "{quest:5635}: письмо Жозетты",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: the {area:2257} from {zone:1453}'s {object:28027}."] = "Отправляйтесь по маршруту: {zone:1453} → {object:28027} → {area:2257} → {zone:1455} → {object:32362} → {object:32386}. Там вас ждёт {npc:11406}. Передайте ему письмо.",

	-- Step 9: Desperate Prayer: Nara's letter
	-- {quest:5638} Desperate Prayer
	["{quest:5638}: Nara's letter"] = "{quest:5638}: письмо Нары",

	-- Step 10: Desperate Prayer: Laurna Morninglight's letter
	-- {quest:5636} Desperate Prayer · {npc:3600} Laurna Morninglight
	["{quest:5636}: {npc:3600}'s letter"] = "{quest:5636}: письмо даёт {npc:3600}",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1438} Teldrassil · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {zone:1437} Wetlands · {zone:1432} Loch Modan · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: from {zone:1438}, the boat from {area:702} to {area:442}, the boat to {area:150} and the road north through the {zone:1437} and {zone:1432} (or the boat to {area:17203} and the {area:2257})."] = "Письмо примет {npc:11406}. Ищите его здесь: {zone:1455} → {object:32362} → {object:32386}. Если ваша отправная точка — {zone:1438}, плывите первым кораблём по маршруту {area:702} → {area:442}, затем пересядьте на корабль до следующей пристани — {area:150}. Дальше идите по дороге на север через зоны {zone:1437} и {zone:1432}. Другой вариант — корабль до пристани {area:17203}, затем {area:2257}.",

	-- Step 11: Desperate Prayer: Alathea's letter
	-- {quest:5640} Desperate Prayer
	["{quest:5640}: Alathea's letter"] = "{quest:5640}: письмо Алатеи",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1453} Stormwind · {zone:1457} Darnassus · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand the letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: its text says {zone:1453}, but Rohan is in {zone:1455}. From {zone:1457}, the portal down to {area:702}, the boat to {area:442}, then {area:150} and the road north (or {area:17203} and the {area:2257})."] = "Письмо ждёт {npc:11406}. Передайте его по адресу: {zone:1455}, {object:32362}, {object:32386}. В письме указан {zone:1453}, но Рохан в другом городе — {zone:1455}. Маршрут: {zone:1457} → портал вниз → {area:702} → корабль → {area:442}. Дальше — {area:150} и дорога на север либо {area:17203} и {area:2257}.",

	-- Step 12: Desperate Prayer: an old letter
	-- {quest:5634} Desperate Prayer
	["{quest:5634}: an old letter"] = "{quest:5634}: старое письмо",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward
	["This letter also goes to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}."] = "Это письмо тоже ждёт {npc:11406}. Адрес: {zone:1455}, {object:32362}, {object:32386}.",

	-- Step 13: Chastise: High Priestess Laurena
	-- {zone:1453} Stormwind · {npc:376} High Priestess Laurena · {quest:5641} Chastise · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {object:28027} Dwarven District
	["At 20 in {zone:1453}, {npc:376} at the altar of the Cathedral of Light hands you a {quest:5641} letter for {npc:11406} in {zone:1455} (the {area:2257} from the {object:28027})."] = "На 20-м уровне у алтаря Собора Света (город — {zone:1453}) вас ждёт {npc:376}. Она даст письмо по заданию «{quest:5641}». Получатель — {npc:11406}, город — {zone:1455}. Туда идёт {area:2257}; вход в районе «{object:28027}».",
	-- {npc:376} High Priestess Laurena · {quest:5641} Chastise
	["{npc:376}: take her {quest:5641} letter"] = "{npc:376}: возьмите у неё письмо по заданию «{quest:5641}»",

	-- Step 14: Chastise: Priestess Alathea
	-- {zone:1457} Darnassus · {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {quest:5641} Chastise · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["At 20 in {zone:1457}, {npc:11401}, on the upper balcony of the Temple of the Moon beside {npc:7999}, hands you a {quest:5641} letter for {npc:11406} in {zone:1455}."] = "На 20-м уровне отправляйтесь в Храм Луны (город — {zone:1457}). На верхнем балконе стоят {npc:11401} и рядом с ней {npc:7999}. Возьмите у Алатеи письмо по заданию «{quest:5641}». Получатель — {npc:11406}, город — {zone:1455}.",
	-- {npc:11401} Priestess Alathea · {quest:5641} Chastise
	["{npc:11401}: take her {quest:5641} letter"] = "{npc:11401}: возьмите у неё письмо по заданию «{quest:5641}»",

	-- Step 15: Chastise: High Priest Rohan
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {quest:5641} Chastise · {spell:6346} Fear Ward
	["At 20, {npc:11406} in the {object:32386} teaches {quest:5641} with a quest he gives and takes back at once. Forever renamed it from A Lack of Fear: {quest:5641} damages a humanoid and roots it for 2 seconds (instant, 2-minute cooldown), and every priest now trains {spell:6346}."] = "На 20-м уровне вас ждёт {npc:11406} (место — {object:32386}). Примите у него задание и сразу сдайте ему же, чтобы выучить «{quest:5641}». В Forever задание «Бесстрашие» переименовали: «{quest:5641}» наносит урон гуманоиду и обездвиживает его на 2 секунды (применяется мгновенно, восстановление — 2 минуты). Теперь любой жрец может выучить «{spell:6346}» у учителя.",

	-- Step 16: Chastise: Laurena's letter
	-- {quest:5645} Chastise
	["{quest:5645}: Laurena's letter"] = "{quest:5645}: письмо Лорены",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {quest:5645} Chastise
	["Hand Laurena's letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: he teaches {quest:5645}."] = "Письмо Лорены ждёт {npc:11406}. Передайте ему письмо и выучите «{quest:5645}». Адрес: {zone:1455}, {object:32362}, {object:32386}.",

	-- Step 17: Chastise: Alathea's letter
	-- {quest:5647} Chastise
	["{quest:5647}: Alathea's letter"] = "{quest:5647}: письмо Алатеи",
	-- {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {zone:1455} Ironforge · {object:32362} Mystic Ward · {zone:1457} Darnassus · {area:702} Rut'theran Village · {area:442} Auberdine · {area:150} Menethil Harbor · {zone:1437} Wetlands · {zone:1432} Loch Modan · {area:17203} Stormwind Harbor · {area:2257} Deeprun Tram
	["Hand Alathea's letter to {npc:11406} in the {object:32386}, {zone:1455}'s {object:32362}: from {zone:1457}, the boats via {area:702} and {area:442} to {area:150}, then the road north through the {zone:1437} and {zone:1432} (or the boat to {area:17203} and the {area:2257})."] = "Письмо Алатеи ждёт {npc:11406}. Передайте его по адресу: {zone:1455}, {object:32362}, {object:32386}. Начало пути — {zone:1457}. Маршрут на кораблях: {area:702} → {area:442} → {area:150}. Затем идите по дороге на север через две зоны: {zone:1437} и {zone:1432}. Другой вариант — корабль до порта «{area:17203}», затем {area:2257}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10, go to {npc:11406} in the {object:32386}, in {zone:1455}'s {object:32362}. Forever's quest text names Rohan, but the quest data has {npc:376} in {zone:1453}'s Cathedral of Light take it: try Rohan first, then Laurena (the {area:2257} links the cities)."] = "На 10-м уровне идите к NPC {npc:11406} ({object:32386}, {zone:1455}, {object:32362}). В тексте задания Forever назван Рохан, но по данным задания его принимает {npc:376} (Собор Света, {zone:1453}): сначала попробуйте Рохана, затем Лорену (города связывает {area:2257}).",
	-- ["At 20, {npc:11406} teaches {quest:5641}. {npc:376} in {zone:1453} and {npc:11401} in {zone:1457} send you to him with a quest of the same name."] = "На 20-м уровне {npc:11406} обучает заклинанию {quest:5641}. {npc:376} ({zone:1453}) и {npc:11401} ({zone:1457}) отправляют вас к нему с одноименным заданием.",
	-- ["If Rohan did not take it: {npc:376} is in the Cathedral of Light. Take the {area:2257} from {object:171524}."] = "Если Рохан не принял задание: {npc:376} — в Соборе Света. Поезжайте на поезде ({area:2257}) из места {object:171524}.",
	-- ["The Human and Dwarf priest spells: {quest:5634} at 10, {quest:5641} for Dwarves at 20."] = "Заклинания жрецов-людей и дворфов: {quest:5634} на 10-м уровне, {quest:5641} для дворфов на 20-м.",
}
