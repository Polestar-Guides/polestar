-- Russian (ruRU): the guide forever/class/rogue/blade-of-cunning-horde (forever/class/rogue/blade-of-cunning-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {item:7298} Blade of Cunning
	["{item:7298} (Horde)"] = "{item:7298} (Орда)",
	["A dagger at 10 from your home town's rogue quests."] = "Кинжал на 10-м уровне за задания разбойников в вашем родном городе.",

	-- Step 1: Therzok
	-- {npc:3170} Kaplak · {area:362} Razor Hill · {quest:1859} Therzok · {zone:1454} Orgrimmar · {quest:1963} The Shattered Hand
	["At 10 {npc:3170}, the rogue trainer in {area:362}, sends you to {quest:1859} in {zone:1454}. It is only a pointer: an Orc already in {zone:1454} can skip it and take {quest:1963} from {quest:1859} straight away."] = "На 10-м уровне {npc:3170}, учитель разбойников в поселении {area:362}, даёт задание «{quest:1859}» и отправляет вас в город {zone:1454}. Это лишь наводка: если вы играете за орка и уже добрались до города {zone:1454}, пропустите её. {quest:1859} сразу даст вам задание «{quest:1963}».",

	-- Step 2: The Shattered Hand
	-- {quest:1859} Therzok · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {quest:1963} The Shattered Hand
	["{quest:1859} stands in the {object:172960}, the canyon under the {object:172982}. Trolls: take {quest:1963} from him at 10."] = "{quest:1859} стоит здесь: {object:172960} – ущелье под районом {object:172982}. Тролли: на 10-м уровне возьмите у него задание {quest:1963}.",

	-- Step 3: Tazan
	-- {npc:6494} Tazan · {area:391} Merchant Coast · {area:392} Ratchet
	["{npc:6494} (level 13, not elite) is a troll pirate on the {area:391} south of {area:392}: he walks the fenced hill path between the lower pirate camp by the beached ship and the upper camp by a big tree. Fight him at the foot of the hill, away from the camps. He always drops his satchel and is back 4 1/2 minutes after a death; one satchel per kill, so two rogues need two kills. Hand the satchel in unopened: picking its lock now destroys it and you must kill him again."] = "{npc:6494} — тролль-пират 13-го уровня, не элита. Ищите его в районе {area:391}, к югу от города {area:392}. Он ходит по огороженной тропе на холме между нижним пиратским лагерем у выброшенного на берег корабля и верхним лагерем у большого дерева. Сражайтесь у подножия холма, подальше от лагерей. Сумка падает всегда, но за убийство достаётся только одна: двум разбойникам придётся убить пирата дважды. После смерти он появляется через 4 минуты 30 секунд. Сдайте сумку нераспечатанной: если сейчас взломать замок, сумка исчезнет и пирата придётся убить ещё раз.",

	-- Step 4: Back to Therzok
	-- {npc:6446} Therzok
	["Back to {npc:6446}"] = "Назад: {npc:6446}",

	-- Step 5: Tazan's Key
	-- {quest:1859} Therzok · {npc:6466} Gamon · {object:172982} Valley of Strength · {item:7208} Tazan's Key · {item:7209} Tazan's Satchel · {spell:1804} Pick Lock
	["{quest:1859} hands the satchel back: now open it. {npc:6466} (level 12) kneels by the innkeeper in the inn in the {object:172982}; stealth up and pick his pocket for {item:7208} (do not kill him: the key almost never drops). Players often kill him, so you may wait up to 5 minutes for him. Then use the key on {item:7209} in your bags. If you have trained {spell:1804}, you can pick the satchel's lock instead."] = "{quest:1859} вернёт вам сумку: теперь её нужно открыть. В районе {object:172982} зайдите в таверну: рядом с хозяином таверны стоит на коленях {npc:6466} (12-й уровень). Подкрадитесь в незаметности и обшарьте его карманы: там лежит {item:7208}. Не убивайте его: ключ почти никогда не падает. Игроки часто его убивают, так что, возможно, придётся подождать до 5 минут. Затем найдите в сумках {item:7209} и откройте ключом. Если у вас изучена способность «{spell:1804}», вместо этого можно взломать замок.",
	-- {item:7208} Tazan's Key
	["Pick Pocket Gamon for {item:7208}"] = "Обчистите карманы Гамона и добудьте {item:7208}",
	-- {item:7209} Tazan's Satchel
	["{item:7209}, once you have the key"] = "{item:7209}, когда добудете ключ",
	-- {item:7295} Tazan's Logbook
	["{item:7295}, from the satchel"] = "{item:7295}, из сумки",

	-- Step 6: Therzok's reward
	-- {npc:6446} Therzok
	["{npc:6446}'s reward"] = "Награда: {npc:6446}",

	-- Step 7: Mennet Carkad
	-- {npc:2130} Marion Call · {area:2119} Gallows' End Tavern · {area:159} Brill · {quest:1885} Mennet Carkad · {zone:1458} Undercity
	["At 10 {npc:2130}, the rogue trainer upstairs in the {area:2119} in {area:159}, sends you to {quest:1885} in the {zone:1458}."] = "На 10-м уровне {npc:2130}, учитель разбойников наверху ({area:2119}, {area:159}), отправит вас сюда: {quest:1885} ({zone:1458}).",

	-- Step 8: The Rogues' Quarter
	-- {object:36073} Rogues' Quarter
	["The {object:36073}"] = "{object:36073}",
	-- {quest:1885} Mennet Carkad · {object:36073} Rogues' Quarter
	["{quest:1885} stands in the {object:36073}."] = "{quest:1885} стоит здесь: {object:36073}.",

	-- Step 9: Astor Hadren
	-- {npc:6497} Astor Hadren · {area:228} Sepulcher · {zone:1458} Undercity
	["{npc:6497} (level 13) walks the road between the {area:228} and the {zone:1458}, north of the {area:228}. He looks like a friendly traveller with no quest mark, and both of his answers turn him hostile. His letter always drops, but guards nearby can take the kill and leave no loot; only one rogue per kill gets the letter. He is back 5 minutes after a death."] = "{npc:6497} (13-й уровень) ходит по дороге между поселением {area:228} и городом {zone:1458}. Ищите его к северу от поселения {area:228}. Он выглядит как дружелюбный путник без значка задания, но при любом из двух ответов становится враждебным. Письмо падает всегда, но если его убьют ближайшие стражники, добыча вам не достанется. За одно убийство письмо получает только один разбойник. После смерти путник появляется через 5 минут.",

	-- Step 10: Back to Mennet Carkad
	-- {npc:6467} Mennet Carkad
	["Back to {npc:6467}"] = "Назад: {npc:6467}",

	-- Step 11: Andron Gant
	-- {npc:6522} Andron Gant
	["{npc:6522} is in the Apothecarium, in its biggest room, where two huge guards watch a small bridge. His ledger is on the bookshelf in the back room behind him, not the shelf on the wall next to him."] = "{npc:6522} находится в самом большом зале Фармацевтического квартала, где два огромных стража охраняют небольшой мост. Его гроссбух лежит на книжной полке в комнате за его спиной, а не на полке на стене рядом с ним.",

	-- Step 12: Mennet Carkad and Varimathras
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras
	["{npc:6467} and {npc:2425}"] = "{npc:6467} и {npc:2425}",
	-- {npc:6467} Mennet Carkad · {npc:2425} Varimathras · {object:36126} Royal Quarter · {npc:6522} Andron Gant
	["{npc:6467} sends the ledger on to {npc:2425}, the big demon in the middle of the Hall of the Dark Lady in the {object:36126}, past its elite guards; the way in is the passage off the Apothecarium. If you lose the ledger, take another from {npc:6522}'s bookshelf."] = "{npc:6467} поручает вам передать гроссбух. Получатель — {npc:2425}, большой демон в центре зала Темной Госпожи. Из Фармацевтического квартала идите по проходу в район {object:36126}, затем пройдите мимо элитных стражников. Если потеряете гроссбух, возьмите другой с книжной полки в комнате за спиной у {npc:6522}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 10 {npc:3170}, the rogue trainer in {area:362}, sends you to {quest:1859} in {zone:1454}."] = "На 10-м уровне {npc:3170}, учитель разбойников ({area:362}), отправит вас сюда: {quest:1859} ({zone:1454}).",
	-- ["Tazan"] = "Тазан",
	-- ["{item:7208}: Gamon"] = "{item:7208}: Гамон",
	-- ["{item:7209}: Tazan"] = "{item:7209}: Тазан",
	-- ["{npc:6466} drinks in the inn in the {object:172982}. Pick his pocket for {item:7208}, then open {item:7209}."] = "{npc:6466} пьет в таверне ({object:172982}). Обчистите его карманы и добудьте {item:7208}, затем откройте {item:7209}.",
	-- ["{npc:6467} sends the ledger on to {npc:2425} in the Hall of the Dark Lady, the {object:36126}."] = "{npc:6467} передаст гроссбух дальше. Цель: {npc:2425}, Чертог Темной госпожи ({object:36126}).",
	-- ["{npc:6494} stands on the {zone:1413} coast south of {area:392}. Kill him for his satchel."] = "{npc:6494} стоит на побережье зоны {zone:1413} к югу от места {area:392}. Убейте его и заберите сумку.",
	-- ["{npc:6497} stands north-east of the {area:228}. Take his Letter of Introduction from him."] = "{npc:6497} стоит к северо-востоку (ориентир: {area:228}). Возьмите у него рекомендательное письмо.",
	-- ["{npc:6522}'s ledger sits on the bookshelf beside him."] = "Гроссбух (владелец: {npc:6522}) лежит на книжной полке рядом с ним.",
}
