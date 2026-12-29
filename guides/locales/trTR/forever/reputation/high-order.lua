-- Turkish (trTR): the guide forever/reputation/high-order (forever/reputation/high-order.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["High Order Reputation"] = "High Order itibarı",
	-- {npc:276170} Belanaa Windveil · {area:279} Dalaran · {zone:2521} Zephras Isle
	["Cloth donations at {npc:276170} outside {area:279} and the optional {zone:2521} quest hubs, all paying full reputation at any level in Forever."] = "{area:279}'ın dışındaki {npc:276170}'e kumaş bağışları ve isteğe bağlı {zone:2521} görev merkezleri; hepsi Forever'da her seviyede tam itibar verir.",
	-- {faction:2779} High Order
	["Exalted with the {faction:2779} (Alliance Skyborne faction)"] = "{faction:2779} ile Exalted (Alliance Skyborne topluluğu)",
	-- {faction:2779} High Order · {zone:2521} Zephras Isle
	["About 2,500 {faction:2779} reputation from optional {zone:2521} quests (open to all Alliance races)"] = "İsteğe bağlı {zone:2521} görevlerinden yaklaşık 2.500 {faction:2779} itibarı (bütün Alliance ırklarına açık)",

	-- Step 1: Belanaa Windveil, the cloth quartermaster
	-- {npc:276170} Belanaa Windveil
	["{npc:276170}, the cloth quartermaster"] = "{npc:276170}, kumaş levazımcısı",
	-- {npc:276170} Belanaa Windveil · {faction:2779} High Order · {area:279} Dalaran · {zone:1416} Alterac Mountains · {item:14047} Runecloth · {quest:99195} Additional Runecloth · {zone:1453} Stormwind · {zone:1455} Ironforge · {zone:1457} Darnassus · {area:133} Gnomeregan · {zone:2521} Zephras Isle
	["{npc:276170} takes cloth for the {faction:2779}; she stands outside {area:279} in the {zone:1416}, beside the Sky Enclave. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:99195} pays 50 for every 20 {item:14047}, as often as you like. The Auction House is the quickest source of cloth. {faction:2779} is not linked to the four classic Alliance cities, so {zone:1453}, {zone:1455}, {zone:1457} and {area:133} gains do not spill over to it. Forever pays low-level quests in full at any level, so the optional {zone:2521} hubs after Wool pay full reputation whenever you visit (about 2,500 reputation in all), followed by Silk, Mageweave, {item:14047} and {quest:99195} to Exalted. Legacy Diplomat adds up to 10% to every gain."] = "{npc:276170}, {faction:2779} için kumaş alır; {zone:1416}'taki {area:279}'ın dışında, Sky Enclave'in yanındadır. İlk kez verilen her 60'lık Wool, Silk, Mageweave ve {item:14047} bağışı bir kereliğine 150 itibar verir; {item:14047} bağışından sonra {quest:99195}, istediğin kadar, her 20 {item:14047} için 50 verir. En hızlı kumaş kaynağı Auction House'tur. {faction:2779}, dört klasik Alliance şehrine bağlı değildir; bu yüzden {zone:1453}, {zone:1455}, {zone:1457} ve {area:133} kazançları ona yansımaz. Forever düşük seviyeli görevleri her seviyede tam öder, bu yüzden Wool'dan sonraki isteğe bağlı {zone:2521} görev merkezleri ne zaman gidersen git tam itibar verir (toplam yaklaşık 2.500 itibar); ardından Silk, Mageweave, {item:14047} ve Exalted'a kadar {quest:99195} gelir. Legacy Diplomat her kazanca en çok %10 ekler.",
	-- {item:2592} Wool Cloth · {zone:1436} Westfall · {zone:1432} Loch Modan
	["{item:2592}: Defias, gnolls and kobolds in {zone:1436}, Redridge and {zone:1432}"] = "{item:2592}: {zone:1436}, Redridge ve {zone:1432}'daki Defias, gnoll ve kobold'lar",

	-- Step 2: Skyboat from Dalaran (optional Zephras Isle hubs)
	-- {area:279} Dalaran · {zone:2521} Zephras Isle
	["Skyboat from {area:279} (optional {zone:2521} hubs)"] = "{area:279}'dan gök gemisi (isteğe bağlı {zone:2521} görev merkezleri)",
	-- {zone:2521} Zephras Isle · {faction:2779} High Order · {area:279} Dalaran
	["Optional: {zone:2521} is the Skyborne starting island, open to every Alliance race, and its quests pay about 2,500 {faction:2779} reputation in full at any level. A skyboat leaves the north side of {area:279} about every five minutes. Skip this step and the hubs below if you prefer to climb with cloth alone."] = "İsteğe bağlı: {zone:2521}, her Alliance ırkına açık Skyborne başlangıç adasıdır ve görevleri her seviyede tam olarak yaklaşık 2.500 {faction:2779} itibarı verir. {area:279}'ın kuzey yakasından yaklaşık beş dakikada bir gök gemisi kalkar. Yalnızca kumaşla yükselmek istiyorsan bu adımı ve aşağıdaki merkezleri atla.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}'a gök gemisi",

	-- Step 3: Thendal Grove
	-- {zone:2521} Zephras Isle · {faction:2779} High Order · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker · {npc:251368} Elatrell Featherlight
	["Optional: the north end of {zone:2521}, about 550 {faction:2779} reputation in 25 minutes. {npc:251362}, {npc:251361} and {npc:251368} stand in the grove. Forever pays these low-level quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {zone:2521}'ın kuzey ucu, 25 dakikada yaklaşık 550 {faction:2779} itibarı. {npc:251362}, {npc:251361} ve {npc:251368} korudadır. Forever bu düşük seviyeli görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",
	-- {npc:257554} Halaan Hawk-Eye
	["{npc:257554}, top of the watchtower: +10"] = "{npc:257554}, gözetleme kulesinin tepesinde: +10",
	-- {npc:257554} Halaan Hawk-Eye
	["Listen to {npc:257554}"] = "{npc:257554}'ı dinle",

	-- Step 4: Thendal Grove: meadow and windstones
	-- {area:16622} Thendal Grove
	["{area:16622}: meadow and windstones"] = "{area:16622}: çayır ve rüzgâr taşları",
	-- {npc:250873} Juvenile Vuldren · {npc:249363} Yala Windwatcher · {npc:251143} Roiling Winds
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:250873} and Pesky Cirrusflies roam south-east of the grove; {npc:249363} stands east of it, with {npc:251143} and Al'Aketh Converts just north of her."] = "{npc:250873} ve Pesky Cirrusfly'lar korunun güneydoğusunda dolaşır; {npc:249363} korunun doğusundadır, {npc:251143} ve Al'Aketh Convert'ler de onun hemen kuzeyindedir.",
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones, south of the grove"] = "Korunun güneyindeki Raw Windstone'lar",

	-- Step 5: Thendal Grove: the Ursera den and Hanaa Nightwind
	-- {area:16622} Thendal Grove · {npc:252095} Hanaa Nightwind
	["{area:16622}: the Ursera den and {npc:252095}"] = "{area:16622}: Ursera ini ve {npc:252095}",
	-- {npc:251115} Urs'anah · {npc:252095} Hanaa Nightwind · {area:16624} Shen'dar Village
	["The Ursera den lies west of the grove; {npc:251115} waits at the back. {npc:252095} camps south-west on the road to {area:16624}, with the Al'Aketh thugs just beyond her."] = "Ursera ini korunun batısındadır; {npc:251115} en arkada bekler. {npc:252095}, güneybatıda, {area:16624}'a giden yolda kamp kurmuş; Al'Aketh haydutları onun hemen ötesindedir.",
	-- {npc:251523} Constable Aonda · {area:16624} Shen'dar Village
	["to {npc:251523} in {area:16624}"] = "{area:16624}'daki {npc:251523}'ya",

	-- Step 7: Shen'dar Village
	-- {zone:2521} Zephras Isle · {faction:2779} High Order · {npc:251523} Constable Aonda · {npc:251903} Rathiril Sunlance · {area:16624} Shen'dar Village
	["Optional: central {zone:2521}, about 800 {faction:2779} reputation in 30 minutes. {npc:251523} and {npc:251903} stand in the middle of {area:16624}. Forever pays these quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {zone:2521}'ın ortası, 30 dakikada yaklaşık 800 {faction:2779} itibarı. {npc:251523} ve {npc:251903}, {area:16624}'ın ortasındadır. Forever bu görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",
	-- {quest:93318} WANTED: Vulgara the Insatiable
	["Bounty Board: {quest:93318}, +50"] = "Bounty Board: {quest:93318}, +50",

	-- Step 8: Shen'dar Highlands: bandits and wildlife
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: bandits and wildlife"] = "{area:16623}: haydutlar ve yaban hayvanları",
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw · Highlands Bandits = {npc:251918} Highlands Bandit
	["Galestriders and Prideclaws roam around the village; the Highlands Bandits camp north-east of it (Badwind Bennic at the far end)."] = "Galestrider ve Prideclaw'lar köyün çevresinde dolaşır; Highlands Bandit'ler kuzeydoğusunda kamp kurmuş (Badwind Bennic en uçtadır).",

	-- Step 9: Falaath Village and the Western Watch
	-- {quest:92529} Falaath Village
	["{quest:92529} and the Western Watch"] = "{quest:92529} ve batı gözetleme kulesi",
	-- {npc:257065} Missionary Jasaan · {quest:92529} Falaath Village · {npc:252155} Peacekeeper Vaaniel
	["{npc:257065} waits at the edge of {quest:92529}, south of Shen'dar; {npc:252155} holds the watchtower south-west of it. Hippogryph nests sit on the western cliffs and Novice Seers practise west of Shen'dar."] = "{npc:257065}, Shen'dar'ın güneyindeki {quest:92529}'ın kenarında bekler; {npc:252155}, köyün güneybatısındaki gözetleme kulesini tutar. Hippogryph yuvaları batı kayalıklarındadır, Novice Seer'lar da Shen'dar'ın batısında talim yapar.",
	["Search the wardrobe"] = "Gardırobu ara",
	-- {item:257942} Vulgara's Head
	["{item:257942}, south-west of village"] = "{item:257942}, köyün güneybatısında",
	["Novice Seers"] = "Novice Seer'lar",

	-- Step 10: Shen'dar Village: hand in and Fendaal
	-- {area:16624} Shen'dar Village
	["{area:16624}: hand in and Fendaal"] = "{area:16624}: teslimler ve Fendaal",
	-- {area:16624} Shen'dar Village · {npc:273017} Fendaal Windstone · {area:16638} Valanaar
	["Hand everything in at {area:16624}, then meet {npc:273017} on the road south-east to {area:16638}."] = "Her şeyi {area:16624}'da teslim et, sonra güneydoğuya, {area:16638}'a giden yolda {npc:273017} ile buluş.",
	-- {npc:252383} Valennia Stormfist · {area:16638} Valanaar
	["to {npc:252383} in {area:16638}"] = "{area:16638}'daki {npc:252383}'e",

	-- Step 11: Valanaar: Shen'dar hand-ins
	-- {area:16638} Valanaar
	["{area:16638}: Shen'dar hand-ins"] = "{area:16638}: Shen'dar teslimleri",
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}, üst katta",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}, üst katta",

	-- Step 12: Valanaar and the High Order chain
	-- {area:16638} Valanaar · {faction:2779} High Order
	["{area:16638} and the {faction:2779} chain"] = "{area:16638} ve {faction:2779} zinciri",
	-- {area:16638} Valanaar · {area:16626} Gustberry Lowlands · {area:16629} Shrine of Akir · {faction:2779} High Order · {area:16624} Shen'dar Village · {quest:92701} To Valanaar
	["Optional: {area:16638}, the {area:16626} and the {area:16629}, about 1,150 {faction:2779} reputation in 35 minutes. Continues from {area:16624}'s {quest:92701} (92701). Skip this step to skip the hub."] = "İsteğe bağlı: {area:16638}, {area:16626} ve {area:16629}, 35 dakikada yaklaşık 1.150 {faction:2779} itibarı. {area:16624}'ın {quest:92701} görevinden (92701) devam eder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 13: The Missing Scholar
	-- {area:16638} Valanaar · {object:581822} Bloodstained Satchel
	["Follow the path west of {area:16638} to the {object:581822}, then north-west to Fillion's camp."] = "{area:16638}'ın batısındaki patikayı {object:581822}'e kadar izle, sonra kuzeybatıya, Fillion'ın kampına git.",
	-- {npc:253002} Fillion Flamebreeze · {area:16638} Valanaar
	["{npc:253002}, back in {area:16638}"] = "{npc:253002}, geri dönüş yeri: {area:16638}",

	-- Step 14: Catching Wind
	-- {npc:252475} Elaadrin Evengale · {area:16638} Valanaar
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["Report back to {npc:252475} in {area:16638}, then click the Windstone Formations north-west of town."] = "{area:16638}'daki {npc:252475}'e geri rapor ver, sonra kasabanın kuzeybatısındaki Windstone Formation'lara tıkla.",
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["Windstone Formations"] = "Windstone Formation'lar",

	-- Step 15: Eastern Watchtower and the Turncoat
	["Eastern Watchtower and the Turncoat"] = "Doğu gözetleme kulesi ve Turncoat",
	-- {npc:252378} Yorana Windyreed · {area:16638} Valanaar · {npc:273017} Fendaal Windstone
	["{npc:252378} holds the watchtower north of {area:16638}; the Al'Aketh camp sits just west of it. The dead cultist lies in the secluded house north-west of {area:16638}, just past {npc:273017}."] = "{npc:252378}, {area:16638}'ın kuzeyindeki gözetleme kulesini tutar; Al'Aketh kampı hemen batısındadır. Ölü tarikatçı, {area:16638}'ın kuzeybatısındaki ıssız evdedir, {npc:273017}'u geçince hemen oradadır.",
	["Windstone Charms"] = "Windstone Charm'lar",
	["Search the dead cultist"] = "Ölü tarikatçının üstünü ara",

	-- Step 16: Desperate Times and the Shrine of Akir
	-- {quest:92640} Desperate Times · {area:16629} Shrine of Akir
	["{quest:92640} and the {area:16629}"] = "{quest:92640} ve {area:16629}",
	-- {quest:92640} Desperate Times · {npc:252475} Elaadrin Evengale · {npc:251968} Ayessa Dawnsinger · {area:16631} Shadowgale Forest · {quest:92741} Unwelcome Visitors · {area:16629} Shrine of Akir · {area:16630} Rohashi Spires
	["For {quest:92640}, speak to both {npc:252475} and {npc:251968} ({npc:251968}'s name is red, but she still speaks with you). Shrieklings in {area:16631} drop the talons for {quest:92741} on the way to the {area:16629}. Take the Portal to {area:16630} inside the inner sanctum to confront Lorthuna."] = "{quest:92640} için hem {npc:252475} hem {npc:251968} ile konuş ({npc:251968} adı kırmızıdır ama yine de seninle konuşur). {area:16629}'e giderken {area:16631}'taki Shriekling'ler {quest:92741} için pençeleri düşürür. Lorthuna ile yüzleşmek için iç tapınaktaki portaldan {area:16630}'a geç.",
	["Meet Valennia at the gate"] = "Valennia ile kapıda buluş",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, inside the sanctum"] = "{npc:252383}, tapınağın içinde",
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "Portal to {area:16630}",
	-- {npc:252475} Elaadrin Evengale · {area:16638} Valanaar
	["{npc:252475}, back in {area:16638}"] = "{npc:252475}, geri dönüş yeri: {area:16638}",

	-- Step 17: A Donation of Silk
	-- {npc:276170} Belanaa Windveil · {area:279} Dalaran · {area:16638} Valanaar · {zone:2521} Zephras Isle · {item:4306} Silk Cloth · {area:94} Raven Hill
	["Return to {npc:276170} outside {area:279} (take the skycutter from the dock south of {area:16638} if you are on {zone:2521}). {item:4306} drops from humanoids level 23 to 40: Syndicate in Alterac and Arathi, Defias at {area:94}, Stranglethorn's trolls."] = "{area:279}'ın dışındaki {npc:276170}'e dön ({zone:2521}'daysan {area:16638}'ın güneyindeki rıhtımdan skycutter'a bin). {item:4306}, 23-40. seviye insansılardan düşer: Alterac ve Arathi'deki Syndicate, {area:94}'deki Defias, Stranglethorn'un trolleri.",

	-- Step 18: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {zone:1446} Tanaris · {zone:1444} Feralas · {zone:1418} Badlands
	["{item:4338} drops from humanoids level 35 to 50: Dunemaul ogres in {zone:1446}, Hatecrest naga in {zone:1444}, Shadowforge dwarves in the {zone:1418}."] = "{item:4338}, 35-50. seviye insansılardan düşer: {zone:1446}'taki Dunemaul ogreleri, {zone:1444}'taki Hatecrest nagaları, {zone:1418}'taki Shadowforge dwarf'ları.",

	-- Step 19: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:99195} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: Scourge cultists and Scarlet Crusade in the Plaguelands, Deadwood furbolgs in {zone:1448}, Winterfall furbolgs in {zone:1452}. Keep any {item:14047} past the first 60 for {quest:99195}."] = "{item:14047}, 50. seviye ve üstü insansılardan düşer: Plaguelands'deki Scourge tarikatçıları ve Scarlet Crusade, {zone:1448}'daki Deadwood furbolgları, {zone:1452}'deki Winterfall furbolgları. İlk 60'tan fazla {item:14047}'u {quest:99195} için sakla.",

	-- Step 20: Additional Runecloth to Honored
	-- {quest:99195} Additional Runecloth
	["{quest:99195} to Honored"] = "Honored'a kadar {quest:99195}",
	-- {quest:99195} Additional Runecloth · {item:14047} Runecloth · {zone:2521} Zephras Isle
	["{quest:99195}: 50 reputation for 20 {item:14047}, as often as you like. Alliance Skyborne start at Friendly 100 of 6,000, so after the four first donations (600) Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (minus your {zone:2521} quests). Human, Dwarf, Night Elf and Gnome characters start at Neutral 0: after the four donations Friendly is 2,400 away (48 turn-ins, 960 {item:14047}) and Honored is 8,400 away (168 turn-ins, 3,360 {item:14047}); doing the optional {zone:2521} hubs above takes about 50 turn-ins (1,000 {item:14047}) off. Hand in all your {item:14047} at once."] = "{quest:99195}: istediğin kadar, 20 {item:14047} için 50 itibar. Alliance Skyborne'ları Friendly 100/6.000'den başlar, yani ilk dört bağıştan (600) sonra Honored'a 5.300 kalır: 106 teslim, 2.120 {item:14047} ({zone:2521} görevlerin düşülür). Human, Dwarf, Night Elf ve Gnome karakterler Neutral 0'dan başlar: dört bağıştan sonra Friendly'ye 2.400 (48 teslim, 960 {item:14047}), Honored'a 8.400 (168 teslim, 3.360 {item:14047}) kalır; yukarıdaki isteğe bağlı {zone:2521} merkezlerini yapmak yaklaşık 50 teslim (1.000 {item:14047}) eksiltir. Bütün {item:14047}'unu bir seferde teslim et.",

	-- Step 21: Additional Runecloth to Revered
	-- {quest:99195} Additional Runecloth
	["{quest:99195} to Revered"] = "Revered'e kadar {quest:99195}",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "Honored'dan Revered'e 12.000 itibardır: 240 teslim, 4.800 {item:14047}.",

	-- Step 22: Additional Runecloth to Exalted
	-- {quest:99195} Additional Runecloth
	["{quest:99195} to Exalted"] = "Exalted'a kadar {quest:99195}",
	-- {item:14047} Runecloth · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {zone:2521} Zephras Isle
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. {npc:265756} at the {area:17684} in {area:16638} on {zone:2521} sells Galestriders (20g) and Swift Galestriders (200g); see the Galestrider and Swift Galestrider guides for riding requirements."] = "Revered'den Exalted'a 21.000 itibardır: 420 teslim, 8.400 {item:14047}. {zone:2521}'daki {area:16638}'da bulunan {area:17684}'taki {npc:265756}, Galestrider (20 altın) ve Swift Galestrider (200 altın) satar; binicilik koşulları için Galestrider ve Swift Galestrider rehberlerine bak.",
}
