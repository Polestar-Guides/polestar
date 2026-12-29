-- Russian (ruRU): the guide forever/class/shaman/call-of-fire-alliance (forever/class/shaman/call-of-fire-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94449} Call of Fire
	["{quest:94449} (Alliance)"] = "{quest:94449} (Альянс)",
	-- {item:5176} Fire Totem · {spell:3599} Searing Totem · {item:263412} Totem of Charged Flames
	["Your {item:5176} for every fire totem, {spell:3599} with it, and Forever's {item:263412}."] = "{item:5176} для всех тотемов огня, {spell:3599} с его помощью и {item:263412} от Forever.",

	-- Step 1: Call of Fire
	-- {npc:258113} Ingrid Dunwald · {area:131} Kharanos · {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:257597} Bruegs Kindleborn
	["At 10 {npc:258113}, the shaman trainer in {area:131}, or {npc:258098}, the shaman trainer in {zone:1455}, sends you to {npc:257597}."] = "На 10-м уровне обратитесь к одному из учителей шаманов: {npc:258113} (посёлок {area:131}) или {npc:258098} (город {zone:1455}). Учитель скажет, к кому идти дальше: вас ждёт {npc:257597}.",
	-- {npc:258113} Ingrid Dunwald · {area:131} Kharanos · {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge
	["{npc:258113}, {area:131}; or {npc:258098}, {zone:1455}"] = "{npc:258113} ({area:131}) или {npc:258098} ({zone:1455})",

	-- Step 2: Bruegs Kindleborn
	-- {area:806} South Gate Outpost · {npc:1959} Mountaineer Barleybrew · {npc:257597} Bruegs Kindleborn · {item:6653} Torch of the Dormant Flame
	["Follow the road east to the tunnel towards {area:806}. Out of the first tunnel, keep left past {npc:1959} and the tower: a slim trail, hard to see but shown on the minimap, winds up the mountain to {npc:257597}' cave above the farm. He hands you the {item:6653}: keep it until the end of the chain."] = "Идите по дороге на восток к тоннелю в сторону {area:806}. Выйдя из первого тоннеля, держитесь левее. Когда {npc:1959} и башня останутся позади, ищите узкую тропу: на земле её трудно разглядеть, но на мини-карте она видна. Тропа вьётся вверх по горе к пещере над фермой. Там вас ждёт {npc:257597}. Он даст вам {item:6653}: сохраните факел до конца цепочки заданий.",

	-- Step 3: Braldir Ashmantle
	-- {npc:257597} Bruegs Kindleborn · {zone:1432} Loch Modan · {npc:257808} Braldir Ashmantle · {area:144} Thelsamar
	["From {npc:257597}' ledge you can drop carefully down the mountain into {zone:1432}, or walk back through the tunnel. {npc:257808} keeps the shrine on the peak just south of {area:144}: a hidden trail along a cliff ledge, marked by stone totems, climbs to it from the road north of the peak."] = "С уступа, где стоит {npc:257597}, можно осторожно спрыгнуть по склону в зону {zone:1432} или вернуться пешком через тоннель. {npc:257808} охраняет святилище на вершине чуть южнее поселения {area:144}. С дороги к северу от вершины к святилищу поднимается потайная тропа. Она идёт по скальному уступу и отмечена каменными тотемами.",

	-- Step 4: Reagent Pouch
	-- {area:923} Stonesplinter Valley · {area:144} Thelsamar · {spell:1245113} Lightning Bolts
	-- plural, as words: Stonesplinter Seers = {npc:1166} Stonesplinter Seer
	["The Stonesplinter Seers (level 13-14) stand among the troggs of {area:923} in the south of the loch, and in the trogg camps north-east of {area:144}. They throw {spell:1245113} from 40 yards and run for help when hurt: pull one at a time. Respawn about five minutes."] = "Провидцы из племени Камнедробов (13–14-й уровень) встречаются среди троггов в местности {area:923} на юге озера и в лагерях троггов к северо-востоку от поселения {area:144}. Они применяют {spell:1245113} с 40 метров и, получив урон, бегут за подмогой. Выманивайте их по одному. Время возрождения — около пяти минут.",

	-- Step 5: Fire Tar
	-- {area:149} Silver Stream Mine · {area:144} Thelsamar · {spell:2136} Fire Blast · {spell:134} Fire Shield
	-- plural, as words: Tunnel Rat Geomancers = {npc:1174} Tunnel Rat Geomancer
	["The Tunnel Rat Geomancers (level 12-13) work only inside the {area:149} at the north end of the loch, past {area:144}. They cast {spell:2136} behind a {spell:134} and run for help at low health."] = "Геоманты-туннельщики (12–13-й уровень) встречаются только под землёй: нужный рудник — {area:149} на северной оконечности озера, за поселением {area:144}. Они применяют {spell:2136} под защитой заклинания {spell:134} и бегут за подмогой, когда у них остаётся мало здоровья.",

	-- Step 6: Braldir Ashmantle
	-- {npc:257808} Braldir Ashmantle · {item:6636} Fire Sapta
	["Back up the trail to {npc:257808}. He makes the {item:6636} from the tar and the pouch: keep it with the torch."] = "Вернитесь вверх по тропе туда, где стоит {npc:257808}. Из смолы и мешочка он приготовит для вас зелье {item:6636}. Сохраните его вместе с факелом.",

	-- Step 7: Lost the Fire Sapta?
	-- {quest:94473} Fire Sapta
	["Lost the {quest:94473}?"] = "Пропала {quest:94473}?",
	-- {quest:94473} Fire Sapta · {npc:257808} Braldir Ashmantle
	["Only if the {quest:94473} is gone from your bags: {npc:257808} gives you another."] = "Только если из сумок пропала {quest:94473}: {npc:257808} даст вам новую.",
	-- {npc:257808} Braldir Ashmantle · {quest:94473} Fire Sapta
	["{npc:257808}: a new {quest:94473}"] = "{npc:257808}: новая {quest:94473}",

	-- Step 8: The Shrine of Eternal Flame
	["The Shrine of Eternal Flame"] = "Святилище Вечного Пламени",
	-- {npc:257808} Braldir Ashmantle · {item:6636} Fire Sapta · {npc:5893} Minor Manifestation of Fire · {spell:8017} Rockbiter Weapon · {spell:8042} Earth Shock · {item:6655} Glowing Ember
	["Climb on past {npc:257808} to the peak. Drink the {item:6636} beside the rock statue there to see the {npc:5893} (level 12): it waits until you strike, but grows stronger the longer it is left, and it is immune to fire. Open at once with {spell:8017} and {spell:8042}. Its {item:6655} drops every time."] = "Поднимайтесь дальше, оставив позади уступ, где стоит {npc:257808}. У каменной статуи на вершине выпейте зелье {item:6636}. Вы увидите {npc:5893} (12-й уровень). Оно не нападает первым, но чем дольше вы медлите, тем сильнее становится. К огню оно невосприимчиво. Сразу используйте {spell:8017} и {spell:8042}. С него всегда выпадает {item:6655}.",
	-- {item:6636} Fire Sapta
	["{item:6636}, beside the statue"] = "{item:6636} — у статуи",

	-- Step 9: The Brazier of the Dormant Flame
	-- {object:61934} Brazier of the Dormant Flame
	["The {object:61934}"] = "{object:61934}",
	-- {object:61934} Brazier of the Dormant Flame · {item:277329} Torch of Eternal Flame
	["The {object:61934} is atop the shrine and takes the ember with the torch in the bags, and a second click gives the next quest: the lit {item:277329}."] = "Наверху святилища стоит {object:61934}. Нажмите на жаровню, чтобы отдать уголь: факел должен быть в сумках. Нажмите ещё раз, чтобы получить следующее задание и зажжённый {item:277329}.",

	-- Step 10: Bruegs Kindleborn
	-- {npc:257597} Bruegs Kindleborn · {item:5176} Fire Totem
	["Back through the South Gate tunnel and up the trail to {npc:257597}' cave. Keep the {item:5176} in your bags for good: every fire totem needs it."] = "Вернитесь через тоннель Южных врат и поднимитесь по тропе к пещере, где вас ждёт {npc:257597}. Всегда носите с собой {item:5176}: без него не поставить ни одного тотема огня.",
	-- {npc:257597} Bruegs Kindleborn · {spell:3599} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:257597}: {spell:3599}, your {item:5176} and the {item:263412}"] = "{npc:257597}: {spell:3599}, ваш {item:5176} и {item:263412}",
}
