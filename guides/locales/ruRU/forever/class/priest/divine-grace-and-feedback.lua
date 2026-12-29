-- Russian (ruRU): the guide forever/class/priest/divine-grace-and-feedback (forever/class/priest/divine-grace-and-feedback.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94773} Divine Grace · {spell:13896} Feedback
	["{quest:94773} and {spell:13896}"] = "{quest:94773} и {spell:13896}",
	-- {quest:94773} Divine Grace · {spell:13896} Feedback
	["The Human priest spells: {quest:94773} at 10 (new in Forever), {spell:13896} at 20. Free, no objectives."] = "Заклинания жрецов-людей: {quest:94773} на 10-м уровне (новое в Forever), {spell:13896} на 20-м. Бесплатно, без задач.",

	-- Step 1: Divine Grace: Priestess Josetta
	-- {npc:377} Priestess Josetta · {area:87} Goldshire · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["At 10, {npc:377}, upstairs in the Lion's Pride Inn in {area:87}, hands you a letter for {npc:376}. {area:87} is on the road north to {zone:1453}, so it costs no detour."] = "На 10-м уровне поднимитесь на второй этаж таверны «Гордость льва» (поселение — {area:87}). Там {npc:377} даст вам письмо. Получатель — {npc:376}. Сворачивать не придётся: {area:87} лежит на дороге, ведущей на север в город {zone:1453}.",
	-- {npc:377} Priestess Josetta · {quest:94773} Divine Grace
	["{npc:377}: take her {quest:94773} letter"] = "{npc:377}: возьмите у неё письмо по заданию «{quest:94773}»",

	-- Step 2: Divine Grace: Laurna Morninglight
	-- {zone:1438} Teldrassil · {npc:3600} Laurna Morninglight · {area:186} Dolanaar · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["A Human priest in {zone:1438} at 10: {npc:3600}, in the building at the north edge of {area:186}, hands you a letter for {npc:376} in {zone:1453}."] = "Если вы играете за жреца-человека и на 10-м уровне находитесь в зоне «{zone:1438}», зайдите в здание на северной окраине поселения (поселение — {area:186}). Там {npc:3600} даст вам письмо. Получатель — {npc:376}, город — {zone:1453}.",
	-- {npc:3600} Laurna Morninglight · {quest:94773} Divine Grace
	["{npc:3600}: take her {quest:94773} letter"] = "{npc:3600}: возьмите у неё письмо по заданию «{quest:94773}»",

	-- Step 3: Divine Grace: High Priestess Laurena
	-- {npc:376} High Priestess Laurena · {zone:1453} Stormwind · {object:2098} Cathedral Square · {quest:94773} Divine Grace · {spell:6788} Weakened Soul · {spell:13908} Desperate Prayer
	["At 10, go to {npc:376} at the altar of the Cathedral of Light, in {zone:1453}'s {object:2098}, and take her quest: she teaches {quest:94773} on the spot. No letter needed; one from another trainer works too (next steps). {quest:94773} instantly heals a friend below half health and clears {spell:6788}, so you can shield them again (5-minute cooldown); it does not work on yourself. Human priests do not get {spell:13908} in Forever: this is their spell instead."] = "На 10-м уровне идите к NPC {npc:376} к алтарю в Соборе Света ({object:2098}, {zone:1453}) и возьмите ее задание: она сразу обучит {quest:94773}. Письмо не нужно; подойдет и письмо от другого учителя (следующие шаги). {quest:94773} мгновенно исцеляет союзника, у которого меньше половины здоровья, и снимает {spell:6788}, так что его снова можно накрыть щитом (восстановление 5 минут); на себя не действует. Жрецы-люди в Forever не получают {spell:13908}: вместо него у них это заклинание.",

	-- Step 4: Divine Grace: Josetta's letter
	-- {quest:94774} Divine Grace
	["{quest:94774}: Josetta's letter"] = "{quest:94774}: письмо Жозетты",
	-- {npc:376} High Priestess Laurena · {quest:94774} Divine Grace
	["Hand Josetta's letter to {npc:376} at the altar of the Cathedral of Light: she teaches {quest:94774}."] = "У алтаря Собора Света вас ждёт {npc:376}. Передайте ей письмо Жозетты, и она научит вас заклинанию «{quest:94774}».",

	-- Step 5: Divine Grace: Laurna Morninglight's letter
	-- {quest:94775} Divine Grace · {npc:3600} Laurna Morninglight
	["{quest:94775}: {npc:3600}'s letter"] = "{quest:94775}: письмо (отправитель — {npc:3600})",
	-- {npc:3600} Laurna Morninglight · {npc:376} High Priestess Laurena · {zone:1453} Stormwind · {zone:1438} Teldrassil · {area:702} Rut'theran Village · {area:442} Auberdine · {area:17203} Stormwind Harbor · {quest:94775} Divine Grace
	["Hand {npc:3600}'s letter to {npc:376} at the altar of {zone:1453}'s Cathedral of Light (from {zone:1438}: the boat from {area:702} to {area:442}, then the boat to {area:17203}): she teaches {quest:94775}."] = "Письмо, которое дала {npc:3600}, ждёт {npc:376} у алтаря Собора Света (город — {zone:1453}). Передайте ей письмо, и она научит вас заклинанию «{quest:94775}». Начало пути — {zone:1438}. Маршрут на кораблях: {area:702} → {area:442} → пересадка на корабль до порта «{area:17203}».",

	-- Step 6: Divine Grace: a letter from another trainer
	-- {quest:94776} Divine Grace
	["{quest:94776}: a letter from another trainer"] = "{quest:94776}: письмо от другого учителя",
	-- {quest:94776} Divine Grace · {npc:376} High Priestess Laurena
	["Any {quest:94776} letter goes to {npc:376} at the altar of the Cathedral of Light."] = "Любое письмо по заданию «{quest:94776}» принимает {npc:376} у алтаря Собора Света.",

	-- Step 7: Divine Grace: a letter from another trainer
	-- {quest:94777} Divine Grace
	["{quest:94777}: a letter from another trainer"] = "{quest:94777}: письмо от другого учителя",
	-- {quest:94777} Divine Grace · {npc:376} High Priestess Laurena
	["Any {quest:94777} letter goes to {npc:376} at the altar of the Cathedral of Light."] = "Любое письмо по заданию «{quest:94777}» принимает {npc:376} у алтаря Собора Света.",

	-- Step 8: Divine Grace: a letter from another trainer
	-- {quest:94778} Divine Grace
	["{quest:94778}: a letter from another trainer"] = "{quest:94778}: письмо от другого учителя",
	-- {quest:94778} Divine Grace · {npc:376} High Priestess Laurena
	["Any {quest:94778} letter goes to {npc:376} at the altar of the Cathedral of Light."] = "Любое письмо по заданию «{quest:94778}» принимает {npc:376} у алтаря Собора Света.",

	-- Step 9: Divine Grace: a letter from another trainer
	-- {quest:94779} Divine Grace
	["{quest:94779}: a letter from another trainer"] = "{quest:94779}: письмо от другого учителя",
	-- {quest:94779} Divine Grace · {npc:376} High Priestess Laurena
	["Any {quest:94779} letter goes to {npc:376} at the altar of the Cathedral of Light."] = "Любое письмо по заданию «{quest:94779}» принимает {npc:376} у алтаря Собора Света.",

	-- Step 10: Feedback: High Priest Rohan
	-- {zone:1455} Ironforge · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {npc:376} High Priestess Laurena · {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:171524} Tinker Town
	["At 20 in {zone:1455}, {npc:11406} in the {object:32386} ({object:32362}) hands you a letter for {npc:376} in {zone:1453}. The {area:2257} from {object:171524} takes you there."] = "На 20-м уровне {npc:11406} даст вам письмо. Ищите его здесь: {zone:1455}, {object:32362}, {object:32386}. Получатель — {npc:376}, город — {zone:1453}. Туда идёт {area:2257}; вход в районе «{object:171524}».",
	-- {npc:11406} High Priest Rohan · {quest:5676} Arcane Feedback
	["{npc:11406}: take his {quest:5676} letter"] = "{npc:11406}: возьмите у него письмо по заданию «{quest:5676}»",

	-- Step 11: Feedback: Priestess Alathea
	-- {zone:1457} Darnassus · {npc:11401} Priestess Alathea · {npc:7999} Tyrande Whisperwind · {npc:376} High Priestess Laurena · {zone:1453} Stormwind
	["At 20 in {zone:1457}, {npc:11401}, on the upper balcony of the Temple of the Moon beside {npc:7999}, hands you a letter for {npc:376} in {zone:1453}."] = "На 20-м уровне отправляйтесь в Храм Луны (город — {zone:1457}). На верхнем балконе стоят {npc:11401} и рядом с ней {npc:7999}. Возьмите у Алатеи письмо. Получатель — {npc:376}, город — {zone:1453}.",
	-- {npc:11401} Priestess Alathea · {quest:5676} Arcane Feedback
	["{npc:11401}: take her {quest:5676} letter"] = "{npc:11401}: возьмите у неё письмо по заданию «{quest:5676}»",

	-- Step 12: Feedback: High Priestess Laurena
	-- {npc:376} High Priestess Laurena · {spell:13896} Feedback
	["At 20, {npc:376} at the altar of the Cathedral of Light teaches {spell:13896} with a quest she gives and takes back at once."] = "На 20-м уровне {npc:376} у алтаря Собора Света обучает заклинанию {spell:13896} через задание, которое она дает и сразу принимает.",

	-- Step 13: Feedback: Rohan's letter
	-- {spell:13896} Feedback
	["{spell:13896}: Rohan's letter"] = "{spell:13896}: письмо Рохана",
	-- {npc:376} High Priestess Laurena · {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:171524} Tinker Town · {zone:1455} Ironforge · {spell:13896} Feedback
	["Hand Rohan's letter to {npc:376} at the altar of {zone:1453}'s Cathedral of Light (the {area:2257} from {object:171524} in {zone:1455}): she teaches {spell:13896}."] = "У алтаря Собора Света (город — {zone:1453}) вас ждёт {npc:376}. Передайте ей письмо Рохана, и она научит вас заклинанию «{spell:13896}». Туда идёт {area:2257}; вход здесь: {zone:1455}, {object:171524}.",

	-- Step 14: Feedback: Alathea's letter
	-- {spell:13896} Feedback
	["{spell:13896}: Alathea's letter"] = "{spell:13896}: письмо Алатеи",
	-- {npc:376} High Priestess Laurena · {zone:1453} Stormwind · {zone:1457} Darnassus · {area:702} Rut'theran Village · {area:442} Auberdine · {area:17203} Stormwind Harbor · {spell:13896} Feedback
	["Hand Alathea's letter to {npc:376} at the altar of {zone:1453}'s Cathedral of Light (from {zone:1457}: the portal down to {area:702}, the boat to {area:442}, then the boat to {area:17203}): she teaches {spell:13896}."] = "У алтаря Собора Света (город — {zone:1453}) вас ждёт {npc:376}. Передайте ей письмо Алатеи, и она научит вас заклинанию «{spell:13896}». Маршрут: {zone:1457} → портал вниз → {area:702} → корабль → {area:442} → корабль → {area:17203}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 20, {npc:376} teaches {spell:13896}. {npc:11406} in {zone:1455} and {npc:11401} in {zone:1457} send you to her with a quest of the same name."] = "На 20-м уровне {npc:376} обучает: {spell:13896}. {npc:11406} ({zone:1455}) и {npc:11401} ({zone:1457}) отправят вас к ней с одноименным заданием.",
	-- ["The Human priest spells: {quest:94773} at 10, {spell:13896} at 20."] = "Заклинания жрецов-людей: {quest:94773} на 10-м уровне, {spell:13896} на 20-м.",
}
