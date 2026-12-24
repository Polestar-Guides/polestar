-- Turkish (trTR): the guide forever/horde/50-60/04-azshara (forever/horde/50-60/04-azshara.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:1237} Valormok · {zone:1448} Felwood · {area:340} Kargath · {zone:1427} Searing Gorge · {zone:1428} Burning Steppes · {zone:1435} Swamp of Sorrows · {zone:1419} Blasted Lands · {zone:1458} Undercity · {area:199} Felstone Field
	["{area:1237} and {zone:1448} first, then {area:340} and one south-to-north Eastern Kingdoms sweep through {zone:1427}, {zone:1428}, {zone:1435}, {zone:1419}, {zone:1458} and {area:199}."] = "Önce {area:1237} ve {zone:1448}, sonra {area:340}; ardından {zone:1427}, {zone:1428}, {zone:1435}, {zone:1419}, {zone:1458} ve {area:199} üzerinden güneyden kuzeye tek bir Eastern Kingdoms turu.",

	-- Step 1: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",

	-- Step 2: Belgrom Rockmaul
	-- {area:1637} Orgrimmar · {zone:1448} Felwood · {zone:1456} Thunder Bluff · {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:8659} Jes'rimon · {object:172959} The Drag
	["Hearth back to {area:1637} (bound on the {zone:1448} guide), or fly from {zone:1456} if your Hearthstone is cooling down. {npc:3326} stands in the {object:172960} and {npc:8659} upstairs in {object:172959}."] = "Hearthstone ile {area:1637}'a dön ({zone:1448} rehberinde bağlandı) ya da Hearthstone'un bekleme süresindeyse {zone:1456}'tan uç. {npc:3326}, {object:172960}'dadır; {npc:8659} ise {object:172959}'da üst kattadır.",
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow
	["{npc:3326}, the {object:172960}"] = "{npc:3326}, {object:172960}",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, {object:172959} içinde, üst katta",
	-- {npc:8659} Jes'rimon · {quest:3563} Jes'rimon's Payment to Jediga · {area:1237} Valormok
	["{npc:8659}: {quest:3563}, turned in on this guide's {area:1237} stop"] = "{npc:8659}: {quest:3563}, bu rehberin {area:1237} durağında teslim edilir",

	-- Step 3: Jes'rimon: Payment
	-- {npc:8659} Jes'rimon
	["{npc:8659}: Payment"] = "{npc:8659}: Ödeme",

	-- Step 6: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010} works in the Drag."] = "{npc:7010} Drag'de çalışıyor.",

	-- Step 7: Zilzibin Drumlore
	-- {quest:4494} March of the Silithid · {npc:7010} Zilzibin Drumlore · {area:976} Gadgetzan · {zone:1451} Silithus
	-- was: ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop, after {zone:2482}."] = "Sadece {quest:4494} henüz yapılmadıysa: {npc:7010} Drag'de çalışıyor. Pestlezugg onu {zone:2482}'dan sonra, {zone:1451} rehberinin ilk durağında {area:976} kasabasında teslim alır."
	["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop."] = "Yalnızca {quest:4494} henüz bitmediyse: {npc:7010}, Drag'da çalışır. Pestlezugg, {zone:1451} rehberinin ilk durağında, {area:976}'da alır.",

	-- Step 8: Vehena
	-- {object:172961} Valley of Spirits
	["In the {object:172961}. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{object:172961}'te. Her bağış çantandan altmış Wool, Silk ya da Mageweave alır: üzerinde olanları teslim et, gerisini atla.",

	-- Step 9: Rashona Straglash
	-- {object:172958} Valley of Honor
	["In the {object:172958}."] = "{object:172958}'da.",
	-- {item:14047} Runecloth
	["Both {item:14047} donations are handed in later in the route: save sixty {item:14047} for each if you want them."] = "İki {item:14047} bağışı da rotanın ilerisinde teslim edilir: istiyorsan her biri için altmış {item:14047} sakla.",

	-- Step 10: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {zone:1454} Orgrimmar
	["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{zone:1456}'ta {npc:246344}; {zone:1454}'da Paladin eğitmeni yok",

	-- Step 11: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "{area:1237}'a uç",
	-- {area:1237} Valormok · {npc:8587} Jediga · {object:3202} Grom'gol
	["Fly north to {area:1237} for {npc:8587}'s payments and the level 54-55 Kalimdor loop before taking the {object:3202} zeppelin, so Eastern Kingdoms and the Plaguelands run cleanly on-level."] = "Eastern Kingdoms ve Plaguelands tam kendi seviyende geçsin diye {object:3202} zeplinine binmeden önce {npc:8587}'nın ödemeleri ve 54-55. seviye Kalimdor döngüsü için kuzeye, {area:1237}'a uç.",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 12: Jediga: Payments
	-- {npc:8587} Jediga
	["{npc:8587}: Payments"] = "{npc:8587}: Ödemeler",
	-- {npc:8659} Jes'rimon · {npc:8587} Jediga · {area:1237} Valormok · {npc:8578} Magus Rimtori · {area:1220} Thalassian Base Camp · {zone:1448} Felwood
	["Hand Magatha's and {npc:8659}'s payments back to {npc:8587} in {area:1237}, then finish {npc:8578} east at {area:1220} before riding west into {zone:1448}."] = "Magatha'nın ve {npc:8659}'un ödemelerini {area:1237}'taki {npc:8587}'ya geri teslim et, sonra batıya, {zone:1448}'a gitmeden önce doğuda, {area:1220}'taki {npc:8578}'yi bitir.",
	-- {npc:8587} Jediga
	["{npc:8587}: Magatha's Payment"] = "{npc:8587}: Magatha'nın ödemesi",
	-- {npc:8587} Jediga · {npc:8659} Jes'rimon
	["{npc:8587}: {npc:8659}'s Payment"] = "{npc:8587}: {npc:8659}'un ödemesi",

	-- Step 13: Magus Rimtori
	-- {area:1220} Thalassian Base Camp · {item:249390} Seals of the Sin'dorei · {npc:8578} Magus Rimtori · {npc:250023} Blackmaw Thrall
	["Ride east to {area:1220} now that you are 54+. The {item:249390} at one of the camp's tall crystals on the eastern side draw {npc:8578} (55), well clear of the {npc:250023} to the west. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead."] = "Artık 54+ olduğun için doğuya, {area:1220}'a git. Kampın doğu tarafındaki yüksek kristallerden birinde {item:249390}, batıdaki {npc:250023}'dan iyice uzakta {npc:8578}'yi (55) çeker. Hangi kristalin ona bağlı olduğu rastgeledir: öteki ikisinin her biri onun yerine düşman bir infernal çağırır.",
	-- {npc:8578} Magus Rimtori
	["{npc:8578} (55) comes to the explosion and drops her head"] = "{npc:8578} (55) patlamaya gelir ve kellesini düşürür",

	-- Step 14: Ag'tor Bloodfist
	-- {area:1237} Valormok · {zone:1448} Felwood
	["Ride west back to {area:1237} to turn in Rimtori's head, then ride west into {zone:1448}."] = "Rimtori'nin kellesini teslim etmek için batıya, {area:1237}'a geri dön, sonra batıya, {zone:1448}'a git.",

	-- Step 15: Ag'tor Bloodfist: Revenge Exacted
	-- {npc:8576} Ag'tor Bloodfist · {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, {zone:1454}'daki {npc:4485} için",

	-- Step 16: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride west out of {zone:1447} through northern {zone:1440} and up into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "{zone:1447}'dan batıya, kuzey {zone:1440} üzerinden yukarı, {zone:1448}'a git. {area:2479}, sınırın hemen ötesindeki druid kampıdır.",
	-- {npc:10922} Greta Mosshoof · {zone:1413} Barrens
	["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "{npc:10922}: {zone:1413} bölgesindeki Islen'den gelen Cleansed Water",

	-- Step 17: Greta Mosshoof: Dousing the Flames
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: Dousing the Flames"] = "{npc:10922}: Dousing the Flames",
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: catch-up if 5159 was handed in earlier"] = "{npc:10922}: 5159 daha önce teslim edildiyse eksikleri tamamlama",

	-- Step 18: Dousing the Flames of Protection
	-- {area:1770} Shadow Hold · {item:12906} Purified Moonwell Water
	["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770}, çoğu zaman birbirine bağlı gruplar halinde duran 53-55. seviye Shadow Council yaratıklarıyla dolu ve birçoğu sersemletebilir (stun). Mangallar Greta'nın {item:12906} eşyasını alır.",
	["Below ground"] = "Yer altında",

	-- Step 19: Greta Mosshoof
	-- {quest:5242} A Final Blow · {area:1770} Shadow Hold
	["Back south to the Sanctuary, a short ride; keep {quest:5242} for the next guide's {area:1770} clear at 56+."] = "Güneye, Sanctuary'ye kısa bir dönüş; {quest:5242} görevini sonraki rehberin 56+ seviyedeki {area:1770} temizliğine sakla.",

	-- Step 20: Dreka'Sur
	-- {area:1997} Bloodvenom Post · {npc:9464} Overlord Ror · {npc:9620} Dreka'Sur · {area:493} Moonglade · {zone:1452} Winterspring
	["Ride north past {area:1997}: hand {npc:9464}'s tusks to {npc:9620} before continuing to {area:493} and {zone:1452}."] = "{area:1997}'u geçip kuzeye git: {area:493} ve {zone:1452}'e devam etmeden önce {npc:9464}'un dişlerini {npc:9620}'a teslim et.",
	-- {npc:9620} Dreka'Sur · {npc:9464} Overlord Ror
	["{npc:9620}: {npc:9464}'s tusks"] = "{npc:9620}: {npc:9464}'un dişleri",

	-- Step 21: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "{area:493}'e uç",
	-- {area:493} Moonglade · {area:1997} Bloodvenom Post · {zone:1448} Felwood · {area:1769} Timbermaw Hold
	["You have the {area:493} flight path: fly straight north from {area:1997} instead of riding back up {zone:1448} through {area:1769}."] = "{area:493} uçuş noktan var: {zone:1448}'dan yukarı, {area:1769} üzerinden geri gitmek yerine {area:1997}'tan doğruca kuzeye uç.",

	-- Step 23: Rabine Saturna
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:11801} Rabine Saturna · {area:2361} Nighthaven · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul · {zone:2482} Mount Hyjal
	["Take the {area:493} branch of {area:1769}. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it (you also pass her again at 58+ on {zone:2482}'s {area:493} stop)."] = "{area:1769}'un {area:493} kolunu izle. {npc:11801}, {area:2361}'dedir.\n{npc:11801}, {quest:5527} görevini 56. seviyeden itibaren ve ancak {area:2577}'a bir kez girdikten sonra sunar: sunmuyorsa onsuz devam et (58+ seviyede {zone:2482} rehberinin {area:493} durağında yanından yine geçersin).",

	-- Step 24: Rabine Saturna
	-- {zone:1451} Silithus
	["Both quests lead to {zone:1451}: keep them."] = "İki görev de {zone:1451} bölgesine götürür: elinde tut.",

	-- Step 25: Rabine Saturna: Wasteland
	-- {quest:1123} Rabine Saturna
	["{quest:1123}: catch-up if 1123 was handed in earlier"] = "{quest:1123}: 1123 daha önce teslim edildiyse eksikleri tamamlama",

	-- Step 26: Faustron
	-- {area:493} Moonglade · {area:656} Lake Elune'ara · {npc:12740} Faustron · {zone:2482} Mount Hyjal
	["Before leaving {area:493}, ride to the south-western edge of {area:656} and learn the flight path from {npc:12740} so {zone:2482} can fly straight back here."] = "{area:493}'dan ayrılmadan önce {area:656}'nın güneybatı kenarına git ve {npc:12740}'dan uçuş noktasını öğren; böylece {zone:2482} rehberinde doğruca buraya geri uçabilirsin.",

	-- Step 28: Donova Snowden
	-- {zone:1452} Winterspring · {area:2246} Frostfire Hot Springs · {npc:9298} Donova Snowden · {zone:1451} Silithus
	["From the tunnel's {zone:1452} exit, ride south to {area:2246}. Leave Meet at the Grave for your return to {npc:9298} right before {zone:1451}."] = "Tünelin {zone:1452} çıkışından güneye, {area:2246}'e git. Meet at the Grave görevini, {zone:1451}'tan hemen önce {npc:9298}'e dönüşüne bırak.",

	-- Step 29: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: bunları karşına çıktıkça öldür",
	-- {item:14047} Runecloth
	["Pathfinders and Totemics share the furbolg camps around the hot springs. Kill Totemics first and save every {item:14047} you loot for Meilosh."] = "Pathfinder ve Totemic'ler kaplıcaların çevresindeki furbolg kamplarını paylaşır. Önce Totemic'leri öldür ve topladığın her {item:14047}'u Meilosh için sakla.",
	-- {item:12771} Empty Firewater Flask · {area:2246} Frostfire Hot Springs
	["{item:12771}: about one Winterfall furbolg in ten at {area:2246} carries one; keep killing Pathfinders and Totemics until it drops"] = "{item:12771}: {area:2246}'teki yaklaşık on Winterfall furbolgundan biri taşır; düşene kadar Pathfinder ve Totemic öldürmeye devam et",
	-- {quest:8471} Winterfall Ritual Totem
	["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, Winterfall furbolg'larından nadiren düşer",

	-- Step 30: Donova Snowden: Winterfall Firewater
	-- {item:12771} Empty Firewater Flask · {npc:9298} Donova Snowden · {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron
	["Hand the {item:12771} to {npc:9298} right beside the hot springs, then dip through {area:1769} to the {object:176091} before tackling the level 55-56 Den Watchers at 54+."] = "{item:12771}'ı kaplıcaların hemen yanındaki {npc:9298}'e teslim et, sonra 54+ seviyede 55-56. seviye Den Watcher'lara geçmeden önce {area:1769} üzerinden {object:176091}'a git.",

	-- Step 31: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Quick dip west through {area:1769} to the {object:176091} in {area:1762}, just outside the {zone:1448} mouth; the Deadwood furbolgs around the cauldron are hostile."] = "{area:1769} üzerinden batıya, {zone:1448} ağzının hemen dışındaki {area:1762}'da bulunan {object:176091}'a kısaca uğra; kazanın çevresindeki Deadwood furbolgları düşmandır.",

	-- Step 32: Kernda
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood · {area:1769} Timbermaw Hold
	["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Yalnızca sana bir {quest:8471} düştüyse ve Timbermaw ile Neutral isen: {npc:11558}, {area:1769}'un {zone:1448} girişinde bekler.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",

	-- Step 33: Gorn One Eye
	-- {area:1769} Timbermaw Hold · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw · {zone:1448} Felwood
	["Inside {area:1769}, hand Rageroar's letter to {npc:11555} and take {quest:87346}, right outside the {zone:1448} tunnel mouth."] = "{area:1769}'un içinde Rageroar'ın mektubunu {npc:11555}'a teslim et ve {zone:1448} tünel ağzının hemen dışındaki {quest:87346} görevini al.",

	-- Step 34: Gorn One Eye: Chieftain Bloodmaw
	-- {npc:11555} Gorn One Eye
	["{npc:11555}: catch-up if 86798 was handed in earlier"] = "{npc:11555}: 86798 daha önce teslim edildiyse eksikleri tamamlama",

	-- Step 35: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw · {area:1762} Felpaw Village · {zone:1448} Felwood
	["{npc:9462} (55-56) stands just north of {area:1762} right outside the {zone:1448} tunnel mouth."] = "{npc:9462} (55-56), {zone:1448} tünel ağzının hemen dışındaki {area:1762}'ın hemen kuzeyindedir.",

	-- Step 36: Timbermaw Hold
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden
	["Step back into {area:1769} to hand Gorn One Eye Bloodmaw's head before crossing east to {npc:9298}."] = "Doğuya, {npc:9298}'e geçmeden önce Bloodmaw'un kellesini Gorn One Eye'a teslim etmek için {area:1769}'a geri gir.",
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["{npc:11555}, inside {area:1769}"] = "{npc:11555}, {area:1769} içinde",

	-- Step 37: Donova Snowden: Mystery Goo
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs
	["Back through the tunnel to {npc:9298} at {area:2246}."] = "Tünelden {area:2246}'teki {npc:9298}'e geri dön.",
	-- {quest:5086} Toxic Horrors · {zone:1448} Felwood
	["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} görevi {zone:1448} bölgesinde, daha sonraki bir yolculukta: elinde tut.",

	-- Step 38: Frostfire Hot Springs: Den Watchers
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: Den Watchers"] = "{area:2246}: Den Watcher'lar",
	-- plural, as words: Winterfall Den Watchers = {npc:7440} Winterfall Den Watcher · Winterfall Shamans = {npc:7439} Winterfall Shaman
	["Work the Winterfall Den Watchers (55-56) along the western edge of the hot springs camp now that you are 54+, staying clear of the higher-level Winterfall Shamans further east."] = "Artık 54+ olduğun için, daha doğudaki yüksek seviyeli Winterfall Shaman'lardan uzakta, kaplıca kampının batı kenarı boyunca Winterfall Den Watcher'ları (55-56) öldür.",

	-- Step 39: Donova Snowden: Winterfall
	-- {npc:9298} Donova Snowden
	["{npc:9298}: Winterfall"] = "{npc:9298}: Winterfall",

	-- Step 40: Return to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Return to {zone:1454}"] = "{zone:1454}'a dön",
	-- {zone:1454} Orgrimmar · {area:1237} Valormok · {area:2255} Everlook · {area:1997} Bloodvenom Post
	["Hearth back to {zone:1454} (bound at the start of this guide), or fly to {zone:1454} from {area:1237}, {area:2255} or {area:1997} if your Hearthstone is cooling down."] = "Hearthstone ile {zone:1454}'a dön (bu rehberin başında bağlandı) ya da Hearthstone'un bekleme süresindeyse {area:1237}, {area:2255} ya da {area:1997}'tan {zone:1454}'a uç.",

	-- Step 41: Belgrom Rockmaul: Return to Orgrimmar
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:4485}: Return to {zone:1454}"] = "{npc:4485}: {zone:1454}'a dönüş",
	-- {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor · {object:3202} Grom'gol
	["Turn in {quest:91531} to {npc:4485} in the {object:172958} before taking the {object:3202} zeppelin."] = "{object:3202} zeplinine binmeden önce {quest:91531} görevini {object:172958}'daki {npc:4485}'a teslim et.",

	-- Step 42: Into Durotar
	-- {zone:1411} Durotar
	["Into {zone:1411}"] = "{zone:1411} bölgesine",

	-- Step 43: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "{object:3202}'a zeplin",

	-- Step 44: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "{area:340}'a uç",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202} uçuş ustası",

	-- Step 45: Kargath
	-- {area:340} Kargath · {zone:1418} Badlands · {npc:9082} Thal'trak Proudtusk · {npc:9079} Hierophant Theodora Mulvadania · {quest:4061} The Rise of the Machines · {zone:1428} Burning Steppes
	["{area:340} is built into the cliffs on the {zone:1418}' west edge. Take {npc:9082}'s quest and {npc:9079}'s {quest:4061} for {zone:1428}."] = "{area:340}, {zone:1418}'in batı kenarındaki kayalıklara kurulmuştur. {npc:9082}'un görevini ve {zone:1428} için {npc:9079}'nın {quest:4061} görevini al.",
	-- {npc:9079} Hierophant Theodora Mulvadania · {zone:1428} Burning Steppes
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["{npc:9079}: War Reavers in {zone:1428}"] = "{npc:9079}: {zone:1428}'teki War Reaver'lar",

	-- Step 46: Kargath's poster
	-- {area:340} Kargath
	["{area:340}'s poster"] = "{area:340} afişi",
	-- {area:1584} Blackrock Depths · {area:254} Blackrock Mountain · {area:340} Kargath
	["For your {area:1584} run, next, on the way through {area:254}: the WANTED poster in {area:340} wants the Anvilrage dwarves inside thinned out."] = "Sıradaki {area:1584} turun için, {area:254} içinden geçerken: {area:340}'taki WANTED afişi, içerideki Anvilrage Dwarf'larının sayısını azaltmanı istiyor.",

	-- Step 47: Thunderheart
	-- {npc:9084} Thunderheart · {area:340} Kargath · {npc:9079} Hierophant Theodora Mulvadania · {quest:3906} Disharmony of Flame · {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths · {area:254} Blackrock Mountain
	["{npc:9084} stands in {area:340} beside the {npc:9079}. His {quest:3906} is {npc:9026} (52, elite), at the {area:1584} portal inside {area:254}, on the way through the mountain: a fight for a group."] = "{npc:9084}, {area:340}'ta {npc:9079}'nın yanındadır. {quest:3906} görevinin hedefi {npc:9026}'dur (52, elit); {area:254}'in içindeki {area:1584} portalında, dağdan geçerken yolunun üzerindedir: grup dövüşüdür.",

	-- Step 48: Into the Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into the {zone:1427}"] = "{zone:1427} bölgesine",
	-- {area:340} Kargath · {zone:1427} Searing Gorge · {npc:8479} Velarok Windblade
	["Take the pass out of {area:340}'s west side into the {zone:1427} and ride west toward {npc:8479} and the western ridge."] = "{area:340}'ın batı tarafındaki geçitten {zone:1427}'a çık ve batıya, {npc:8479}'e ve batı sırtına doğru git.",

	-- Step 50: The Flame's Casing
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["Work the Twilight Fire Guards (48-49) and Geomancers (49-50) at the north-eastern edge of the Twilight camps, well under you now and clear of the higher-level Flamebringer elites further west."] = "Twilight kamplarının kuzeydoğu kenarında, artık senin epey altında olan ve daha batıdaki yüksek seviyeli Flamebringer elitlerinden uzaktaki Twilight Fire Guard (48-49) ve Geomancer'ları (49-50) öldür.",

	-- Step 51: Weathered Etching
	-- {object:441061} Weathered Etching · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["On the western ridge past the Twilight camp, check the {object:441061} for {npc:7506} in the {zone:1419}, visited right after {zone:1428}."] = "Twilight kampını geçince batı sırtında, {zone:1428}'ten hemen sonra ziyaret edilen {zone:1419}'taki {npc:7506} için {object:441061}'e bak.",

	-- Step 53: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "{npc:8479}'in hikâyesini bir kez daha dinle.",

	-- Step 54: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453}, {npc:8479}'in ayaklarının dibinde, yerde duruyor; {quest:3462} ise hemen yanında.",

	-- Step 55: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Sentry Braziers",

	-- Step 56: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade
	["Back north to {npc:8509} beside {npc:8479}."] = "Kuzeye, {npc:8479}'in yanındaki {npc:8509}'e dön.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "{object:149502} içinde bir {item:10575} var: {zone:1428} bölgesindeki {npc:9459} için sakla",

	-- Step 57: Into Blackrock Mountain
	-- {area:254} Blackrock Mountain
	["Into {area:254}"] = "{area:254} içine",
	-- {area:254} Blackrock Mountain
	["Ride south across the gorge to the long bridge into {area:254}. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals."] = "Kanyonu güneye geçerek {area:254}'a açılan uzun köprüye git. İçeride zincirli geçitleri takip ederek aşağı in ve güney çıkışından çık; zindan portallarına giden yollardan uzak dur.",
	-- {area:254} Blackrock Mountain
	["Bridge into {area:254}"] = "{area:254}'a açılan köprü",

	-- Step 58: Overmaster Pyron
	-- {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths
	["With your group: {npc:9026} (52, elite) guards the way to the {area:1584} portal, down the walkways inside the mountain."] = "Grubunla: {npc:9026} (52, elit), dağın içinde geçitlerden aşağıda, {area:1584} portalına giden yolu koruyor.",

	-- Step 59: Blackrock Depths
	-- {area:1584} Blackrock Depths · {zone:1428} Burning Steppes
	["{area:1584} is a dungeon for a group of five from about level 48, the biggest in the mountain: its Anvilrage dwarves are this quest's, and you need not go further in than they are. Its portal is deep inside the mountain, down the chain walkways from the bridge.\nInside: the Anvilrage Guardsmen, Wardens and Footmen. Then back out of the portal and on through the mountain's southern exit to the {zone:1428}."] = "{area:1584}, yaklaşık 48. seviyeden itibaren beş kişilik grup için bir zindan, dağdaki en büyüğü: bu görev oradaki Anvilrage Dwarf'larını istiyor ve onların bulunduğu yerden daha içeri girmen gerekmiyor. Portalı dağın derinliklerinde, köprüden zincirli geçitlerle aşağıda.\nİçeride: Anvilrage Guardsman, Warden ve Footman'lar. Sonra portaldan geri çık ve dağın güney çıkışından {zone:1428} bölgesine devam et.",
	-- {quest:4081} KILL ON SIGHT: Dark Iron Dwarves
	["{quest:4081}: the Anvilrage dwarves, inside"] = "{quest:4081}: içerideki Anvilrage Dwarf'ları",

	-- Step 60: Flame Crest
	-- {area:252} Blackrock Stronghold · {area:251} Flame Crest
	["The mountain lets you out beside {area:252}, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at {area:251}."] = "Dağdan, 55-57 seviye Orc'larla dolu {area:252}'un yanında çıkarsın. Kuzey uçurumları boyunca yolu doğuya, {area:251}'teki Horde kampına kadar takip et.",

	-- Step 61: Sha'ni Proudtusk
	-- {quest:3821} Dreadmaul Rock · {npc:9136} Sha'ni Proudtusk
	["Follow the cliffs south to {quest:3821}, the Firegut ogres' hill. {npc:9136}'s remains lie at its foot."] = "Uçurumları güneye doğru takip ederek Firegut ogre'larının tepesi {quest:3821}'a git. {npc:9136}'ın kalıntıları eteğinde yatıyor.",

	-- Step 62: Krom'Grul
	-- {quest:3822} Krom'Grul · {quest:3821} Dreadmaul Rock
	["{quest:3822} (54) walks the caves and mine tunnels of {quest:3821}, not the hill above them: enter through the north-east cave mouth (82.7, 38.9) or the south-west mouth (75.5, 48.0), which lead into the same tunnels. If he isn't home, clear the ogres around the entrances until he comes back."] = "{quest:3822} (54), {quest:3821}'un üstündeki tepede değil, mağaralarında ve maden tünellerinde yürür: aynı tünellere çıkan kuzeydoğu (82.7, 38.9) ya da güneybatı (75.5, 48.0) mağara ağzından gir. Yerinde değilse o dönene kadar girişlerin çevresindeki ogreleri temizle.",
	-- {quest:3821} Dreadmaul Rock
	["{quest:3821} cave"] = "{quest:3821} mağarası",

	-- Step 63: Cyrus Therepentous
	-- {quest:3821} Dreadmaul Rock · {zone:1428} Burning Steppes · {npc:9459} Cyrus Therepentous · {object:149502} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	["Ride north-east from {quest:3821} to the small cave in the far east of the {zone:1428}. Slip inside {npc:9459}'s cave, open the {object:149502} from the {zone:1427} for its {item:10575}, and tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "{quest:3821}'tan kuzeydoğuya, {zone:1428}'in uzak doğusundaki küçük mağaraya git. {npc:9459}'un mağarasına sız, {item:10575} için {zone:1427}'dan aldığın {object:149502}'ı aç ve {npc:9459}'a yaptıklarının kanıtını getirdiğini söyle: dövüşülecek drake yok.\nDikkat: Volchan (60, nadir bir ateş elementali) {npc:9459}'un mağarasının çevresindeki tepelerde dolaşır: oralardaysa geçmesini bekle.",
	-- {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous
	["{item:10575}, from the hoard inside {npc:9459}'s cave"] = "{item:10575}, {npc:9459}'un mağarasının içindeki hazineden",
	-- {npc:9459} Cyrus Therepentous · {area:1584} Blackrock Depths
	["{npc:9459}' next errand is in {area:1584}: leave it."] = "{npc:9459}'ın sonraki işi {area:1584} içinde: bırak.",

	-- Step 64: Black Broodlings
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["Black Broodlings"] = "Black Broodling'ler",
	-- {npc:7047} Black Broodling · {npc:10267} Tinkee Steamboil · {npc:7040} Black Dragonspawn · {npc:7044} Black Drake
	["Bring each {npc:7047} low before capturing its essence with {npc:10267}'s device.\nCareful: Volchan roams the eastern hills. Let him pass and pull broodlings away from the elite {npc:7040} and {npc:7044}."] = "{npc:10267}'un cihazıyla özünü yakalamadan önce her {npc:7047}'in canını iyice azalt.\nDikkat: Volchan doğu tepelerinde dolaşır. Geçmesini bekle ve broodling'leri elit {npc:7040} ve {npc:7044}'ten uzağa çek.",

	-- Step 65: War Reavers
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["War Reavers"] = "War Reaver'lar",
	-- {area:250} Ruins of Thaurissan · {npc:8978} Thauris Balgarr
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["Hunt War Reavers on the flats east of the {area:250}.\nCareful: watch for {npc:8978} near the ruins. Give him room when pulling a reaver."] = "{area:250}'ın doğusundaki düzlüklerde War Reaver'ları avla.\nDikkat: harabelerin yakınındaki {npc:8978}'a dikkat et. Bir reaver çekerken ona mesafe bırak.",

	-- Step 66: Tablet of the Seven
	-- {area:250} Ruins of Thaurissan · {quest:4296} Tablet of the Seven
	["Ride west into the {area:250} for the {quest:4296}."] = "{quest:4296} için batıya, {area:250}'a gir.",

	-- Step 67: Flame Crest
	-- {area:251} Flame Crest
	["Back north-east to {area:251}."] = "Kuzeydoğuya, {area:251}'e geri dön.",
	-- {npc:10267} Tinkee Steamboil · {quest:4808} Felnok Steelspring · {area:2255} Everlook
	["{npc:10267}: {quest:4808} in {area:2255}, turned in on 50-60/05's {area:2255} stop"] = "{npc:10267}: {area:2255}'taki {quest:4808}, 50-60/05'in {area:2255} durağında teslim edilir",

	-- Step 70: Hierophant Theodora Mulvadania
	-- {npc:9079} Hierophant Theodora Mulvadania · {npc:2921} Lotwil Veriatus
	["{npc:9079}: quick delivery east to {npc:2921}"] = "{npc:9079}: doğudaki {npc:2921}'a kısa teslimat",

	-- Step 71: Lotwil Veriatus
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus
	["Quick ride east from {area:340} to {npc:2921}'s camp, then ride back to the {area:340} flight master."] = "{area:340}'tan doğuya, {npc:2921}'un kampına kısaca git, sonra {area:340} uçuş ustasına geri dön.",

	-- Step 73: Warlord Goretooth
	-- {area:1584} Blackrock Depths · {npc:9077} Warlord Goretooth · {area:340} Kargath
	["The Anvilrage dwarves of your {area:1584} run: {npc:9077}, in {area:340}."] = "{area:1584} turundaki Anvilrage Dwarf'ları: {area:340}'ta {npc:9077}.",

	-- Step 74: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "{area:75}'a uç",
	-- {area:340} Kargath
	["{area:340} flight master"] = "{area:340} uçuş ustası",

	-- Step 75: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "{area:75}'a",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: take the {object:3202} flight and ride east through {zone:1431} and {zone:1430}. Learn {area:75}'s flight path when you arrive."] = "Henüz {area:75} uçuş noktan yok mu? {object:3202} uçuşuna bin ve {zone:1431} ile {zone:1430} üzerinden doğuya git. Varınca {area:75} uçuş noktasını öğren.",

	-- Step 76: Fel'zerul
	["On the top floor"] = "En üst katta",

	-- Step 77: Fallen Hero of the Horde
	-- {zone:1419} Blasted Lands
	["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "Hayalet ork, bataklığın {zone:1419} bölgesine açılan kanyonla birleştiği yerde, yolun kenarında duruyor. Hikâyesini dinle.",

	-- Step 79: Fallen Hero of the Horde
	-- {npc:7623} Dispatch Commander Ruag · {area:75} Stonard
	["for {npc:7623} in {area:75}"] = "{area:75}'daki {npc:7623} için",

	-- Step 80: Stonard
	-- {area:75} Stonard · {npc:7643} Bengor · {quest:2623} The Swamp Talker
	["Ride back east to {area:75}: Ruag and {npc:7643} open {quest:2623} (level 50, non-elite) in the south-eastern swamp."] = "Doğuya, {area:75}'a geri dön: Ruag ve {npc:7643}, güneydoğu bataklığındaki {quest:2623} görevini (seviye 50, elit değil) açar.",

	-- Step 81: The Swamp Talker
	-- {npc:950} Swamp Talker · {item:8463} Warchief's Orders
	["Ride south-east into the swamp to find {npc:950} (level 50, non-elite) and take back the {item:8463}."] = "{npc:950}'ı (seviye 50, elit değil) bulmak ve {item:8463}'ı geri almak için güneydoğuya, bataklığa git.",

	-- Step 82: Fallen Hero of the Horde
	-- {npc:10996} Fallen Hero · {zone:1419} Blasted Lands
	["Ride back west to the {npc:10996} by the {zone:1419} canyon and hear the rest of his tale."] = "Batıya, {zone:1419} kanyonunun yanındaki {npc:10996}'ya geri dön ve hikâyesinin kalanını dinle.",

	-- Step 83: Bloodmage Lynnore
	-- {zone:1419} Blasted Lands · {npc:7506} Bloodmage Lynnore
	["Ride south through the canyon into the {zone:1419}: {npc:7506} stands by the road just inside."] = "Kanyondan güneye, {zone:1419}'a gir: {npc:7506}, girişin hemen içinde, yolun yanındadır.",
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "{quest:81917}: doğu kampındaki Shadowsworn tarikatçıları",

	-- Step 85: The bloodmages
	["The bloodmages"] = "Bloodmage'ler",
	-- {npc:7505} Bloodmage Drazial · {npc:7506} Bloodmage Lynnore
	["Take the five beast-part quests from {npc:7505} and {npc:7506}: at 54-55+ every beast here is at or below your level."] = "{npc:7505} ve {npc:7506}'dan beş hayvan parçası görevini al: 54-55+ seviyede buradaki her hayvan senin seviyende ya da altındadır.",

	-- Step 86: Serpent's Coil: kill these as you meet them
	-- {area:1440} Serpent's Coil
	["{area:1440}: kill these as you meet them"] = "{area:1440}: karşına çıktıkça bunları öldür",
	-- {zone:1419} Blasted Lands · {area:1440} Serpent's Coil
	["Work the basilisks and vultures in the northern {zone:1419} around {area:1440}."] = "Kuzey {zone:1419}'ta, {area:1440} çevresindeki basiliskleri ve akbabaları öldür.",

	-- Step 87: Blasted Lands: Ashmane Boars
	-- {zone:1419} Blasted Lands
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar
	["{zone:1419}: Ashmane Boars"] = "{zone:1419}: Ashmane Boar'lar",
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar · Blasted Boar Lungs = {item:8392} Blasted Boar Lung · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Ashmane Boars for Blasted Boar Lungs.\nCareful: watch for Grunter, Spiteflayer and the level 60 Snickerfang Matriarchs."] = "Blasted Boar Lung için Ashmane Boar'ları avla.\nDikkat: Grunter'a, Spiteflayer'a ve 60. seviye Snickerfang Matriarch'lara dikkat et.",

	-- Step 88: Shadowsworn Cultists: Chains That Bind
	-- {quest:81917} Chains That Bind
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["Shadowsworn Cultists: {quest:81917}"] = "Shadowsworn Cultist'ler: {quest:81917}",
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist · Ashmane Boars = {npc:5992} Ashmane Boar
	["The Shadowsworn Cultists, Thugs and Adepts (51-53) camp in the eastern hills south of the Ashmane Boars."] = "Shadowsworn Cultist, Thug ve Adept'ler (51-53) Ashmane Boar'ların güneyindeki doğu tepelerinde kamp kurmuş.",

	-- Step 89: Blasted Lands: Scorpok Stingers
	-- {zone:1419} Blasted Lands
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger
	["{zone:1419}: Scorpok Stingers"] = "{zone:1419}: Scorpok Stinger'lar",
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Scorpok Stingers on the flats.\nCareful: watch for level 60 Snickerfang Matriarchs."] = "Düzlüklerde Scorpok Stinger'ları avla.\nDikkat: 60. seviye Snickerfang Matriarch'lara dikkat et.",

	-- Step 90: Blasted Lands: Snickerfang Hyenas
	-- {zone:1419} Blasted Lands
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena
	["{zone:1419}: Snickerfang Hyenas"] = "{zone:1419}: Snickerfang Hyena'lar",
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Snickerfang Hyenas on the flats.\nCareful: check for level 60 Snickerfang Matriarchs before pulling."] = "Düzlüklerde Snickerfang Hyena'ları avla.\nDikkat: çekmeden önce 60. seviye Snickerfang Matriarch var mı diye bak.",

	-- Step 92: Bloodmage Lynnore: Chains That Bind hand-in
	-- {npc:7506} Bloodmage Lynnore · {quest:81917} Chains That Bind
	["{npc:7506}: {quest:81917} hand-in"] = "{npc:7506}: {quest:81917} teslimi",

	-- Step 93: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}'ye uç",
	-- {area:75} Stonard
	["{area:75} flight master"] = "{area:75} uçuş ustası",

	-- Step 94: Harbinger Balthazad
	-- {npc:10879} Harbinger Balthazad · {object:36078} Trade Quarter
	["{npc:10879}, the {object:36078}, beside the bat master"] = "{npc:10879}, {object:36078}, yarasa ustasının yanında",

	-- Step 95: Genavie Callow
	-- {quest:1164} To Steal From Thieves · {npc:4486} Genavie Callow
	["Only if you still carry {quest:1164} from Arathi: {npc:4486} stands beside the flight master."] = "Yalnızca Arathi'den {quest:1164} görevi hâlâ üzerindeyse: {npc:4486}, uçuş ustasının yanındadır.",

	-- Step 96: Oran Snakewrithe
	-- {quest:2782} Rin'ji's Secret · {zone:1425} Hinterlands · {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter
	["Only if you still carry {quest:2782} from the {zone:1425}: {npc:7825} stands in the {object:36082}."] = "Yalnızca {zone:1425}'tan {quest:2782} görevi hâlâ üzerindeyse: {npc:7825}, {object:36082}'dadır.",

	-- Step 97: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter · {zone:1425} Hinterlands
	["{npc:7825}, {object:36082} (Highvale objectives in the {zone:1425} guide)"] = "{npc:7825}, {object:36082} ({zone:1425} rehberindeki Highvale hedefleri)",

	-- Step 98: Apothecary Zinge
	-- {quest:864} Return to Apothecary Zinge
	["Only if you carry {quest:864} from Tanaris Field Sampling."] = "Yalnızca Tanaris Field Sampling'den gelen {quest:864} görevi üzerindeyse.",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, the Apothecarium"] = "{npc:5204}, Apothecarium",

	-- Step 99: Chemist Cuely
	-- {quest:3568} Seeping Corruption · {npc:8390} Chemist Cuely · {npc:8393} Thersa Windsong
	["Turn in {quest:3568} to {npc:8390} in the Apothecarium and hand the follow-up right beside him to {npc:8393}."] = "{quest:3568} görevini Apothecarium'daki {npc:8390}'ye teslim et ve devam görevini hemen yanındaki {npc:8393}'a ver.",
	-- {npc:8390} Chemist Cuely
	["{npc:8390}, the Apothecarium"] = "{npc:8390}, Apothecarium",

	-- Step 100: Thersa Windsong
	-- {npc:8393} Thersa Windsong
	["{npc:8393}, beside him"] = "Onun yanında {npc:8393}",

	-- Step 101: Andron Gant
	-- {npc:6522} Andron Gant · {object:36126} Royal Quarter · {npc:8587} Jediga · {zone:1447} Azshara · {area:1237} Valormok
	["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}: take his payment back to {npc:8587} in {zone:1447} (turned in on 50-60/05's {area:1237} stop)."] = "{npc:6522}, {object:36126}'a giderken Apothecarium'un hemen dışındadır: ödemesini {zone:1447}'daki {npc:8587}'ya geri götür (50-60/05'in {area:1237} durağında teslim edilir).",

	-- Step 102: Andron Gant: Payment
	-- {npc:6522} Andron Gant
	["{npc:6522}: Payment"] = "{npc:6522}: Ödeme",

	-- Step 103: Chemist Fuely
	-- {zone:1448} Felwood · {object:174848} Testing Equipment · {npc:10136} Chemist Fuely
	-- plural, as words: Un'Goro Slime Samples = {item:12235} Un'Goro Slime Sample · Corrupted Felwood Samples = {item:12234} Corrupted Felwood Sample · Pure Un'Goro Samples = {item:12236} Pure Un'Goro Sample
	["Inside the Apothecarium: test your {zone:1448} and Un'Goro Slime Samples at the {object:174848} right beside {npc:10136} for five Corrupted Felwood Samples and five Pure Un'Goro Samples, then turn both quests in."] = "Apothecarium'un içinde: beş Corrupted Felwood Sample ve beş Pure Un'Goro Sample için {zone:1448} ve Un'Goro Slime Sample'larını {npc:10136}'nin hemen yanındaki {object:174848}'ta sına, sonra iki görevi de teslim et.",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze"] = "{npc:10136}: ... and a Batch of Ooze",

	-- Step 104: The Undercity
	-- {object:36126} Royal Quarter
	["Lady Sylvanas holds the {object:36126}."] = "Lady Sylvanas {object:36126}'da.",

	-- Step 105: The Undercity: training
	-- {object:1661} The Undercity
	["{object:1661}: training"] = "{object:1661}: eğitim",

	-- Step 107: The Bulwark
	-- {zone:1458} Undercity · {zone:1420} Tirisfal Glades · {area:152} The Bulwark
	["Leave the {zone:1458} and ride east along the road through {zone:1420} to the {area:152}, the Forsaken fort on the border."] = "{zone:1458}'den çık ve yol boyunca doğuya, {zone:1420} üzerinden sınırdaki Forsaken kalesi {area:152}'a git.",
	-- {quest:5405} Argent Dawn Commission
	["Equip the {quest:5405}: Scourgestones only drop while you wear it."] = "{quest:5405}'ı kuşan: Scourgestone'lar sadece onu takarken düşer.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries · {quest:5096} Scarlet Diversions
	["{item:12814}, from the {object:176092} next to Derrington: {quest:5096}, done on the way back"] = "{item:12814}, Derrington'ın yanındaki {object:176092}'den: {quest:5096}, dönüş yolunda yapılır",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: the termites are in {area:2627}, on the next guide"] = "{npc:11615}: termitler bir sonraki rehberde, {area:2627}'de",

	-- Step 108: Scarlet forward camp
	["Scarlet forward camp"] = "Scarlet ileri kampı",
	["The Scarlets around the tents reach level 54, and the Invokers are casters."] = "Çadırların çevresindeki Scarlet'ler 54. seviyeye kadar çıkar; Invoker'lar büyü yapan yaratıklardır (caster).",

	-- Step 109: Janice Felstone
	-- {npc:10778} Janice Felstone
	["Back a few steps west to Felstone Farm, the first farm along the road; {npc:10778} waits in the house."] = "Birkaç adım batıya, yol boyunca ilk çiftlik olan Felstone Farm'a dön; {npc:10778} evde bekliyor.",
	["Upstairs"] = "Üst kat",
	-- {object:175894} Janice's Parcel
	["{object:175894}, beside the house; inside"] = "{object:175894}, evin yanında; içeride",

	-- Step 110: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["Ride east past {area:200} to the {area:202}: {npc:10739} camps inside the farmhouse."] = "{area:200}'ı geçip doğuya, {area:202}'a git: {npc:10739} çiftlik evinin içinde kamp kurmuş.",
	["Inside"] = "İçeride",

	-- Step 111: Diseased Wolves
	["Diseased Wolves"] = "Diseased Wolves",
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt
	["The wolves roam the fields between Andorhal, {area:200} and the {area:202}."] = "Kurtlar Andorhal, {area:200} ve {area:202} arasındaki tarlalarda dolaşır.",

	-- Step 112: Mulgris Deepriver
	["His next hunt, the Diseased Grizzlies (55-56), runs in the next guide."] = "Sonraki avı olan Diseased Grizzly'ler (55-56) sonraki rehberdedir.",

	-- Step 113: The Bulwark
	-- {area:152} The Bulwark · {quest:5096} Scarlet Diversions
	["Ride west back to the {area:152} to turn in {quest:5096} and pick up the watchtowers and first cauldron."] = "{quest:5096} görevini teslim etmek ve gözetleme kuleleriyle ilk kazanı almak için batıya, {area:152}'a geri dön.",

	-- Step 114: Royal Quarter
	-- {zone:1458} Undercity · {object:175894} Janice's Parcel · {npc:10781} Royal Overseer Bauhaus · {object:36078} Trade Quarter · {npc:8403} Jeremiah Payson
	["Short ride west to the {zone:1458} for {object:175894}: {npc:10781} stands in the {object:36078}, beside the guild and tabard registrars near the bank, and {npc:8403} stands nearby."] = "{object:175894} için batıya, {zone:1458}'ye kısa bir yolculuk: {npc:10781}, {object:36078}'da, bankanın yakınındaki lonca ve tabard kayıtçılarının yanındadır; {npc:8403} de yakındadır.",
	-- {npc:8403} Jeremiah Payson
	["{npc:8403}, nearby"] = "Yakında {npc:8403}",
	-- {quest:79095} The Apothecary's Metaphysical Primer · {area:159} Brill
	-- plural, as words: Library Books = {object:386759} Library Book
	["Only with {quest:79095} from {area:159}'s alchemy shop in your bags (the Library Books guide)"] = "Sadece çantanda {area:159} kasabasındaki Alchemy dükkânından alınmış {quest:79095} varsa (Kütüphane kitapları rehberi)",

	-- Step 115: Felstone Field
	-- {area:152} The Bulwark · {npc:11075} Cauldron Lord Bilemaw
	["Ride back east past the {area:152} to Felstone Farm. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "{area:152}'ı geçip doğuya, Felstone Farm'a dön. Tarladaki kazanı {npc:11075} korur. Dikkat: yanında genellikle bir iki undead dövüşür ve kazanı kullandıktan sonra başka cauldron lord'lar saldırabilir.",

	-- Step 117: Good Luck Other-Half-Charm
	-- {item:12722} Good Luck Other-Half-Charm · {npc:10778} Janice Felstone
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["Jabbering Ghouls on Felstone Farm carry the {item:12722}. {npc:10778} is upstairs."] = "Felstone Farm'daki Jabbering Ghoul'lar {item:12722} taşır. {npc:10778} üst katta.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Cleansed Water, {zone:1448} bölgesindeki {area:2479}'ye gider: sonrası için elinde tut.",
	-- ["Fly to {area:392}"] = "{area:392}'e uç",
	-- ["Fly to {zone:1454} and train."] = "{zone:1454}'a uç ve eğitim al.",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "Tünelin {zone:1452} çıkışından güneye, {area:2246}'e git.",
	-- ["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Liv'in atölyesi {area:392} rıhtımının kuzey ucunda; {object:149036} içeride duruyor.",
	-- ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop, after {zone:2482}."] = "Sadece {quest:4494} henüz yapılmadıysa: {npc:7010} Drag'de çalışıyor. Pestlezugg onu {zone:2482}'dan sonra, {zone:1451} rehberinin ilk durağında {area:976} kasabasında teslim alır.",
	-- ["Ride east out of the {zone:1458} along the road; the {area:152} guards the way into the {zone:1422}."] = "{zone:1458}'den yol boyunca doğuya çık; {area:152}, {zone:1422} bölgesine giden yolu korur.",
	-- ["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",
	-- ["{area:2255} flight master"] = "{area:2255} uçuş ustası",
	-- ["{area:392} flight master"] = "{area:392} uçuş ustası",
	-- ["{area:392}, {zone:1454} and the {zone:1458}, then into the Plaguelands."] = "{area:392}, {zone:1454} ve {zone:1458}, ardından Plaguelands'e.",
	-- ["{item:12771}: about one Winterfall furbolg in ten carries one; keep killing them until it drops"] = "{item:12771}: yaklaşık her on Winterfall furbolg'undan biri taşır; düşene kadar öldürmeye devam et",
	-- ["{npc:10778}'s farm is the first one east of the {area:152}. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "{npc:10778}'un çiftliği {area:152}'ın doğusundaki ilk çiftlik. Tarladaki kazanı {npc:11075} korur. Dikkat: genelde bir iki undead onunla birlikte dövüşür ve kazanı kullandıktan sonra başka Cauldron Lord'lar da saldırabilir.",
	-- ["{npc:10781} keeps the census in the {object:36078}, beside the guild and tabard registrars near the bank."] = "Nüfus sayımıyla {object:36078}'da, bankanın yakınındaki lonca ve tabard kayıt görevlilerinin yanında duran {npc:10781} ilgilenir.",
	-- ["{npc:15188}, {object:172982}: keep it for {zone:1451}"] = "{npc:15188}, {object:172982}: {zone:1451} için elinde tut",
	-- ["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901}, {area:392}'in hemen güneyindeki kıyıda, su kenarında kamp kurmuş.",
	-- ["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}."] = "{npc:6522}, {object:36126}'a giden yolda, Apothecarium'un hemen dışında duruyor.",
	-- ["{npc:7825} stands in the {object:36082}."] = "{npc:7825} {object:36082}'da duruyor.",
	-- ["{npc:8390} and {npc:8393} work in the Apothecarium."] = "{npc:8390} ve {npc:8393} Apothecarium'da çalışıyor.",
	-- ["{npc:8390} works in the Apothecarium."] = "{npc:8390} Apothecarium'da çalışıyor.",
	-- ["{quest:5050} goes back to {npc:10778} in the {zone:1422}: keep it."] = "{quest:5050}, {zone:1422} bölgesindeki {npc:10778}'a geri gider: elinde tut.",
}
