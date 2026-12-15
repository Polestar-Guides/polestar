-- Spanish (Latin America) (esMX): the pack's own texts (its title and notes, its guides' folders).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Pack
	["Polestar Guides"] = "Guías de Polestar",
	["Leveling, profession, reputation and collectible guides for Polestar."] = "Guías de subida de nivel, profesiones, reputación y coleccionables para Polestar.",

	-- Folders
	["Children's Week"] = "Semana de los Niños",
	["Companion pets · Drops"] = "Mascotas de compañía · Botín",
	["Companion pets · Legacy"] = "Mascotas de compañía · Legado",
	["Companion pets · Quests"] = "Mascotas de compañía · Misiones",
	["Companion pets · Vendors"] = "Mascotas de compañía · Mercaderes",
	["Darkmoon Faire"] = "Feria de la Luna Negra",
	["Feast of Winter Veil"] = "Festín del Festival de Invierno",
	["Fireworks Spectacular"] = "Espectáculo de fuegos artificiales",
	["Hallow's End"] = "Halloween",
	["Harvest Festival"] = "Festival de la Cosecha",
	["Love is in the Air"] = "Amor en el aire",
	["Lunar Festival"] = "Festival Lunar",
	["Midsummer Fire Festival"] = "Festival del Fuego del Solsticio de Verano",
	["Mounts · Drops"] = "Monturas · Botín",
	["Mounts · Legacy"] = "Monturas · Legado",
	["Mounts · Level 40"] = "Monturas · Nivel 40",
	["Mounts · Level 60"] = "Monturas · Nivel 60",
	["Mounts · PvP"] = "Monturas · JcJ",
	["Mounts · Reputation"] = "Monturas · Reputación",
	["New Year Celebrations"] = "Celebración de Año Nuevo",
	["Noblegarden"] = "Jardín Noble",
	["Raid"] = "Banda",
	["Reputation · Battlegrounds"] = "Reputación · Campos de batalla",
	["Reputation · Cities"] = "Reputación · Ciudades",
	["Reputation · Raids and dungeons"] = "Reputación · Bandas y mazmorras",
	["Reputation · World"] = "Reputación · Mundo",
	["Stranglethorn Fishing Extravaganza"] = "Concurso de pesca de Tuercespina",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Drowned City"] = "La Ciudad Sumergida",
}
