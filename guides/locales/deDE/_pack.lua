-- German (deDE): the pack's own texts (its title and notes, its guides' folders).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Pack
	["Polestar Guides"] = "Polestar-Guides",
	["Leveling, profession, reputation and collectible guides for Polestar."] = "Guides für Stufenaufstieg, Berufe, Ruf und Sammelobjekte für Polestar.",

	-- Folders
	["Children's Week"] = "Kinderwoche",
	["Companion pets · Drops"] = "Haustiere · Beute",
	["Companion pets · Legacy"] = "Haustiere · Vermächtnis",
	["Companion pets · Quests"] = "Haustiere · Quests",
	["Companion pets · Vendors"] = "Haustiere · Händler",
	["Darkmoon Faire"] = "Dunkelmond-Jahrmarkt",
	["Feast of Winter Veil"] = "Winterhauchfest",
	["Fireworks Spectacular"] = "Feuerwerksspektakel",
	["Hallow's End"] = "Schlotternächte",
	["Harvest Festival"] = "Erntedankfest",
	["Love is in the Air"] = "Liebe liegt in der Luft",
	["Lunar Festival"] = "Mondfest",
	["Midsummer Fire Festival"] = "Sonnenwendfest",
	["Mounts · Drops"] = "Reittiere · Beute",
	["Mounts · Legacy"] = "Reittiere · Vermächtnis",
	["Mounts · Level 40"] = "Reittiere · Stufe 40",
	["Mounts · Level 60"] = "Reittiere · Stufe 60",
	["Mounts · PvP"] = "Reittiere · PvP",
	["Mounts · Reputation"] = "Reittiere · Ruf",
	["New Year Celebrations"] = "Neujahrsfeier",
	["Noblegarden"] = "Nobelgartenfest",
	["Raid"] = "Schlachtzug",
	["Reputation · Battlegrounds"] = "Ruf · Schlachtfelder",
	["Reputation · Cities"] = "Ruf · Städte",
	["Reputation · Raids and dungeons"] = "Ruf · Schlachtzüge und Dungeons",
	["Reputation · World"] = "Ruf · Welt",
	["Stranglethorn Fishing Extravaganza"] = "Anglerwettbewerb im Schlingendorntal",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Drowned City"] = "Die Versunkene Stadt",
}
