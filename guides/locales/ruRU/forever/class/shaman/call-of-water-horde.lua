-- Russian (ruRU): the guide forever/class/shaman/call-of-water-horde (forever/class/shaman/call-of-water-horde.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:63} Call of Water
	["{quest:63} (Horde)"] = "{quest:63} (Орда)",
	-- {item:5177} Water Totem · {spell:5394} Healing Stream Totem
	["The {item:5177} that lets you place water totems, and {spell:5394} with it."] = "{item:5177}, позволяющий ставить тотемы воды, а вместе с ним – {spell:5394}.",

	-- Step 1: Searn Firewarder
	-- {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom · {npc:5901} Islen Waterseer · {zone:1413} Barrens · {area:362} Razor Hill
	["At 20 {npc:5892} in the {object:172957} sends you to {npc:5901} in the {zone:1413}. (Swart in {area:362} gives the same letter: carry either.)"] = "На 20-м уровне {npc:5892} ({object:172957}) отправит вас сюда: {npc:5901} ({zone:1413}). (Сварт в месте {area:362} дает такое же письмо: подойдет любое.)",

	-- Step 2: Xanis Flameweaver
	-- {npc:5906} Xanis Flameweaver · {area:1640} Spirit Rise · {zone:1456} Thunder Bluff · {npc:5901} Islen Waterseer · {zone:1413} Barrens · {npc:3066} Narm Skychaser · {area:222} Bloodhoof Village
	["At 20 {npc:5906}, a shaman trainer on {area:1640} in {zone:1456}, sends you to {npc:5901} in the {zone:1413}. ({npc:3066} in {area:222} gives the same letter: carry either.)"] = "На 20-м уровне {npc:5906}, учитель шаманов ({area:1640}, {zone:1456}), отправит вас сюда: {npc:5901} ({zone:1413}). ({npc:3066} в месте {area:222} дает такое же письмо: подойдет любое.)",

	-- Step 3: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} is not in {area:392}: take the small coast road south from {area:392} past the pirate camp and over a low hill; her fishing hut, with a shark strung up outside, stands by the water before the pirate ship. If you reach the ship you went too far."] = "{npc:5901} живёт не в городе {area:392}. Отправная точка — {area:392}: идите на юг по узкой прибрежной дороге мимо пиратского лагеря и через невысокий холм. Её рыбацкая хижина стоит у воды, не доходя до пиратского корабля; снаружи подвешена акула. Если дошли до корабля, вы прошли слишком далеко.",

	-- Step 4
	-- {npc:5901} Islen Waterseer · {npc:5892} Searn Firewarder
	["{npc:5901}: {npc:5892}'s letter"] = "{npc:5901}: передайте письмо, отправитель — {npc:5892}",

	-- Step 5
	-- {npc:5901} Islen Waterseer · {npc:5906} Xanis Flameweaver
	["{npc:5901}: {npc:5906}' letter"] = "{npc:5901}: передайте письмо, отправитель — {npc:5906}",

	-- Step 6
	-- {npc:5901} Islen Waterseer
	["{npc:5901}: Swart's letter"] = "{npc:5901}: письмо Сварта",

	-- Step 7
	-- {npc:5901} Islen Waterseer
	["{npc:5901}: Narm's letter"] = "{npc:5901}: письмо Нарма",

	-- Step 9: Brine
	-- {npc:5899} Brine · {zone:1413} Barrens · {area:378} Camp Taurajo · {area:1701} Blackthorn Ridge
	["{npc:5899} lives in the southern {zone:1413}, south of {area:378}: her hut sits on a hilltop of {area:1701} with a spinning windmill beside it, and the way up is the ridge by the lone tree. Quilboar camp all around the hill; Stormhides, thunderhawks and hyenas roam the plains on the way."] = "{npc:5899} живёт на юге зоны {zone:1413}. К северу от её хижины — {area:378}. Ориентир — {area:1701}: хижина на вершине холма, рядом крутится ветряная мельница. Поднимайтесь по гребню у одинокого дерева. Вокруг холма разбили лагеря свинобразы, а на равнинах по пути бродят грозошкуры, грозовые ястребы и гиены.",

	-- Step 10: The Quilboar Watering Hole
	-- {object:107046} Quilboar Watering Hole
	["The {object:107046}"] = "{object:107046}",
	-- {npc:5899} Brine · {item:7766} Empty Brown Waterskin · {npc:3456} Razormane Pathfinder
	["The muddy pond below {npc:5899}'s hut. Step right into the puddle before you use the {item:7766} (too far away and it refuses). Filling it calls a hostile {npc:3456} (level 20): kill it, and watch for the quilboar hunter by the pond, who may start shooting afterwards."] = "Грязный пруд находится ниже хижины, где живёт {npc:5899}. Встаньте прямо в лужу и используйте {item:7766}: издалека наполнить бурдюк не получится. Когда он наполнится, появится враждебный {npc:3456} (20-й уровень). Убейте его и следите за свинобразом-охотником у пруда: после боя он может открыть огонь.",
	-- {item:7766} Empty Brown Waterskin
	["{item:7766}, standing in the puddle"] = "{item:7766}: наполните, стоя в луже",

	-- Step 12: The Spring Well
	-- {object:107045} Spring Well
	["The {object:107045}"] = "{object:107045}",
	-- {object:107045} Spring Well · {area:272} Tarren Mill · {zone:1413} Barrens · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1458} Undercity · {zone:1421} Silverpine Forest · {area:287} Hillsbrad · {item:7768} Empty Red Waterskin
	["The {object:107045} stands in the middle of {area:272}, just outside the church. From the {zone:1413}: the zeppelin from {zone:1454} to {zone:1420}, then south past the {zone:1458} and through {zone:1421} (or fly once you have the {area:272} flight path). {area:287} is contested: Alliance players may attack. Stand beside the well and use the {item:7768}."] = "{object:107045} стоит прямо у церкви в центре поселения {area:272}. Если отправляетесь из зоны {zone:1413}, садитесь на дирижабль: маршрут — {zone:1454} → {zone:1420}. Затем идите на юг мимо города {zone:1458} через зону {zone:1421} (если открыт маршрут полёта до точки {area:272}, можно долететь). {area:287} — оспариваемая территория: игроки Альянса могут напасть. Встаньте у колодца и используйте {item:7768}.",
	-- {item:7768} Empty Red Waterskin
	["{item:7768}, beside the well"] = "{item:7768}: наполните у колодца",

	-- Step 14: The Ruins of Stardust
	-- {area:415} Astranaar · {zone:1413} Barrens · {area:1703} Mor'shan Rampart · {npc:12836} Wandering Protector · {zone:1440} Ashenvale · {item:7767} Empty Blue Waterskin
	["The right fountain stands in a ring of standing stones on the island of the small green lake south of {area:415}, west of Lake Mystral (not the island in Lake Mystral itself). From the {zone:1413} take the road north through the {area:1703} and on west. Water elementals and walking treants guard the lake and root you in place; an elite {npc:12836} roams {zone:1440} and can pass close by. Use the {item:7767} beside the fountain."] = "К югу от города {area:415}, западнее озера Мистраль, есть небольшое зеленое озеро. Нужный фонтан стоит на островке в кругу вертикальных камней (не путайте с островом на самом озере Мистраль). Начните путь в зоне {zone:1413}: идите по дороге на север через укрепление {area:1703}, затем на запад. Озеро охраняют элементали воды и ходячие древни: они могут обездвижить вас. По зоне {zone:1440} бродит элитный {npc:12836} и иногда проходит совсем рядом. У фонтана используйте {item:7767}.",
	-- {item:7767} Empty Blue Waterskin
	["{item:7767}, beside the fountain"] = "{item:7767} — у фонтана",

	-- Step 15: Brine
	-- {npc:5899} Brine · {item:7810} Vial of Purest Water · {npc:5901} Islen Waterseer
	["Back to {npc:5899}. She gives you the {item:7810} for {npc:5901}."] = "Вернитесь туда, где вас ждет {npc:5899}. Она даст вам {item:7810}; получатель — {npc:5901}.",
	-- {item:7810} Vial of Purest Water · {npc:5901} Islen Waterseer
	["the {item:7810}, for {npc:5901}"] = "{item:7810} для {npc:5901}",

	-- Step 16: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {item:6637} Water Sapta · {item:7811} Remaining Drops of Purest Water
	["{npc:5901} hands you the {item:6637} and the {item:7811}: take everything she offers before you leave for Silverpine, or you will be back for more."] = "{npc:5901} даст вам два предмета: {item:6637} и {item:7811}. Перед отправлением в Серебряный бор заберите всё, что она предлагает, иначе придется возвращаться.",
	-- {npc:5901} Islen Waterseer · {item:6637} Water Sapta
	["{npc:5901}: your {item:6637}"] = "{npc:5901}: ваш предмет {item:6637}",

	-- Step 17: Lost the Water Sapta?
	-- {quest:972} Water Sapta
	["Lost the {quest:972}?"] = "Пропала {quest:972}?",
	-- {quest:972} Water Sapta · {npc:5901} Islen Waterseer
	["Only if the {quest:972} is gone from your bags: {npc:5901} gives you another."] = "Только если из сумок пропала {quest:972}: новую даст {npc:5901}.",
	-- {npc:5901} Islen Waterseer · {quest:972} Water Sapta
	["{npc:5901}: a new {quest:972}"] = "{npc:5901}: новая {quest:972}",

	-- Step 18: The Brazier of Everfount
	-- {object:113791} Brazier of Everfount
	["The {object:113791}"] = "{object:113791}",
	-- {area:228} Sepulcher · {item:6637} Water Sapta · {npc:5894} Corrupt Minor Manifestation of Water · {spell:8056} Frost Shock · {spell:122} Frost Nova
	["Fly to the {area:228}. The shrine lies in a hollow just south-west of it: go round the back of the crypt to the thick tree between the two hills, hop past it onto the rocks and drop west down the slope to the pool (each drop costs a little health). Drink the {item:6637} beside the tall standing stone by the pool: several water elementals appear, and only the corrupt one near the middle can be attacked (Tab picks it). The {npc:5894} is level 22 and casts {spell:8056} and {spell:122}; if someone just killed it, it is back in about three minutes. Its bracers always drop."] = "Летите в поселок {area:228}. Святилище находится в ложбине чуть юго-западнее. Обогните склеп сзади и дойдите до толстого дерева между двумя холмами. Запрыгните на камни за деревом и спрыгивайте по западному склону к водоему (при каждом падении вы потеряете немного здоровья). Встаньте у высокого камня на берегу и выпейте зелье {item:6637}. Появятся несколько элементалей воды, но атаковать можно только оскверненного ближе к середине (выберите его клавишей Tab). {npc:5894} — противник 22-го уровня со способностями {spell:8056} и {spell:122}. Если его только что убили, он появится снова примерно через три минуты. Наручи выпадают всегда.",
	-- {item:6637} Water Sapta
	["{item:6637}, beside the standing stone"] = "{item:6637} — у вертикального камня",

	-- Step 19: The Minor Manifestation of Water
	-- {npc:5895} Minor Manifestation of Water
	["The {npc:5895}"] = "{npc:5895}",
	-- {object:113791} Brazier of Everfount · {npc:5895} Minor Manifestation of Water · {spell:8202} Sapta Sight · {item:7813} Shard of Water · {npc:5901} Islen Waterseer · {quest:63} Call of Water · {item:6637} Water Sapta · {npc:7007} Tiev Mordune
	["The {object:113791} takes the bracers and the drops. A few seconds later the pure {npc:5895} rises on the stone in the middle of the pool: seen only while the {spell:8202} lasts, and it gives the {item:7813} for {npc:5901}. If it is gone first, {npc:5901}'s {quest:63} gives a fresh {item:6637} for {npc:7007}, just west of the shrine, who calls the spirit back."] = "Используйте {object:113791}, чтобы сдать наручи и капли. Через несколько секунд на камне посреди водоема появится чистый дух — {npc:5895}. Он виден, только пока действует {spell:8202}. Дух даст вам {item:7813}; получатель — {npc:5901}. Если дух исчезнет раньше, задание {quest:63}, которое дает {npc:5901}, позволит получить еще одну {item:6637}. Ее нужно отнести NPC {npc:7007} чуть западнее святилища: он снова призовет духа.",

	-- Step 20: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet · {item:5177} Water Totem
	["Back to {npc:5901} south of {area:392}. Keep the {item:5177} in your bags for good: every water totem needs it."] = "Вернитесь туда, где вас ждет {npc:5901}, к югу от города {area:392}. Всегда носите {item:5177} в сумках: без него не поставить ни одного тотема воды.",
	-- {npc:5901} Islen Waterseer · {spell:5394} Healing Stream Totem · {item:5177} Water Totem
	["{npc:5901}: {spell:5394} and your {item:5177}"] = "{npc:5901}: {spell:5394} и ваш предмет {item:5177}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fill the {item:7766} at the quilboar watering hole"] = "Наполните {item:7766} у водопоя свинобразов",
	-- ["Fill the {item:7767} at the fountain"] = "Наполните {item:7767} у фонтана",
	-- ["Fill the {item:7768} at the {object:107045}"] = "Наполните {item:7768}. Цель: {object:107045}",
	-- ["Fly to the {area:228}: the {object:113791} stands on the hill just south-west of it. Drink the {item:6637} there, beat the {npc:5894} for its bracers and place them in the brazier, then speak to the {npc:5895} and keep the {item:7813} for {npc:5901}."] = "Летите сюда: {area:228}. {object:113791} стоит на холме чуть юго-западнее. Выпейте там {item:6637}, победите противника ({npc:5894}), заберите его наручи и положите их в жаровню, затем поговорите с духом ({npc:5895}) и сохраните {item:7813} для {npc:5901}.",
	-- ["Take the zeppelin from {zone:1454} to {zone:1420} and travel south to {area:272}. The {object:107045} stands beside the inn."] = "Сядьте на дирижабль из города {zone:1454} в зону {zone:1420} и отправляйтесь на юг. Цель: {area:272}. {object:107045} – рядом с таверной.",
	-- ["The fountain stands in the middle of the {area:418}, in south-western {zone:1440}."] = "Фонтан стоит в центре {area:418}, на юго-западе зоны {zone:1440}.",
	-- ["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}."] = "Хижина (владелец: {npc:5899}) стоит на гребне над водопоем свинобразов, к югу от места {area:378}.",
	-- ["{npc:5901} waits on the hill south of {area:392}."] = "{npc:5901} ждет на холме к югу (ориентир: {area:392}).",
}
