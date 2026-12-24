-- Turkish (trTR): the guide forever/collectibles/mounts/horde/paladin-charger (forever/collectibles/mounts/horde/paladin-charger.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Paladin Charger (Forsaken)"] = "Paladin Charger (Forsaken)",
	["Your epic mount at 60, summoned at will: the faster step up from the Warhorse."] = "60. seviyede istediğin zaman çağırabildiğin Epic bineğin: Warhorse'tan sonraki daha hızlı basamak.",

	-- Step 1: A Worthy Endeavor
	-- {npc:260093} Garen Largo · {zone:1458} Undercity · {npc:246378} Danitha Morr · {area:16602} Bandarion Keep · {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {npc:246349} Breton Samuels · {spell:1296534} Summon Forsaken Charger · {area:2279} Stratholme · {area:2057} Scholomance · {item:14047} Runecloth · {item:8836} Arthas' Tears
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["At 60 {npc:260093} in the {zone:1458} sends you to {npc:246378} at {area:16602} ({npc:246344} in {zone:1456} and {npc:246349} at {area:16602} offer this hand-off too). The {spell:1296534} chain is long: {area:2279}, Dire Maul West and {area:2057} with a group of five, 350 gold in donations, and materials worth several hundred more (6 Arcanite Bars, 40 {item:14047}, 10 {item:8836}, two diamonds). Start saving early."] = "60. seviyede {zone:1458}'deki {npc:260093}, seni {area:16602}'deki {npc:246378}'a gönderir ({zone:1456}'taki {npc:246344} ile {area:16602}'deki {npc:246349} de bu yönlendirmeyi sunar). {spell:1296534} zinciri uzundur: beş kişilik grupla {area:2279}, Dire Maul West ve {area:2057}, 350 altın bağış ve birkaç yüz altın daha tutan malzemeler (6 Arcanite Bar, 40 {item:14047}, 10 {item:8836}, iki elmas). Erkenden biriktirmeye başla.",

	-- Step 2: Danitha Morr
	-- {area:16602} Bandarion Keep · {zone:1420} Tirisfal Glades · {area:156} Solliden Farmstead · {npc:246378} Danitha Morr
	["{area:16602} stands on the bluffs in western {zone:1420}, north-west of the {area:156}. {npc:246378} stands upstairs inside the keep."] = "{area:16602}, batı {zone:1420}'te, {area:156}'ın kuzeybatısındaki kayalıklardadır. {npc:246378} kalenin içinde, üst kattadır.",

	-- Step 3: High Priest Zayus
	["High Priest Zayus"] = "High Priest Zayus",
	-- {object:172961} Valley of Spirits · {zone:1454} Orgrimmar
	["High Priest Zayus stands in the {object:172961} in {zone:1454}. He hands over his censer for a donation of 150 gold, taken at the hand-in. Keep the censer."] = "High Priest Zayus, {zone:1454}'daki {object:172961}'tedir. Teslimde alınan 150 altın bağış karşılığında tütsülüğünü verir. Tütsülüğü sakla.",
	-- {npc:5994} Zayus
	["{npc:5994}: 150 gold"] = "{npc:5994}: 150 altın",

	-- Step 4: Back to Danitha Morr
	-- {npc:246378} Danitha Morr
	["Back to {npc:246378}"] = "{npc:246378}'a dön",
	-- {npc:246378} Danitha Morr · {item:18752} Exorcism Censer · {area:2627} Terrordale
	["{npc:246378} blesses the censer into the {item:18752} for {area:2627}."] = "{npc:246378}, tütsülüğü kutsayarak {area:2627} için {item:18752}'a dönüştürür.",

	-- Step 5: Exorcising Terrordale
	-- {area:2627} Terrordale · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {object:179747} Terrordale Haunting Spirit · {item:18752} Exorcism Censer · {spell:7713} Wailing Dead · {spell:2878} Turn Undead
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) when activating the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and cast {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627}, {zone:1423}'in uzak kuzeybatısında, {area:2279} kapılarının batısındadır. {item:18752}'ı çalıştırırken yerdeki yeşil parlayan bir lekenin içinde dur (bir {object:179747}; bazıları yıkık evlerin içindedir): en çok üç Terrordale Spirit (seviye 59-60) yükselip saldırır. {spell:7713} büyüleri tüm özelliklerini %30 düşürür: onlarla tek tek dövüş ve {spell:2878} kullan. Lekeler çabuk geri gelir; birkaç paladin yan yana çalışabilir.",
	-- {item:18752} Exorcism Censer
	["{item:18752}, inside a green patch"] = "{item:18752}, yeşil bir lekenin içinde",
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["Terrordale Spirits x25"] = "Terrordale Spirit x25",

	-- Step 6: Danitha Morr: Ott of Tarren Mill
	-- {npc:246378} Danitha Morr · {npc:3539} Ott · {area:272} Tarren Mill
	["{npc:246378} takes the censer back and sends you to {npc:3539} in {area:272}."] = "{npc:246378} tütsülüğü geri alır ve seni {area:272}'deki {npc:3539}'a gönderir.",

	-- Step 7: Ott
	-- {npc:3539} Ott · {area:272} Tarren Mill · {zone:1424} Hillsbrad Foothills · {item:18753} Arcanite Barding
	["{npc:3539} works in {area:272} in northern {zone:1424}. He forges the {item:18753} from your materials and 150 gold."] = "{npc:3539}, kuzey {zone:1424}'daki {area:272}'de çalışır. Malzemelerinden ve 150 altından {item:18753}'i döver.",

	-- Step 8: Ott's materials
	-- {npc:3539} Ott
	["{npc:3539}'s materials"] = "{npc:3539}'un malzemeleri",
	-- {item:14047} Runecloth · {area:2255} Everlook · {area:2577} Dire Maul · {item:8836} Arthas' Tears · {skill:182} Herbalism · {item:12360} Arcanite Bar · {item:12359} Thorium Bar · {item:12363} Arcane Crystal
	["{item:14047} drops from humanoids of level 50 and up ({area:2255}'s Bruisers, the Scarlet Crusade in the Plaguelands, the {area:2577} ogres). {item:8836} is a Plaguelands herb ({skill:182} 220). An {item:12360} is an alchemist's transmute from a {item:12359} and an {item:12363}, once every two days per alchemist: ask a guild alchemist early, or buy the bars. The Auction House sells all three."] = "{item:14047}, 50 ve üstü seviyedeki insansılardan düşer ({area:2255} Bruiser'ları, Plaguelands'deki Scarlet Crusade, {area:2577} ogreleri). {item:8836}, bir Plaguelands otudur ({skill:182} 220). {item:12360}, bir simyacının bir {item:12359} ile bir {item:12363}'dan yaptığı dönüşümdür; her simyacı iki günde bir yapabilir: loncandaki bir simyacıya erkenden sor ya da külçeleri satın al. Auction House üçünü de satar.",
	-- {item:14047} Runecloth · {object:173222} Orgrimmar Auction House
	["{item:14047} x40: {object:173222}"] = "{item:14047} x40: {object:173222}",
	-- {item:8836} Arthas' Tears
	["{item:8836} x10"] = "{item:8836} x10",
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["Arcanite Bars x6: an alchemist, or the Auction House"] = "Arcanite Bar x6: bir simyacı ya da Auction House",

	-- Step 9: Stratholme Holy Water
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["{area:2279} is a dungeon for a group of five at 58-60, at the north end of the {zone:1423}. Stratholme Supply Crates along the streets of both halves hold the Holy Water, one to three each; they come back after three minutes. Some crates let out a swarm of plagued rats or maggots: be ready. The main gate (the Scarlet half) needs no key."] = "{area:2279}, {zone:1423} bölgesinin kuzey ucunda, 58-60. seviyede beş kişilik grup için bir zindan. İki yarının sokakları boyunca bulunan Stratholme Supply Crate'lerin her birinde bir ila üç Holy Water olur; üç dakika sonra geri gelirler. Bazı sandıklardan veba kapmış fare ya da kurtçuk sürüsü çıkar: hazırlıklı ol. Ana kapı (Scarlet yarısı) anahtar gerektirmez.",
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["Stratholme Supply Crates, inside"] = "Stratholme Supply Crate'ler, içeride",

	-- Step 10: Ott: Arcanite Barding
	-- {npc:3539} Ott · {item:18753} Arcanite Barding · {npc:246378} Danitha Morr
	["Bring the materials and 150 gold, taken at the hand-in. {npc:3539} forges the {item:18753} for {npc:246378}."] = "Malzemeleri ve teslimde alınan 150 altını getir. {npc:3539}, {npc:246378} için {item:18753}'i döver.",
	-- {npc:3539} Ott
	["{npc:3539}: 150 gold"] = "{npc:3539}: 150 altın",

	-- Step 11: Danitha Morr: An Offering of Vengeance
	-- {npc:246378} Danitha Morr · {item:18753} Arcanite Barding · {npc:11878} Nathanos Blightcaller
	["{npc:246378} inspects the {item:18753} and sends you to {npc:11878} and Dire Maul West to have it blessed."] = "{npc:246378}, {item:18753}'i inceler ve kutsatman için seni {npc:11878}'a ve Dire Maul West'e gönderir.",

	-- Step 12: Enriched Manna Biscuits
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits"] = "Enriched Manna Biscuits",
	-- {object:2160} The Argent Dawn · {object:92525} Argent Dawn · {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark · {zone:1420} Tirisfal Glades · {npc:11536} Quartermaster Miranda Breechlock · {area:2268} Light's Hope Chapel
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{object:2160} quartermasters sell Enriched Manna Biscuits, five for 60 silver, once the {object:92525} is Friendly with you: {npc:10856} at {area:152} on the eastern edge of {zone:1420}, or {npc:11536} at {area:2268}. Scourgestones and the Plaguelands quests raise your standing."] = "{object:92525} seninle Friendly olunca {object:2160} levazımcıları beşi 60 gümüşe Enriched Manna Biscuit satar: {zone:1420}'in doğu kenarındaki {area:152}'ta {npc:10856} ya da {area:2268}'de {npc:11536}. Scourgestone'lar ve Plaguelands görevleri itibarını artırır.",
	-- {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits: {npc:10856}, {area:152}"] = "Enriched Manna Biscuit'ler: {npc:10856}, {area:152}",

	-- Step 13: Nathanos Blightcaller
	-- {npc:11878} Nathanos Blightcaller · {area:2260} Marris Stead · {zone:1423} Eastern Plaguelands · {item:18775} Manna-Enriched Horse Feed · {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{npc:11878} stands at the {area:2260} in western {zone:1423}. He makes the {item:18775} from the 20 Enriched Manna Biscuits (buy them from {npc:10856} at {area:152} if you haven't yet) and 50 gold, taken at the hand-in."] = "{npc:11878}, batı {zone:1423}'deki {area:2260}'dedir. {item:18775}'i teslimde alınan 20 Enriched Manna Biscuit (henüz almadıysan {area:152}'taki {npc:10856}'dan satın al) ve 50 altınla yapar.",

	-- Step 14: Dire Maul: Tendris Warpwood
	-- {area:2577} Dire Maul · {zone:1444} Feralas · {item:18249} Crescent Key · {npc:11489} Tendris Warpwood · {npc:11459} Ironbark Protector · {npc:14566} Ancient Equine Spirit · {item:18753} Arcanite Barding
	["{area:2577} lies in central {zone:1444}. From the gate at the foot of the ruins, walk up through the outer courtyards to the West wing's door at their north-west end; it needs a {item:18249} (from Pusillin in Dire Maul East) or a rogue's lockpicking. {npc:11489} (level 60 elite) stands at the far end of the West wing's first courtyard. Once attacked he calls every {npc:11459} still alive in the courtyard: kill them first. His death frees the {npc:14566}: speak to it with the horse feed and the {item:18753} so it blesses the barding. A group of five at 60."] = "{area:2577}, orta {zone:1444}'tadır. Harabelerin dibindeki kapıdan dış avluları geçerek kuzeybatı uçlarındaki West wing kapısına çık; kapı bir {item:18249} (Dire Maul East'teki Pusillin'den) ya da bir rogue'un kilit açmasını ister. {npc:11489} (60. seviye elit), West wing'in ilk avlusunun uzak ucundadır. Saldırıya uğrayınca avluda hâlâ yaşayan her {npc:11459}'ı çağırır: önce onları öldür. Ölümü {npc:14566}'i serbest bırakır: at yemi ve {item:18753} üzerindeyken onunla konuş ki zırhı kutsasın. 60. seviyede beş kişilik grup.",
	["Dire Maul West's door"] = "Dire Maul West'in kapısı",
	-- {npc:11489} Tendris Warpwood
	["{npc:11489}, inside the West wing"] = "{npc:11489}, West kanadının içinde",

	-- Step 16: Two diamonds
	["Two diamonds"] = "İki elmas",
	-- {item:12800} Azerothian Diamond · {item:18335} Pristine Black Diamond
	["An {item:12800} comes from Thorium veins and obsidian, about one vein in a hundred; a {item:18335} drops rarely from elites of level 59 and up. The Auction House is the usual source of both."] = "{item:12800}, Thorium damarlarından ve obsidyenden çıkar, yaklaşık yüz damarda bir; {item:18335}, 59 ve üstü seviyedeki elitlerden nadiren düşer. İkisinin de olağan kaynağı Auction House'tur.",

	-- Step 17: Danitha Morr: Justice and Retribution
	-- {npc:246378} Danitha Morr · {item:276785} Danitha's Satchel · {item:18746} Divination Scryer · {item:18792} Blessed Arcanite Barding
	["{npc:246378} hands you {item:276785}, which holds the {item:18746} and the {item:18792}. Keep both."] = "{npc:246378} sana, içinde {item:18746} ile {item:18792} bulunan {item:276785}'i verir. İkisini de sakla.",
	-- {item:18792} Blessed Arcanite Barding
	["{item:18792}, from the satchel"] = "{item:18792}, çantadan",

	-- Step 18: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {object:179746} The Great Ossuary · {item:18746} Divination Scryer · {spell:1105} Seal of Wisdom · {npc:14516} Death Knight Darkreaver · {item:276784} Charger's Lost Soul · {item:276783} Spirit of Retribution · {item:18792} Blessed Arcanite Barding · {npc:14568} Darkreaver's Fallen Charger · {npc:246378} Danitha Morr
	["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}; the door needs the {item:13704} (The Key to {area:2057}). Clear the {object:179746}, Rattlegore's room in the basement, before triggering the {item:18746} at its centre. Four waves of spirits come, each ending with an Aspect: paladins judge them with {spell:1105}, Justice, Righteousness and then Light, which stuns them. {npc:14516} (level 62 elite) comes after the last; he mind-controls players. Loot {item:276784} from him, redeem it inside the Ossuary into the {item:276783}, and hand it with the {item:18792} to {npc:14568}. If the group wipes, the gates lock and the scryer is gone: abandon the quest and take it again from {npc:246378} for a new satchel. A group of five at 60."] = "{area:2057}, {zone:1422}'in güneydoğusundaki ada kasabası {area:2298}'nun altındadır; kapısı {item:13704} ister (The Key to {area:2057}). Ortasında {item:18746}'ı çalıştırmadan önce Rattlegore'un bodrumdaki odası olan {object:179746}'yi temizle. Her biri bir Aspect ile biten dört ruh dalgası gelir: paladin'ler onları {spell:1105}, Justice, Righteousness ve sonra Light ile yargılar, bu da onları sersemletir. Sonuncusundan sonra {npc:14516} (62. seviye elit) gelir; oyuncuların zihnini ele geçirir. Ondan {item:276784}'u al, Ossuary içinde {item:276783}'a dönüştür ve {item:18792} ile birlikte {npc:14568}'a ver. Grup ölürse kapılar kilitlenir ve küre kaybolur: görevi iptal et ve yeni bir çanta için {npc:246378}'dan yeniden al. 60. seviyede beş kişilik grup.",
	-- {item:276784} Charger's Lost Soul · {object:179746} The Great Ossuary
	["{item:276784}, inside the {object:179746}"] = "{item:276784}, {object:179746} içinde",
}
