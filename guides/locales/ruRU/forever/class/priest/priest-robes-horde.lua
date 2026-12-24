-- Russian (ruRU): the guide forever/class/priest/priest-robes-horde (forever/class/priest/priest-robes-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Priest Robes at 5 (Horde)"] = "Мантия жреца на 5-м уровне (Орда)",
	["A free uncommon robe at 5: heal and fortify a wounded guard near your first town."] = "Бесплатная необычная мантия на 5-м уровне: исцелите раненого стражника у вашего первого города и наложите на него защиту.",

	-- Step 1: In Favor of Spirituality
	-- {npc:3707} Ken'jai · {area:363} Valley of Trials · {npc:3706} Tai'jin · {area:362} Razor Hill · {spell:613} Lesser Heal
	["At 5, {npc:3707}, the priest trainer in the Den in the middle of the {area:363}, sends you to {npc:3706} in {area:362}. Train {spell:613} (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "На 5-м уровне {npc:3707}, учитель жрецов в Логове в центре зоны {area:363}, направит вас дальше: в поселении {area:362} вас ждёт {npc:3706}. Пока вы в Логове, выучите у местного учителя {spell:613} (уровень 2): заклинание доступно с 4-го уровня за 1 серебряную монету, а для следующего задания нужен именно 2-й уровень.",

	-- Step 2: Tai'jin
	-- {area:363} Valley of Trials · {area:362} Razor Hill · {npc:3706} Tai'jin
	["Follow the road out of the {area:363} north-east to {area:362}. {npc:3706} is inside the barracks, the first building on the right as you come into town."] = "Выйдите из зоны {area:363} по дороге на северо-восток. Пункт назначения — {area:362}. При входе в поселение первое здание справа — казармы. Внутри вас ждёт {npc:3706}.",
	-- {spell:613} Lesser Heal · {npc:3707} Ken'jai
	["{spell:613} (Rank 2), if {npc:3707} did not teach it yet"] = "{spell:613} (уровень 2), если {npc:3707} ещё не научил вас этому заклинанию",

	-- Step 3: Grunt Kor'ja
	-- {npc:12430} Grunt Kor'ja · {area:362} Razor Hill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12430} kneels behind a group of rocks just off the road, a short walk south of {area:362}. Cast {spell:613} (Rank 2) on her first, then {spell:1243}. Rank 1 of {spell:613} does not count; drag Rank 2 onto your bar from the spellbook. She leaves once both land and is back in about 5 minutes."] = "Отправляйтесь на юг от поселения {area:362}. Совсем близко, за группой камней у дороги, стоит на коленях {npc:12430}. Сначала примените к ней {spell:613} (уровень 2), затем {spell:1243}. Заклинание {spell:613} 1-го уровня не засчитывается: перетащите на панель заклинание 2-го уровня из книги заклинаний. Когда сработают оба заклинания, она уйдёт и вернётся примерно через 5 минут.",
	-- {npc:12430} Grunt Kor'ja
	["Heal and fortify {npc:12430}"] = "Исцелите персонажа {npc:12430} и наложите на нее стойкость",

	-- Step 4: Tai'jin
	-- {area:362} Razor Hill · {npc:3706} Tai'jin · {item:16606} Juju Hex Robes
	["Back in the {area:362} barracks: {npc:3706} gives you the {item:16606}."] = "Вернитесь в казармы поселения {area:362}. Там {npc:3706} выдаст вам награду: {item:16606}.",

	-- Step 5: In Favor of Darkness
	-- {npc:2123} Dark Cleric Duesten · {area:154} Deathknell · {npc:2129} Dark Cleric Beryl · {area:159} Brill · {spell:613} Lesser Heal
	["At 5, {npc:2123}, the priest trainer in the chapel of {area:154}, sends you to {npc:2129} in {area:159}. Train {spell:613} (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "На 5-м уровне в часовне поселения {area:154} вас ждёт учитель жрецов {npc:2123}. Он направит вас в поселение {area:159}, где вас ждёт {npc:2129}. Перед уходом выучите у учителя {spell:613} (уровень 2): заклинание доступно с 4-го уровня за 1 серебряную монету, а для следующего задания нужен именно 2-й уровень.",

	-- Step 6: Dark Cleric Beryl
	-- {area:154} Deathknell · {area:159} Brill · {npc:2129} Dark Cleric Beryl · {area:2119} Gallows' End Tavern
	["Follow the road east out of {area:154} to {area:159}. {npc:2129} is upstairs in the inn, {area:2119}."] = "Выйдите из поселения {area:154} по дороге на восток. Пункт назначения — {area:159}. Вам нужна {area:2119}: на верхнем этаже вас ждёт {npc:2129}.",
	-- {spell:613} Lesser Heal
	["{spell:613} (Rank 2), if Duesten did not teach it yet"] = "{spell:613} (уровень 2), если Дьюстен ещё не научил вас этому заклинанию",

	-- Step 7: Deathguard Kel
	-- {npc:12428} Deathguard Kel · {area:159} Brill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12428} kneels, half-dead, beside the north gate of {area:159}'s graveyard, a short walk north of the inn. Cast {spell:613} (Rank 2) on him first, then {spell:1243}: Fortitude first does not count, nor does Rank 1 of {spell:613}. If an addon gets in the way, cast both from the spellbook."] = "В поселении {area:159} пройдите немного на север от таверны. У северных ворот кладбища стоит на коленях полуживой {npc:12428}. Сначала примените к нему {spell:613} (уровень 2), затем {spell:1243}. Если начать со «Стойкости» или применить {spell:613} 1-го уровня, задание не засчитается. Если мешает аддон, примените оба заклинания прямо из книги заклинаний.",
	-- {npc:12428} Deathguard Kel
	["Heal and fortify {npc:12428}"] = "Исцелите и укрепите: {npc:12428}",

	-- Step 8: Dark Cleric Beryl
	-- {area:159} Brill · {item:16607} Acolyte's Sacrificial Robes
	["Back upstairs in the {area:159} inn: Beryl gives you the {item:16607}."] = "Вернитесь на верхний этаж таверны в поселении {area:159}. Берил выдаст вам награду: {item:16607}.",
}
