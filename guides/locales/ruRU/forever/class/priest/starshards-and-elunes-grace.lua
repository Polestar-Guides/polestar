-- Russian (ruRU): the guide forever/class/priest/starshards-and-elunes-grace (forever/class/priest/starshards-and-elunes-grace.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:10797} Starshards · {spell:2651} Elune's Grace
	["{spell:10797} and {spell:2651}"] = "{spell:10797} и {spell:2651}",
	-- {spell:10797} Starshards · {spell:2651} Elune's Grace
	["The Night Elf priest spells: {spell:10797} at 10, {spell:2651} at 20. Free, no objectives."] = "Заклинания жрецов – ночных эльфов: «{spell:10797}» на 10-м уровне, «{spell:2651}» на 20-м. Бесплатно, без задач.",

	-- Step 1: Starshards: Laurna Morninglight
	-- {npc:3600} Laurna Morninglight · {area:186} Dolanaar · {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["At 10, {npc:3600}, the priest trainer in the building at the north edge of {area:186}, hands you {quest:5628}, a letter for {npc:11401} in {zone:1457}. {area:186} is on the road west to {zone:1457}."] = "На 10-м уровне в здании на северной окраине поселения {area:186} учительница жрецов {npc:3600} даст вам задание {quest:5628} и письмо. Получатель — {npc:11401}, город — {zone:1457}. Через {area:186} на запад идёт дорога в город {zone:1457}.",
	-- {npc:3600} Laurna Morninglight · {quest:5628} Returning Home
	["{npc:3600}: take {quest:5628}"] = "{npc:3600}: примите задание {quest:5628}",

	-- Step 2: Starshards: Priestess Josetta
	-- {zone:1429} Elwynn Forest · {npc:377} Priestess Josetta · {area:87} Goldshire · {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["At 10 in {zone:1429}, {npc:377}, upstairs in the Lion's Pride Inn in {area:87}, hands you {quest:5628}, a letter for {npc:11401} in {zone:1457}."] = "На 10-м уровне в зоне {zone:1429} зайдите в таверну «Гордость льва» в поселении {area:87}. На верхнем этаже {npc:377} даст вам задание {quest:5628} и письмо. Получатель — {npc:11401}, город — {zone:1457}.",
	-- {npc:377} Priestess Josetta · {quest:5628} Returning Home
	["{npc:377}: take {quest:5628}"] = "{npc:377}: примите задание {quest:5628}",

	-- Step 3: Starshards: Maxan Anvol
	-- {zone:1426} Dun Morogh · {npc:1226} Maxan Anvol · {area:2102} Thunderbrew Distillery · {area:131} Kharanos · {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["At 10 in {zone:1426}, {npc:1226}, the priest trainer inside the {area:2102} in {area:131}, hands you {quest:5628}, a letter for {npc:11401} in {zone:1457}."] = "На 10-м уровне в зоне {zone:1426} отправляйтесь в поселение {area:131}. Вам нужна {area:2102}: внутри учитель жрецов {npc:1226} даст вам задание {quest:5628} и письмо. Получатель — {npc:11401}, город — {zone:1457}.",
	-- {npc:1226} Maxan Anvol · {quest:5628} Returning Home
	["{npc:1226}: take {quest:5628}"] = "{npc:1226}: примите задание {quest:5628}",

	-- Step 4: Starshards: Brother Joshua
	-- {zone:1453} Stormwind · {npc:5489} Brother Joshua · {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:11397} Nara Meideros
	["At 10 in {zone:1453}, {npc:5489} at the altar of the Cathedral of Light hands you {quest:5628}, a letter for {npc:11401} in {zone:1457}. {npc:11397} in the Park has the same letter."] = "На 10-м уровне в городе {zone:1453} у алтаря в Соборе Света {npc:5489} даст вам задание {quest:5628} и письмо. Получатель — {npc:11401}, город — {zone:1457}. В Парке такое же письмо выдаёт {npc:11397}.",
	-- {npc:5489} Brother Joshua · {quest:5628} Returning Home
	["{npc:5489}: take {quest:5628}"] = "{npc:5489}: примите задание {quest:5628}",

	-- Step 5: Starshards: Braenna Flintcrag
	-- {zone:1455} Ironforge · {npc:5142} Braenna Flintcrag · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["At 10 in {zone:1455}, {npc:5142} in the {object:32386} ({object:32362}) hands you {quest:5628}, a letter for {npc:11401} in {zone:1457}."] = "На 10-м уровне в городе {zone:1455} найдите {object:32386} (район — {object:32362}). Там {npc:5142} даст вам задание {quest:5628} и письмо. Получатель — {npc:11401}, город — {zone:1457}.",
	-- {npc:5142} Braenna Flintcrag · {quest:5628} Returning Home
	["{npc:5142}: take {quest:5628}"] = "{npc:5142}: примите задание {quest:5628}",

	-- Step 6: Starshards: Priestess Alathea
	-- {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {quest:5627} Stars of Elune · {spell:10797} Starshards
	["At 10, go to {npc:11401} on the upper balcony of the Temple of the Moon, at the south end of {zone:1457}: take the ramp up from the temple floor; she stands beside {npc:7999}. {quest:5627} is given and taken back at once and teaches {spell:10797}. No letter needed. Forever made {spell:10797} hit much harder, on a 30-second cooldown."] = "На 10-м уровне отправляйтесь в Храм Луны на южной окраине города {zone:1457}. С нижнего этажа поднимитесь по пандусу на верхний балкон. Там вас ждёт {npc:11401}, рядом с ней стоит {npc:7999}. Примите и сразу сдайте задание {quest:5627}, чтобы выучить {spell:10797}. Письмо не нужно. В Forever заклинание {spell:10797} наносит гораздо больше урона, а его время восстановления — 30 секунд.",

	-- Step 7: Starshards: Laurna Morninglight's letter
	-- {spell:10797} Starshards · {npc:3600} Laurna Morninglight
	["{spell:10797}: {npc:3600}'s letter"] = "{spell:10797}: письмо выдаёт {npc:3600}",
	-- {area:186} Dolanaar · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {npc:11401} Priestess Alathea · {quest:5629} Returning Home · {spell:10797} Starshards
	["Take the road west from {area:186} into {zone:1457} and go up to the upper balcony of the Temple of the Moon, beside {npc:7999}: {npc:11401} takes {quest:5629} and teaches {spell:10797}."] = "Из поселения {area:186} идите по дороге на запад в город {zone:1457}. Поднимитесь на верхний балкон Храма Луны, где стоит {npc:7999}. Рядом с ней {npc:11401} примет задание {quest:5629} и научит вас заклинанию {spell:10797}.",

	-- Step 8: Starshards: Josetta's letter
	-- {spell:10797} Starshards
	["{spell:10797}: Josetta's letter"] = "{spell:10797}: письмо Жозетты",
	-- {quest:5628} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["{quest:5628} goes to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: take the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Задание {quest:5628} принимает {npc:11401} на верхнем балконе Храма Луны в городе {zone:1457}. Рядом с ней стоит {npc:7999}. Порт отправления — {area:17203} или {area:150}. Сядьте на корабль до порта {area:442}, пересядьте на корабль до поселения {area:702}, затем поднимитесь через портал в город {zone:1457}.",

	-- Step 9: Starshards: Maxan Anvol's letter
	-- {spell:10797} Starshards · {npc:1226} Maxan Anvol
	["{spell:10797}: {npc:1226}'s letter"] = "{spell:10797}: письмо выдаёт {npc:1226}",
	-- {quest:5630} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["{quest:5630} goes to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: take the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Задание {quest:5630} принимает {npc:11401} на верхнем балконе Храма Луны в городе {zone:1457}. Рядом с ней стоит {npc:7999}. Порт отправления — {area:17203} или {area:150}. Сядьте на корабль до порта {area:442}, пересядьте на корабль до поселения {area:702}, затем поднимитесь через портал в город {zone:1457}.",

	-- Step 10: Starshards: Joshua's letter
	-- {spell:10797} Starshards
	["{spell:10797}: Joshua's letter"] = "{spell:10797}: письмо Джошуа",
	-- {quest:5631} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["{quest:5631} goes to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: take the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Задание {quest:5631} принимает {npc:11401} на верхнем балконе Храма Луны в городе {zone:1457}. Рядом с ней стоит {npc:7999}. Порт отправления — {area:17203} или {area:150}. Сядьте на корабль до порта {area:442}, пересядьте на корабль до поселения {area:702}, затем поднимитесь через портал в город {zone:1457}.",

	-- Step 11: Starshards: Nara's letter
	-- {spell:10797} Starshards
	["{spell:10797}: Nara's letter"] = "{spell:10797}: письмо Нары",
	-- {quest:5632} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["{quest:5632} goes to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: take the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Задание {quest:5632} принимает {npc:11401} на верхнем балконе Храма Луны в городе {zone:1457}. Рядом с ней стоит {npc:7999}. Порт отправления — {area:17203} или {area:150}. Сядьте на корабль до порта {area:442}, пересядьте на корабль до поселения {area:702}, затем поднимитесь через портал в город {zone:1457}.",

	-- Step 12: Starshards: Braenna Flintcrag's letter
	-- {spell:10797} Starshards · {npc:5142} Braenna Flintcrag
	["{spell:10797}: {npc:5142}'s letter"] = "{spell:10797}: письмо выдаёт {npc:5142}",
	-- {quest:5633} Returning Home · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["{quest:5633} goes to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: take the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Задание {quest:5633} принимает {npc:11401}. Город — {zone:1457}; поднимитесь на верхний балкон Храма Луны, где рядом с ней стоит {npc:7999}. Маршрут: {area:17203} (или {area:150}) → корабль до пристани {area:442} → корабль до пристани {area:702} → портал наверх, в город {zone:1457}.",

	-- Step 13: Elune's Grace: High Priestess Laurena
	-- {zone:1453} Stormwind · {npc:376} High Priestess Laurena · {spell:2651} Elune's Grace · {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:11397} Nara Meideros
	["At 20 in {zone:1453}, {npc:376} at the altar of the Cathedral of Light hands you an {spell:2651} letter for {npc:11401} in {zone:1457}. {npc:11397} in the Park has the same letter."] = "На 20-м уровне в городе {zone:1453} вас ждёт {npc:376}. У алтаря в Соборе Света она даст письмо о заклинании «{spell:2651}». Получатель — {npc:11401} ({zone:1457}). В Парке такое же письмо даёт {npc:11397}.",
	-- {npc:376} High Priestess Laurena · {spell:2651} Elune's Grace
	["{npc:376}: take her {spell:2651} letter"] = "{npc:376}: возьмите у неё письмо о заклинании «{spell:2651}»",

	-- Step 14: Elune's Grace: High Priest Rohan
	-- {zone:1455} Ironforge · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {spell:2651} Elune's Grace · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["At 20 in {zone:1455}, {npc:11406} in the {object:32386} ({object:32362}) hands you an {spell:2651} letter for {npc:11401} in {zone:1457}."] = "На 20-м уровне {npc:11406} даст письмо о заклинании «{spell:2651}». Ищите его здесь: {zone:1455}, район {object:32362}, {object:32386}. Получатель — {npc:11401} ({zone:1457}).",
	-- {npc:11406} High Priest Rohan · {spell:2651} Elune's Grace
	["{npc:11406}: take his {spell:2651} letter"] = "{npc:11406}: возьмите у него письмо о заклинании «{spell:2651}»",

	-- Step 15: Elune's Grace: Priestess Alathea
	-- {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {quest:5672} Elune's Grace
	["At 20, {npc:11401} on the upper balcony of the Temple of the Moon, beside {npc:7999}, teaches {quest:5672} with a quest she gives and takes back at once. In Forever, {quest:5672} halves the chance for melee and ranged attacks to hit you for 15 seconds or until three attacks miss."] = "На 20-м уровне {npc:11401} научит вас заклинанию «{quest:5672}»: примите у неё задание и сразу сдайте. Она стоит на верхнем балконе Храма Луны, рядом с ней — {npc:7999}. В Forever {quest:5672} вдвое снижает шанс попасть по вам атакой ближнего или дальнего боя на 15 секунд или до трёх промахов.",

	-- Step 16: Elune's Grace: Laurena's letter
	-- {quest:5673} Elune's Grace
	["{quest:5673}: Laurena's letter"] = "{quest:5673}: письмо Лорены",
	-- {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["Hand Laurena's letter to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Письмо Лорены ждёт {npc:11401}. Город — {zone:1457}; поднимитесь на верхний балкон Храма Луны, где рядом с ней стоит {npc:7999}, и передайте письмо. Маршрут: {area:17203} (или {area:150}) → корабль до пристани {area:442} → корабль до пристани {area:702} → портал наверх, в город {zone:1457}.",

	-- Step 17: Elune's Grace: Nara's letter
	-- {quest:5674} Elune's Grace
	["{quest:5674}: Nara's letter"] = "{quest:5674}: письмо Нары",
	-- {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["Hand Nara's letter to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Письмо Нары ждёт {npc:11401}. Город — {zone:1457}; поднимитесь на верхний балкон Храма Луны, где рядом с ней стоит {npc:7999}, и передайте письмо. Маршрут: {area:17203} (или {area:150}) → корабль до пристани {area:442} → корабль до пристани {area:702} → портал наверх, в город {zone:1457}.",

	-- Step 18: Elune's Grace: Rohan's letter
	-- {quest:5675} Elune's Grace
	["{quest:5675}: Rohan's letter"] = "{quest:5675}: письмо Рохана",
	-- {npc:11401} Priestess Alathea · {zone:1457} Darnassus · {npc:7999} Tyrande Whisperwind · {area:17203} Stormwind Harbor · {area:150} Menethil Harbor · {area:442} Auberdine · {area:702} Rut'theran Village
	["Hand Rohan's letter to {npc:11401}, on the upper balcony of the Temple of the Moon in {zone:1457}, beside {npc:7999}: the boat from {area:17203} (or {area:150}) to {area:442}, the boat on to {area:702}, then the portal up into {zone:1457}."] = "Письмо Рохана ждёт {npc:11401}. Город — {zone:1457}; поднимитесь на верхний балкон Храма Луны, где рядом с ней стоит {npc:7999}, и передайте письмо. Маршрут: {area:17203} (или {area:150}) → корабль до пристани {area:442} → корабль до пристани {area:702} → портал наверх, в город {zone:1457}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10, go to {npc:11401} in the Temple of the Moon. Priest trainers elsewhere ({npc:3600} in {area:186}, {npc:377} in {area:87}, {npc:1226} in {area:131}) send you to her with {quest:5628}."] = "На 10-м уровне идите в Храм Луны: {npc:11401}. Учителя жрецов в других местах ({npc:3600} – {area:186}, {npc:377} – {area:87}, {npc:1226} – {area:131}) отправляют вас к ней с заданием «{quest:5628}».",
	-- ["At 20, {npc:11401} teaches {quest:5672}. {npc:376} in {zone:1453} and {npc:11406} in {zone:1455} send you to her with a quest of the same name."] = "На 20-м уровне {npc:11401} обучает: {quest:5672}. {npc:376} ({zone:1453}) и {npc:11406} ({zone:1455}) отправляют вас к ней с одноименным заданием.",
	-- ["The Night Elf priest spells: {spell:10797} at 10, {spell:2651} at 20."] = "Заклинания жрецов – ночных эльфов: «{spell:10797}» на 10-м уровне, «{spell:2651}» на 20-м.",
}
