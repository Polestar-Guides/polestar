-- Russian (ruRU): the guide forever/collectibles/pets/green-wing-macaw (forever/collectibles/pets/green-wing-macaw.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: The Deadmines: Defias Pirates
	-- {area:1581} The Deadmines
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["{area:1581}: Defias Pirates"] = "{area:1581}: пираты из Братства Справедливости",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["{area:1581} is a group of five at level 17-26, under {area:20}: go in at the {area:20} mine and follow the tunnel down to the instance portal. The Defias Pirates (elite, level 19-20) on and around the ship at the far end drop the macaw about once in 30 kills, so plan on several runs; a character well past the dungeon's level clears it alone. The cage can be traded: look at the Auction House too."] = "{area:1581} — подземелье для группы из пяти игроков 17–26-го уровня под поселением {area:20}. Войдите в шахту в поселении {area:20} и спускайтесь по туннелю до портала в подземелье. На корабле в самом конце и вокруг него стоят пираты из Братства Справедливости (элита, 19–20-й уровень). Ара выпадает с них примерно раз в 30 убийств, так что рассчитывайте на несколько заходов. Если ваш уровень намного выше уровня подземелья, вы справитесь в одиночку. Клеткой можно торговать: загляните и на аукцион.",
	-- {area:1581} The Deadmines · {area:20} Moonbrook
	["{area:1581}, in the {area:20} mine"] = "{area:1581}, в шахте ({area:20})",
	-- {area:1581} The Deadmines
	["{area:1581} portal, at the bottom of the mine"] = "Портал ({area:1581}), в глубине шахты",
	-- plural, as words: Defias Pirates = {npc:657} Defias Pirate
	["Defias Pirates, on the ship"] = "Пираты из Братства Справедливости на корабле",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Defias Pirates"] = "Пираты из Братства Справедливости",
	-- ["{area:1581} is a group of five under {area:20}; the instance portal is inside the {area:20} mine. The Defias Pirates on and around the ship drop the macaw about 3.5% of the time in our data."] = "{area:1581} — подземелье для группы из пяти игроков под деревней {area:20}; портал подземелья — внутри шахты ({area:20}). Пираты из Братства Справедливости на корабле и вокруг него, по нашим данным, оставляют ару примерно в 3,5% случаев.",
}
