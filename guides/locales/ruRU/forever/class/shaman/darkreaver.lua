-- Russian (ruRU): the guide forever/class/shaman/darkreaver (forever/class/shaman/darkreaver.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2057} Scholomance · {item:20134} Skyfury Helm
	["A {area:2057} fight at 60 for faction reputation and experience; the {item:20134} may be gone in Forever."] = "Бой в {area:2057} на 60-м уровне ради репутации с фракцией и опыта; предмет {item:20134} может отсутствовать в Forever.",
	["200 faction reputation"] = "200 репутации с фракцией",

	-- Step 1: Sagorne Creststrider
	-- {npc:13417} Sagorne Creststrider · {object:172957} Valley of Wisdom
	["At 58 {npc:13417}, the shaman trainer in the {object:172957}, asks for two rare diamonds; every Horde shaman goes to him. Skyborne: Forever's quest page lists this quest for Orcs, Tauren and Trolls only: ask before you buy the diamonds."] = "На 58-м уровне {npc:13417}, учитель шаманов в районе {object:172957}, попросит два редких алмаза. К нему идут все шаманы Орды. Для Skyborne: на странице задания Forever указаны только орки, таурены и тролли. Уточните, доступно ли вам задание, прежде чем покупать алмазы.",

	-- Step 2: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {item:12800} Azerothian Diamond · {item:18335} Pristine Black Diamond
	-- plural, as words: Forlorn Caverns = {object:32383} Forlorn Cavern
	["At 58 {npc:258098}, the shaman trainer in the Forlorn Caverns of Ironforge, asks for two rare diamonds: an {item:12800} and a {item:18335}."] = "На 58-м уровне {npc:258098}, учитель шаманов в Заброшенных гротах Стальгорна, попросит два редких алмаза: {item:12800} и {item:18335}.",

	-- Step 3: Two diamonds
	["Two diamonds"] = "Два алмаза",
	-- {item:12800} Azerothian Diamond · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {item:18335} Pristine Black Diamond
	-- plural, as words: Small Thorium Veins = {object:324} Small Thorium Vein
	["Both diamonds are rare: the auction house is the quick way. Miners find the {item:12800} in about one Thorium vein in a hundred (the Small Thorium Veins north of {area:2418} in the {zone:1428} respawn every five minutes). The {item:18335} drops from high-level elites at about one in a hundred, best from the rare elite Revanchion (about one in nine)."] = "Оба алмаза редкие, так что быстрее всего купить их на аукционе. Горнякам {item:12800} попадается примерно в одной ториевой жиле из ста (в зоне {zone:1428}, к северу от поста {area:2418}, малые ториевые жилы появляются каждые пять минут). {item:18335} выпадает из высокоуровневых элитных противников примерно в одном случае из ста. Лучший шанс — у редкого элитного Реваншиона: примерно один к девяти.",

	-- Step 4: Sagorne Creststrider
	-- {quest:8258} The Darkreaver Menace
	["{quest:8258} needs level 60."] = "Для задания {quest:8258} нужен 60-й уровень.",
	-- {item:18746} Divination Scryer
	["he hands you the {item:18746}"] = "он вручает вам {item:18746}",

	-- Step 5: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {object:32381} Forlorn Caverns · {item:18746} Divination Scryer · {area:2057} Scholomance
	["Hand in the diamonds to {npc:258098} in the {object:32381}; he hands you the {item:18746} for {area:2057}."] = "Вас ждет {npc:258098} в районе {object:32381}. Сдайте ему алмазы и получите {item:18746} для подземелья {area:2057}.",

	-- Step 6: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:18746} Divination Scryer · {object:179746} The Great Ossuary (no name in this language: may be words) · {npc:14516} Death Knight Darkreaver · {spell:686} Shadow Bolt · {spell:6958} Blood Leech
	-- plural, as words: Cleaves = {spell:845} Cleave
	["A five-player dungeon event: {area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}. The {item:18746} goes in the centre of the {object:179746}'s basement once every mob in the room is dead, and four waves of spirits follow, each closing with an Aspect mini-boss (the first wave weak and slow, the rest elite). A corner keeps other mobs out, and it is long. Then {npc:14516} (level 62 elite) appears: he Cleaves, casts {spell:686} and {spell:6958}, and Dominates a player's mind against the group. His head always drops."] = "Событие в подземелье на пять игроков. {area:2057} находится под островным городом {area:2298} на юго-востоке зоны {zone:1422}. Спуститесь в подвал зала {object:179746}, убейте всех противников в комнате и поставьте {item:18746} в центре. Начнутся четыре волны духов, в конце каждой появится мини-босс — аспект. Духи первой волны слабые и медленные, остальные — элитные. Бой долгий; держитесь в углу, чтобы не привлечь других противников. Затем появится {npc:14516} (элита, 62-й уровень). Он использует «Рассекающий удар», {spell:686} и {spell:6958}, а также подчиняет разум игрока и обращает его против группы. Голова выпадает всегда.",

	-- Step 7: Sagorne Creststrider
	-- {npc:13417} Sagorne Creststrider · {item:20134} Skyfury Helm
	["{npc:13417}: 200 Horde reputation; the {item:20134} may be gone"] = "{npc:13417}: 200 очков репутации с Ордой; возможно, {item:20134} больше не дают",

	-- Step 8: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {item:20134} Skyfury Helm
	["{npc:258098}: experience and reputation; the {item:20134} may be gone"] = "{npc:258098}: опыт и репутация; возможно, {item:20134} больше не дают",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["200 Horde reputation"] = "200 очков репутации у Орды",
	-- ["A {area:2057} fight at 60 for Horde reputation; Forever removed the {item:20134}."] = "Бой в подземелье {area:2057} на 60-м уровне ради репутации у Орды; в Forever убрали предмет {item:20134}.",
	-- ["A {area:2057} fight at 60 for Horde reputation; the {item:20134} may be gone in Forever."] = "Бой в подземелье {area:2057} на 60-м уровне ради репутации у Орды; в Forever предмета {item:20134} может не быть.",
	-- ["An {item:12800} comes from Thorium veins, a {item:18335} from the elites of the {zone:1422}, both rarely: buy them at the auction house if you can."] = "{item:12800} добывается из ториевых жил, {item:18335} — с элитных противников зоны {zone:1422}, оба редко: по возможности купите их на аукционе.",
	-- ["At 58 {npc:13417}, the shaman trainer in the {object:172957}, asks for two rare diamonds."] = "На 58-м уровне {npc:13417}, учитель шаманов ({object:172957}), просит два редких алмаза.",
	-- ["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}. Use the {item:18746} in the heart of the {object:179746}'s basement, beat the spirits it calls, then {npc:14516}. All are elite: bring a group."] = "{area:2057} находится под местом {area:2298} — городком на острове на юго-востоке зоны {zone:1422}. Используйте {item:18746} в центре подвала Главного склепа, победите призванных духов, а затем: {npc:14516}. Все они элитные: возьмите группу.",
	-- ["{quest:7668} needs level 60."] = "Для задания {quest:7668} нужен 60-й уровень.",
}
