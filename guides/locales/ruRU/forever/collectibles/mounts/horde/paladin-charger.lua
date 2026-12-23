-- Russian (ruRU): the guide forever/collectibles/mounts/horde/paladin-charger (forever/collectibles/mounts/horde/paladin-charger.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Paladin Charger (Forsaken)"] = "Скакун паладина (Отрекшиеся)",
	["Your epic mount at 60, summoned at will: the faster step up from the Warhorse."] = "Ваше эпическое средство передвижения на 60-м уровне, призываемое в любой момент: более быстрая замена боевого коня.",

	-- Step 1: A Worthy Endeavor
	-- {npc:260093} Garen Largo · {zone:1458} Undercity · {npc:246378} Danitha Morr · {area:16602} Bandarion Keep · {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {npc:246349} Breton Samuels · {spell:1296534} Summon Forsaken Charger · {area:2279} Stratholme · {area:2057} Scholomance · {item:14047} Runecloth · {item:8836} Arthas' Tears
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["At 60 {npc:260093} in the {zone:1458} sends you to {npc:246378} at {area:16602} ({npc:246344} in {zone:1456} and {npc:246349} at {area:16602} offer this hand-off too). The {spell:1296534} chain is long: {area:2279}, Dire Maul West and {area:2057} with a group of five, 350 gold in donations, and materials worth several hundred more (6 Arcanite Bars, 40 {item:14047}, 10 {item:8836}, two diamonds). Start saving early."] = "На 60-м уровне {npc:260093} (зона: {zone:1458}) даст вам направление: вас ждёт {npc:246378} ({area:16602}). Такое же направление дают {npc:246344} ({zone:1456}) и {npc:246349} ({area:16602}). Цепочка на заклинание «{spell:1296534}» долгая: группой из пяти игроков пройдите {area:2279}, западное крыло Забытого Города и {area:2057}. Подготовьте 350 золотых на пожертвования и материалы ещё на несколько сотен: 6 арканитовых слитков, {item:14047} ×40, {item:8836} ×10 и два алмаза. Начните копить заранее.",

	-- Step 2: Danitha Morr
	-- {area:16602} Bandarion Keep · {zone:1420} Tirisfal Glades · {area:156} Solliden Farmstead · {npc:246378} Danitha Morr
	["{area:16602} stands on the bluffs in western {zone:1420}, north-west of the {area:156}. {npc:246378} stands upstairs inside the keep."] = "{area:16602} стоит на утёсах в западной части зоны «{zone:1420}». Ориентир — {area:156}: крепость к северо-западу от фермы. Внутри крепости, на верхнем этаже, вас ждёт {npc:246378}.",

	-- Step 3: High Priest Zayus
	["High Priest Zayus"] = "Верховный жрец Зайус",
	-- {object:172961} Valley of Spirits · {zone:1454} Orgrimmar
	["High Priest Zayus stands in the {object:172961} in {zone:1454}. He hands over his censer for a donation of 150 gold, taken at the hand-in. Keep the censer."] = "Верховный жрец Зайус стоит в районе «{object:172961}» (город: {zone:1454}). Он отдаст свою курильницу за пожертвование в 150 золотых. Деньги спишут при сдаче задания. Сохраните курильницу.",
	-- {npc:5994} Zayus
	["{npc:5994}: 150 gold"] = "{npc:5994}: 150 золотых",

	-- Step 4: Back to Danitha Morr
	-- {npc:246378} Danitha Morr
	["Back to {npc:246378}"] = "Возвращение: {npc:246378}",
	-- {npc:246378} Danitha Morr · {item:18752} Exorcism Censer · {area:2627} Terrordale
	["{npc:246378} blesses the censer into the {item:18752} for {area:2627}."] = "{npc:246378} благословит курильницу. Получится {item:18752}, которая понадобится в локации «{area:2627}».",

	-- Step 5: Exorcising Terrordale
	-- {area:2627} Terrordale · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {object:179747} Terrordale Haunting Spirit · {item:18752} Exorcism Censer · {spell:7713} Wailing Dead · {spell:2878} Turn Undead
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["{area:2627} lies in the far north-west of the {zone:1423}, west of the {area:2279} gates. Stand inside a green glowing patch on the ground (a {object:179747}; some are inside the ruined houses) when activating the {item:18752}: up to three Terrordale Spirits (level 59-60) rise and attack. Their {spell:7713} lowers all your stats by 30%: fight them one at a time and cast {spell:2878}. The patches come back quickly; several paladins can work side by side."] = "{area:2627} находится на крайнем северо-западе зоны «{zone:1423}», западнее ворот в подземелье «{area:2279}». Встаньте в пятно зелёного свечения на земле (это {object:179747}; некоторые пятна находятся в разрушенных домах) и активируйте предмет «{item:18752}». Появятся и нападут до трёх духов Долины Ужаса 59–60-го уровня. Их способность «{spell:7713}» снижает все ваши характеристики на 30%. Сражайтесь с духами по одному и применяйте заклинание «{spell:2878}». Пятна быстро появляются снова, так что несколько паладинов могут выполнять задание рядом.",
	-- {item:18752} Exorcism Censer
	["{item:18752}, inside a green patch"] = "{item:18752}: используйте на зелёном пятне",
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit
	["Terrordale Spirits x25"] = "Духи долины Ужаса x25",

	-- Step 6: Danitha Morr: Ott of Tarren Mill
	-- {npc:246378} Danitha Morr · {npc:3539} Ott · {area:272} Tarren Mill
	["{npc:246378} takes the censer back and sends you to {npc:3539} in {area:272}."] = "{npc:246378} заберёт курильницу и отправит вас дальше. Вас ждёт {npc:3539} ({area:272}).",

	-- Step 7: Ott
	-- {npc:3539} Ott · {area:272} Tarren Mill · {zone:1424} Hillsbrad Foothills · {item:18753} Arcanite Barding
	["{npc:3539} works in {area:272} in northern {zone:1424}. He forges the {item:18753} from your materials and 150 gold."] = "{npc:3539} работает в поселении «{area:272}» на севере зоны «{zone:1424}». За 150 золотых он выкует из ваших материалов предмет «{item:18753}».",

	-- Step 8: Ott's materials
	-- {npc:3539} Ott
	["{npc:3539}'s materials"] = "{npc:3539}: материалы",
	-- {item:14047} Runecloth · {area:2255} Everlook · {area:2577} Dire Maul · {item:8836} Arthas' Tears · {skill:182} Herbalism · {item:12360} Arcanite Bar · {item:12359} Thorium Bar · {item:12363} Arcane Crystal
	["{item:14047} drops from humanoids of level 50 and up ({area:2255}'s Bruisers, the Scarlet Crusade in the Plaguelands, the {area:2577} ogres). {item:8836} is a Plaguelands herb ({skill:182} 220). An {item:12360} is an alchemist's transmute from a {item:12359} and an {item:12363}, once every two days per alchemist: ask a guild alchemist early, or buy the bars. The Auction House sells all three."] = "{item:14047} выпадает с гуманоидов 50-го уровня и выше: с костоломов в городе «{area:2255}», бойцов Алого ордена в Чумных землях и огров в подземелье «{area:2577}». В Чумных землях также растёт трава «{item:8836}» (нужен навык {skill:182} 220). Раз в два дня каждый алхимик может получить {item:12360} трансмутацией. Реагенты: {item:12359} и {item:12363}. Заранее договоритесь с алхимиком из гильдии или купите готовые слитки. Ткань, траву и слитки можно купить на аукционе.",
	-- {item:14047} Runecloth · {object:173222} Orgrimmar Auction House
	["{item:14047} x40: {object:173222}"] = "{item:14047} ×40: {object:173222}",
	-- {item:8836} Arthas' Tears
	["{item:8836} x10"] = "{item:8836} ×10",
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar
	["Arcanite Bars x6: an alchemist, or the Auction House"] = "Арканитовые слитки ×6: у алхимика или на аукционе",

	-- Step 9: Stratholme Holy Water
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["{area:2279} is a dungeon for a group of five at 58-60, at the north end of the {zone:1423}. Stratholme Supply Crates along the streets of both halves hold the Holy Water, one to three each; they come back after three minutes. Some crates let out a swarm of plagued rats or maggots: be ready. The main gate (the Scarlet half) needs no key."] = "{area:2279} — подземелье на севере зоны {zone:1423} для группы из пяти игроков 58–60-го уровня. На улицах обеих частей города стоят ящики с припасами Стратхольма. В них бывает от одной до трёх порций святой воды. Ящики появляются снова через три минуты. Будьте готовы: из некоторых вырываются полчища чумных крыс или личинок. Для главных ворот, ведущих в часть города под контролем Алого ордена, ключ не нужен.",
	-- plural, as words: Stratholme Supply Crates = {object:181085} Stratholme Supply Crate
	["Stratholme Supply Crates, inside"] = "В ящиках с припасами Стратхольма",

	-- Step 10: Ott: Arcanite Barding
	-- {npc:3539} Ott · {item:18753} Arcanite Barding · {npc:246378} Danitha Morr
	["Bring the materials and 150 gold, taken at the hand-in. {npc:3539} forges the {item:18753} for {npc:246378}."] = "Принесите материалы и 150 золотых. Деньги спишут при сдаче задания. {npc:3539} выкует предмет «{item:18753}». Получатель — {npc:246378}.",
	-- {npc:3539} Ott
	["{npc:3539}: 150 gold"] = "{npc:3539}: 150 золотых",

	-- Step 11: Danitha Morr: An Offering of Vengeance
	-- {npc:246378} Danitha Morr · {item:18753} Arcanite Barding · {npc:11878} Nathanos Blightcaller
	["{npc:246378} inspects the {item:18753} and sends you to {npc:11878} and Dire Maul West to have it blessed."] = "{npc:246378} осмотрит чепрак «{item:18753}» и отправит вас за благословением: вас ждёт {npc:11878}, а также поход в западное крыло Забытого Города.",

	-- Step 12: Enriched Manna Biscuits
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits"] = "Витаминизированное печенье из манны",
	-- {object:2160} The Argent Dawn · {object:92525} Argent Dawn · {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark · {zone:1420} Tirisfal Glades · {npc:11536} Quartermaster Miranda Breechlock · {area:2268} Light's Hope Chapel
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{object:2160} quartermasters sell Enriched Manna Biscuits, five for 60 silver, once the {object:92525} is Friendly with you: {npc:10856} at {area:152} on the eastern edge of {zone:1420}, or {npc:11536} at {area:2268}. Scourgestones and the Plaguelands quests raise your standing."] = "Интенданты ордена «{object:2160}» продают витаминизированное манное печенье по 60 серебряных за 5 штук, если ваша репутация с фракцией «{object:92525}» — дружелюбие или выше. Продавцы: {npc:10856} ({area:152}, восточная окраина зоны «{zone:1420}») и {npc:11536} ({area:2268}). Чтобы повысить репутацию, сдавайте камни Плети и выполняйте задания в Чумных землях.",
	-- {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Enriched Manna Biscuits: {npc:10856}, {area:152}"] = "Витаминизированное манное печенье: {npc:10856}, {area:152}",

	-- Step 13: Nathanos Blightcaller
	-- {npc:11878} Nathanos Blightcaller · {area:2260} Marris Stead · {zone:1423} Eastern Plaguelands · {item:18775} Manna-Enriched Horse Feed · {npc:10856} Argent Quartermaster Hasana · {area:152} The Bulwark
	-- plural, as words: Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["{npc:11878} stands at the {area:2260} in western {zone:1423}. He makes the {item:18775} from the 20 Enriched Manna Biscuits (buy them from {npc:10856} at {area:152} if you haven't yet) and 50 gold, taken at the hand-in."] = "{npc:11878} ждёт вас в локации «{area:2260}» на западе зоны «{zone:1423}». Он приготовит корм «{item:18775}» из 20 штук витаминизированного манного печенья за 50 золотых. Деньги спишут при сдаче задания. Если ещё не купили печенье, его продаёт {npc:10856} ({area:152}).",

	-- Step 14: Dire Maul: Tendris Warpwood
	-- {area:2577} Dire Maul · {zone:1444} Feralas · {item:18249} Crescent Key · {npc:11489} Tendris Warpwood · {npc:11459} Ironbark Protector · {npc:14566} Ancient Equine Spirit · {item:18753} Arcanite Barding
	["{area:2577} lies in central {zone:1444}. From the gate at the foot of the ruins, walk up through the outer courtyards to the West wing's door at their north-west end; it needs a {item:18249} (from Pusillin in Dire Maul East) or a rogue's lockpicking. {npc:11489} (level 60 elite) stands at the far end of the West wing's first courtyard. Once attacked he calls every {npc:11459} still alive in the courtyard: kill them first. His death frees the {npc:14566}: speak to it with the horse feed and the {item:18753} so it blesses the barding. A group of five at 60."] = "{area:2577} находится в центре зоны «{zone:1444}». От ворот у подножия руин поднимитесь через внешние дворы. В их северо-западном конце находится дверь в западное крыло. Для неё нужен {item:18249} (выпадает с Пузиллина в восточном крыле Забытого Города), либо замок может вскрыть разбойник. В дальнем конце первого двора западного крыла стоит {npc:11489} (элита, 60-й уровень). При нападении он зовёт на помощь всех уцелевших во дворе NPC «{npc:11459}», поэтому сначала убейте их. После его гибели освободится {npc:14566}. Возьмите с собой лошадиный корм и предмет «{item:18753}» и поговорите с духом, чтобы он благословил чепрак. Соберите группу из пяти игроков 60-го уровня.",
	["Dire Maul West's door"] = "Дверь западного крыла Забытого Города",
	-- {npc:11489} Tendris Warpwood
	["{npc:11489}, inside the West wing"] = "{npc:11489}, в западном крыле",

	-- Step 16: Two diamonds
	["Two diamonds"] = "Два алмаза",
	-- {item:12800} Azerothian Diamond · {item:18335} Pristine Black Diamond
	["An {item:12800} comes from Thorium veins and obsidian, about one vein in a hundred; a {item:18335} drops rarely from elites of level 59 and up. The Auction House is the usual source of both."] = "{item:12800} встречается в ториевых жилах и обсидиане — примерно в одной жиле из ста. {item:18335} изредка выпадает с элитных противников 59-го уровня и выше. Оба алмаза обычно покупают на аукционе.",

	-- Step 17: Danitha Morr: Justice and Retribution
	-- {npc:246378} Danitha Morr · {item:276785} Danitha's Satchel · {item:18746} Divination Scryer · {item:18792} Blessed Arcanite Barding
	["{npc:246378} hands you {item:276785}, which holds the {item:18746} and the {item:18792}. Keep both."] = "{npc:246378} даст вам сумку «{item:276785}». Внутри — {item:18746} и {item:18792}. Сохраните оба предмета.",
	-- {item:18792} Blessed Arcanite Barding
	["{item:18792}, from the satchel"] = "{item:18792}, из сумки",

	-- Step 18: The Great Ossuary
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {object:179746} The Great Ossuary (no name in this language: may be words) · {item:18746} Divination Scryer · {spell:1105} Seal of Wisdom · {npc:14516} Death Knight Darkreaver · {item:276784} Charger's Lost Soul · {item:276783} Spirit of Retribution · {item:18792} Blessed Arcanite Barding · {npc:14568} Darkreaver's Fallen Charger · {npc:246378} Danitha Morr
	["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}; the door needs the {item:13704} (The Key to {area:2057}). Clear the {object:179746}, Rattlegore's room in the basement, before triggering the {item:18746} at its centre. Four waves of spirits come, each ending with an Aspect: paladins judge them with {spell:1105}, Justice, Righteousness and then Light, which stuns them. {npc:14516} (level 62 elite) comes after the last; he mind-controls players. Loot {item:276784} from him, redeem it inside the Ossuary into the {item:276783}, and hand it with the {item:18792} to {npc:14568}. If the group wipes, the gates lock and the scryer is gone: abandon the quest and take it again from {npc:246378} for a new satchel. A group of five at 60."] = "{area:2057} находится под островным городком {area:2298} на юго-востоке зоны «{zone:1422}». Чтобы открыть дверь, нужен предмет «{item:13704}» (ключ от подземелья «{area:2057}»). Зачистите зал «{object:179746}» в подвале, где обитает Громоклин, и только потом активируйте в центре зала предмет «{item:18746}». Духи нападают четырьмя волнами, в конце каждой появляется аспект. Паладины оглушают аспекты «Правосудием», используя по порядку печати: {spell:1105}, правосудия, праведности и света. После последней волны появится {npc:14516} (элита, 62-й уровень). Он подчиняет игроков. Заберите у него предмет «{item:276784}» и прямо в склепе преобразуйте его в предмет «{item:276783}». Сдайте его вместе с предметом «{item:18792}»: вас ждёт {npc:14568}. Если вся группа погибнет, ворота запрутся, а кристалл исчезнет. Откажитесь от задания и возьмите его снова у NPC: {npc:246378}, чтобы получить новую сумку. Соберите группу из пяти игроков 60-го уровня.",
	-- {item:276784} Charger's Lost Soul · {object:179746} The Great Ossuary (no name in this language: may be words)
	["{item:276784}, inside the {object:179746}"] = "{item:276784} — внутри зала «{object:179746}»",
}
