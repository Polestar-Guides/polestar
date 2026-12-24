-- Russian (ruRU): the guide forever/class/shaman/call-of-earth-alliance (forever/class/shaman/call-of-earth-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94373} Call of Earth
	["{quest:94373} (Alliance)"] = "{quest:94373} (Альянс)",
	-- {item:5175} Earth Totem · {spell:8071} Stoneskin Totem
	["Your {item:5175}: without it no earth totem can be cast. {spell:8071} comes with it at level 4."] = "Ваш {item:5175}: без него нельзя призвать ни одного тотема земли. {spell:8071} изучается вместе с ним на 4-м уровне.",

	-- Step 1: Archaic Rune
	-- {quest:94373} Call of Earth · {quest:98581} Archaic Rune · {npc:658} Sten Stoutarm · {area:132} Coldridge Valley · {quest:179} Dwarven Outfitters · {npc:257446} Teo Hammerstorm · {area:77} Anvilmar
	["Teo's {quest:94373} needs the {quest:98581} handed in first: {npc:658}, where you entered {area:132}, gives it to Dwarf shamans after his {quest:179}. Bring it up the road to {npc:257446} inside {area:77}."] = "Чтобы взять у Тео задание {quest:94373}, сначала сдайте {quest:98581}. У входа в {area:132} вас ждёт {npc:658}: дворфам-шаманам он даёт это задание после {quest:179}. Отнесите руну вверх по дороге в {area:77}, где вас ждёт {npc:257446}.",

	-- Step 2: Teo Hammerstorm
	-- {npc:257446} Teo Hammerstorm · {area:77} Anvilmar · {area:132} Coldridge Valley · {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:258113} Ingrid Dunwald · {area:131} Kharanos · {quest:94373} Call of Earth
	["{npc:257446} trains shamans inside {area:77}, the hall at the south end of {area:132}. The quest opens at level 4. Never took it and now 10 or more? {npc:258098} in {zone:1455} or {npc:258113} in {area:131} gives you {quest:94373}, a pointer back to Teo: take it for the experience on the way."] = "{npc:257446} обучает шаманов в зале {area:77} на южном краю долины {area:132}. Задание доступно с 4-го уровня. Ещё не брали его, а у вас уже 10-й уровень или выше? {npc:258098} (город {zone:1455}) или {npc:258113} (посёлок {area:131}) даст вам задание {quest:94373} и направит обратно к Тео. Возьмите его, чтобы по пути получить опыт.",

	-- Step 3: Iceclaw Bear Pendants
	-- plural, as words: Iceclaw Bear Pendants = {item:264356} Iceclaw Bear Pendant
	["Iceclaw Bear Pendants"] = "Подвески медведя-ледолапа",
	-- {area:77} Anvilmar
	-- plural, as words: Frostmane Troll Whelps = {npc:706} Frostmane Troll Whelp · Frostmane Novices = {npc:946} Frostmane Novice · Frostbolts = {spell:116} Frostbolt
	["The Frostmane Troll Whelps (level 3-4) hold the snowy slopes west and south-west of {area:77}, and the Frostmane Novices (level 3-4, they throw Frostbolts from range) camp south of it. Both carry the pendants; they respawn in about three minutes."] = "Юные тролли из племени Мерзлогривов (3–4-й уровень) обитают на снежных склонах к западу и юго-западу от зала {area:77}. К югу от него разбили лагерь новобранцы из племени Мерзлогривов (3–4-й уровень). Они издалека бьют ледяными стрелами. Подвески есть у тех и у других. Тролли появляются вновь примерно через три минуты.",

	-- Step 4: Teo Hammerstorm
	-- {area:77} Anvilmar · {item:6635} Earth Sapta
	["Back to Teo inside {area:77}. He hands you the {item:6635}: do not drink it yet."] = "Вернитесь к Тео в зал {area:77}. Он даст вам напиток {item:6635}. Пока не пейте его.",

	-- Step 5: Lost the Earth Sapta?
	-- {quest:94472} Earth Sapta
	["Lost the {quest:94472}?"] = "Пропала {quest:94472}?",
	-- {quest:94472} Earth Sapta
	["Only if the {quest:94472} is gone from your bags (drunk away from the stone, or sold): Teo gives you another."] = "Только если из сумок пропала {quest:94472} (вы выпили её не у камня или продали), Тео даст вам ещё одну.",
	-- {npc:257446} Teo Hammerstorm · {quest:94472} Earth Sapta
	["{npc:257446}: a new {quest:94472}"] = "{npc:257446}: ещё одна {quest:94472}",

	-- Step 6: The Spirit Stone
	["The Spirit Stone"] = "Камень духов",
	-- {area:77} Anvilmar · {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["The Spirit Stone stands on a snowy ridge north-west of {area:77}. The trail is easy to miss: it climbs the hill from the valley floor; at the small camp near the top turn left and the stone comes into view. Stand beside it, drink the {item:6635} and speak to the {npc:5891} before it fades."] = "Камень духов стоит на снежном гребне к северо-западу от зала {area:77}. Тропу легко пропустить: она поднимается из долины на холм. У небольшого лагеря близ вершины поверните налево и увидите камень. Встаньте рядом и выпейте напиток {item:6635}. Появится {npc:5891}: поговорите с ним, пока оно не исчезло.",
	-- {item:6635} Earth Sapta
	["{item:6635}, beside the Spirit Stone"] = "{item:6635}, рядом с камнем духов",
	-- {item:6656} Rough Quartz
	["it hands you the {item:6656}: keep it"] = "Вам достанется {item:6656}. Сохраните его.",

	-- Step 7: Teo Hammerstorm
	-- {item:6656} Rough Quartz · {area:77} Anvilmar · {item:5175} Earth Totem
	["Bring the {item:6656} back to Teo inside {area:77}. Keep the {item:5175} in your bags for good: every earth totem needs it."] = "Вернитесь к Тео в зал {area:77} и передайте ему {item:6656}. Всегда носите в сумках {item:5175}: без него не поставить ни одного тотема земли.",
	-- {npc:257446} Teo Hammerstorm · {spell:8071} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:257446}: {spell:8071} and your {item:5175}"] = "{npc:257446}: {spell:8071} и ваш {item:5175}",
	["the level 4 shaman spells"] = "Заклинания шамана 4-го уровня",
}
