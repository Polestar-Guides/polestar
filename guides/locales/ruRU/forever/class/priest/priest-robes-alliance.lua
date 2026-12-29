-- Russian (ruRU): the guide forever/class/priest/priest-robes-alliance (forever/class/priest/priest-robes-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Priest Robes at 5 (Alliance)"] = "Одеяния жреца на 5-м уровне (Альянс)",
	["A free uncommon robe at 5: heal and fortify a wounded guard near your first town."] = "Бесплатное необычное одеяние на 5-м уровне: исцелите раненого стражника у вашего первого города и наложите на него защиту.",

	-- Step 1: In Favor of the Light
	-- {npc:375} Priestess Anetta · {area:24} Northshire Abbey · {npc:377} Priestess Josetta · {area:87} Goldshire · {spell:613} Lesser Heal
	["At 5, {npc:375}, the priest trainer inside {area:24}, sends you to {npc:377} in {area:87}. Train {spell:613} (Rank 2) from Anetta while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "На 5-м уровне зайдите в здание «{area:24}». Там учитель жрецов {npc:375} направит вас к другому учителю: {npc:377} ({area:87}). Перед уходом выучите у Анетты заклинание «{spell:613}» (уровень 2). Оно доступно с 4-го уровня за 1 серебряную монету, а для следующего задания нужен именно 2-й уровень заклинания.",

	-- Step 2: Priestess Josetta
	-- {area:9} Northshire Valley · {area:87} Goldshire · {npc:377} Priestess Josetta
	["Follow the road south out of {area:9} to {area:87}. {npc:377} is upstairs in the Lion's Pride Inn."] = "Из локации «{area:9}» идите по дороге на юг в {area:87}. Вас ждет {npc:377} на втором этаже таверны «Гордость льва».",
	-- {spell:613} Lesser Heal
	["{spell:613} (Rank 2), if Anetta did not teach it yet"] = "{spell:613} (уровень 2), если Анетта еще не научила вас этому заклинанию.",

	-- Step 3: Guard Roberts
	-- {npc:12423} Guard Roberts · {area:87} Goldshire · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12423} kneels by a tree on the lake shore east of {area:87}, off the road: walk along the shore, the minimap misses him from the road. Cast {spell:613} (Rank 2) on him first, then {spell:1243}. Rank 1 of {spell:613} does not count; drag Rank 2 onto your bar from the spellbook (or cast both from the spellbook if an action bar addon gets in the way). He walks off once both land and is back in about 3 minutes."] = "Отправная точка — {area:87}. К востоку от поселка, в стороне от дороги, у дерева на берегу озера стоит на коленях {npc:12423}. Идите вдоль берега: с дороги его не видно на мини-карте. Сначала наложите на него «{spell:613}» (уровень 2), затем «{spell:1243}». Первый уровень заклинания «{spell:613}» не засчитывается. Перетащите 2-й уровень из книги заклинаний на панель или примените оба заклинания прямо из книги, если мешает аддон для панелей. Когда оба заклинания сработают, стражник уйдет и вернется примерно через 3 минуты.",
	-- {npc:12423} Guard Roberts
	["Heal and fortify {npc:12423}"] = "Исцелите и укрепите: {npc:12423}",

	-- Step 4: Priestess Josetta
	-- {item:16605} Friar's Robes of the Light
	["Back upstairs in the Lion's Pride Inn: Josetta gives you {item:16605}."] = "Вернитесь на второй этаж таверны «Гордость льва». Жозетта выдаст вам награду: {item:16605}.",

	-- Step 5: In Favor of the Light
	-- {npc:837} Branstock Khalder · {area:77} Anvilmar · {area:132} Coldridge Valley · {npc:1226} Maxan Anvol · {area:131} Kharanos · {spell:613} Lesser Heal
	["At 5, {npc:837}, the priest trainer inside {area:77} in {area:132}, sends you to {npc:1226} in {area:131}. Train {spell:613} (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "На 5-м уровне зайдите в здание «{area:77}» ({area:132}). Там учитель жрецов {npc:837} скажет, кто вас ждет дальше: {npc:1226} ({area:131}). Перед уходом выучите у него заклинание «{spell:613}» (уровень 2). Оно доступно с 4-го уровня за 1 серебряную монету, а для следующего задания нужен именно 2-й уровень заклинания.",

	-- Step 6: Maxan Anvol
	-- {area:132} Coldridge Valley · {area:131} Kharanos · {npc:1226} Maxan Anvol · {area:2102} Thunderbrew Distillery
	["Take the tunnel north-east out of {area:132} and follow the road east to {area:131}. {npc:1226} is inside the {area:2102}."] = "Из локации «{area:132}» пройдите через туннель на северо-восток, затем идите по дороге на восток в поселок {area:131}. Вас ждет {npc:1226} внутри здания «{area:2102}».",
	-- {spell:613} Lesser Heal · {npc:837} Branstock Khalder
	["{spell:613} (Rank 2), if {npc:837} did not teach it yet"] = "{spell:613} (уровень 2), если {npc:837} еще не научил вас этому заклинанию.",

	-- Step 7: Mountaineer Dolf
	-- {npc:12427} Mountaineer Dolf · {area:131} Kharanos · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12427} kneels on a ridge between two low walls just south of {area:131}, across the road from the hunter pet trainer: if the road starts going downhill, you have passed him. Cast {spell:613} (Rank 2) on him first, then {spell:1243}; he speaks after each spell. Rank 1 of {spell:613} does not count."] = "Отправная точка — {area:131}. Чуть южнее поселка, через дорогу от учителя питомцев охотника, на возвышенности между двумя низкими стенами стоит на коленях {npc:12427}. Если дорога пошла под уклон, вы прошли мимо. Сначала наложите на него «{spell:613}» (уровень 2), затем «{spell:1243}». После каждого заклинания он что-то скажет. Первый уровень заклинания «{spell:613}» не засчитывается.",
	-- {npc:12427} Mountaineer Dolf
	["Heal and fortify {npc:12427}"] = "Исцелите и укрепите: {npc:12427}",

	-- Step 8: Maxan Anvol
	-- {area:2102} Thunderbrew Distillery · {npc:1226} Maxan Anvol · {item:16605} Friar's Robes of the Light
	["Back inside the {area:2102}: {npc:1226} gives you {item:16605}."] = "Вернитесь в здание «{area:2102}». Там {npc:1226} выдаст вам награду: {item:16605}.",

	-- Step 9: In Favor of Elune
	-- {npc:3595} Shanda · {area:256} Aldrassil · {area:188} Shadowglen · {npc:3600} Laurna Morninglight · {area:186} Dolanaar · {spell:613} Lesser Heal
	["At 5, {npc:3595}, the priest trainer on the second level of {area:256}, the great tree in {area:188}, sends you to {npc:3600} in {area:186}. Train {spell:613} (Rank 2) from her while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank."] = "На 5-м уровне поднимитесь на второй ярус великого древа «{area:256}» ({area:188}). Там учитель жрецов {npc:3595} направит вас к другому учителю: {npc:3600} ({area:186}). Перед уходом выучите у нее заклинание «{spell:613}» (уровень 2). Оно доступно с 4-го уровня за 1 серебряную монету, а для следующего задания нужен именно 2-й уровень заклинания.",

	-- Step 10: Laurna Morninglight
	-- {area:188} Shadowglen · {area:186} Dolanaar · {npc:3600} Laurna Morninglight
	["Leave {area:188} by the ramp and follow the road south-west to {area:186}. {npc:3600} is in the building at the north edge of the village."] = "Выйдите из локации «{area:188}» по пандусу и идите по дороге на юго-запад в поселок {area:186}. Вас ждет {npc:3600} в здании на северной окраине поселка.",
	-- {spell:613} Lesser Heal · {npc:3595} Shanda
	["{spell:613} (Rank 2), if {npc:3595} did not teach it yet"] = "{spell:613} (уровень 2), если {npc:3595} еще не научила вас этому заклинанию.",

	-- Step 11: Sentinel Shaya
	-- {npc:12429} Sentinel Shaya · {area:259} Lake Al'Ameth · {area:186} Dolanaar · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12429} kneels on the rocks at the edge of {area:259}, about 100 yards south of {area:186}, with no quest mark over her. Cast {spell:613} (Rank 2) on her first, then {spell:1243}; she runs off toward the lake once both land and is back in about 5 minutes. Rank 1 of {spell:613} does not count."] = "На камнях у берега ({area:259}), примерно в 100 ярдах к югу от поселения {area:186}, стоит на коленях {npc:12429}. Над ней нет значка задания. Сначала примените к ней {spell:613} (уровень 2), затем {spell:1243}. Когда сработают оба заклинания, она побежит к озеру и вернётся примерно через 5 минут. Заклинание {spell:613} 1-го уровня не засчитывается.",
	-- {npc:12429} Sentinel Shaya
	["Heal and fortify {npc:12429}"] = "Исцелите и укрепите: {npc:12429}",

	-- Step 12: Laurna Morninglight
	-- {area:186} Dolanaar · {npc:3600} Laurna Morninglight · {item:16604} Moon Robes of Elune
	["Back at the north edge of {area:186}: {npc:3600} gives you the {item:16604}."] = "Вернитесь на северную окраину поселения {area:186}. Там {npc:3600} выдаст вам награду: {item:16604}.",
}
