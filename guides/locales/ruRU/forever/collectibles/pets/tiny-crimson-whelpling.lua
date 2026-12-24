-- Russian (ruRU): the guide forever/collectibles/pets/tiny-crimson-whelpling (forever/collectibles/pets/tiny-crimson-whelpling.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Wetlands whelps
	-- {zone:1437} Wetlands
	["{zone:1437} whelps"] = "Дракончики: {zone:1437}",
	-- {zone:1437} Wetlands · {area:1037} Grim Batol · {npc:1069} Crimson Whelp
	-- plural, as words: Red Whelps = {npc:1042} Red Whelp · Crimson Whelps = {npc:1069} Crimson Whelp · Flamesnorting Whelps = {npc:1044} Flamesnorting Whelp
	["The red whelps live in the hills of the eastern {zone:1437}, towards {area:1037}: about 50 of them, back about five minutes after a kill in Classic's data. Watch out for Forever's level 29-30 elite Dragonmaw patrols roaming the southern and eastern hills — the waypoint sits in the northern {npc:1069} pocket, clear of the densest elites. Red Whelps (levels 23-24) and Crimson Whelps (25-26) drop the whelpling about once in 650 kills, the Flamesnorting Whelps (26-27) mixed in with them only once in 1,600, so expect a long farm. It can be traded, so the Auction House may be quicker."] = "На холмах на востоке зоны {zone:1437}, ближе к крепости {area:1037}, обитает около 50 красных дракончиков. По данным Classic, они появляются вновь примерно через пять минут после гибели. Остерегайтесь элитных патрулей клана Драконьей Пасти 29–30-го уровня: в Forever они бродят по южным и восточным холмам. Путевая точка ведёт на север, туда, где встречается {npc:1069}, в стороне от самых больших скоплений элиты. С красных дракончиков (23–24-й уровень) и багровых дракончиков (25–26-й) питомец выпадает примерно раз в 650 убийств, а с огнедышащих дракончиков (26–27-й), которые водятся там же, — лишь раз в 1600. Готовьтесь к долгой охоте. Питомца можно передавать, так что купить его на аукционе может быть быстрее.",
	-- {zone:1437} Wetlands
	["{zone:1437} whelps (northern pocket)"] = "{zone:1437}: дракончики (северное скопление)",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Red, Crimson and Flamesnorting Whelps (levels 23-26) in the eastern {zone:1437} drop it about once in 600-1,600 kills in our data."] = "Красные, багровые и огнедышащие дракончики (уровни 23-26) на востоке зоны {zone:1437} по нашим данным роняют его примерно раз в 600-1 600 убийств.",
}
