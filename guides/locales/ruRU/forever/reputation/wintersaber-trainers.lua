-- Russian (ruRU): the guide forever/reputation/wintersaber-trainers (forever/reputation/wintersaber-trainers.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Wintersaber Trainers Reputation"] = "Репутация: Укротители ледопардов",
	-- {spell:17229} Winterspring Frostsaber · {zone:1452} Winterspring
	["The {spell:17229}: 840 quest turn-ins in {zone:1452}, with Timbermaw reputation on the side."] = "{spell:17229}: 840 сдач заданий в зоне {zone:1452}, попутно репутация у Древобрюхов.",
	-- {area:1769} Timbermaw Hold · {item:21383} Winterfall Spirit Beads · {quest:5201} Winterfall Intrusion
	["{area:1769} reputation on the side: 50 and about 4 {item:21383} per {quest:5201}"] = "Попутная репутация ({area:1769}): 50 и около 4 шт. {item:21383} за задание {quest:5201}",

	-- Step 1: Rivern Frostwind
	-- {npc:10618} Rivern Frostwind · {area:2241} Frostsaber Rock · {zone:1452} Winterspring · {faction:589} Wintersaber Trainers · {quest:4970} Frostsaber Provisions
	["{npc:10618} stands on top of {area:2241}, in the far north of {zone:1452}; the path winds up from the east side. Only the Alliance can earn the {faction:589}' favour, from Neutral, at level 58. All three of her quests pay 50 and repeat as often as you like: 840 turn-ins from Neutral to Exalted. The first one, {quest:4970}, is the only one open at the start."] = "{npc:10618} стоит на вершине в локации «{area:2241}» на крайнем севере зоны {zone:1452}. Извилистая тропа поднимается с восточной стороны. Только персонажи Альянса могут повышать репутацию с фракцией «{faction:589}», начиная с равнодушия на 58-м уровне. Каждое из трёх заданий даёт 50 репутации, число повторов не ограничено. От равнодушия до превознесения нужно 840 сдач. Сначала доступно только первое задание — «{quest:4970}».",

	-- Step 2: Shardtooth and Chillwind meat
	["Shardtooth and Chillwind meat"] = "Мясо щербозубов и химер Холодного Ветра",
	-- {npc:7445} Elder Shardtooth · {area:2255} Everlook · {npc:7446} Rabid Shardtooth
	-- plural, as words: Chillwind Ravagers = {npc:7449} Chillwind Ravager · Chillwind Chimaeras = {npc:7448} Chillwind Chimaera · Shardtooth Bears = {npc:7444} Shardtooth Bear
	["The meat only drops while the quest is in your log, and a group shares no loot: farm it alone. The best droppers live right below the rock: {npc:7445} bears (about half the time) and Chillwind Ravagers (half the time) roam the snowfields east and south-east of it. Around {area:2255} the Chillwind Chimaeras drop it as often and the Shardtooth Bears a little less; the {npc:7446} by the giants' gorge in the south drop it most often (six in ten)."] = "Мясо выпадает, только пока задание есть в журнале. В группе добыча не общая, поэтому охотьтесь в одиночку. Удобнее всего прямо под уступом: на снежных полях к востоку и юго-востоку от него бродят медведи ({npc:7445}) и опустошители Холодного Ветра. С медведей мясо выпадает примерно в половине случаев, с опустошителей — в половине. В окрестностях города {area:2255} мясо так же часто выпадает с химер Холодного Ветра, а с медведей-щербозубов — чуть реже. Самый высокий шанс у медведей у теснины великанов на юге ({npc:7446}): шесть раз из десяти.",
	-- {item:12622} Shardtooth Meat
	["{item:12622}: the bears"] = "{item:12622}: с медведей",
	-- {item:12623} Chillwind Meat
	["{item:12623}: the chimaeras"] = "{item:12623}: с химер",

	-- Step 3: Back to Rivern Frostwind
	-- {npc:10618} Rivern Frostwind
	["Back to {npc:10618}"] = "Вернитесь: {npc:10618}",

	-- Step 4: Neutral to Friendly: Frostsaber Provisions, then Winterfall Intrusion
	-- {quest:4970} Frostsaber Provisions · {quest:5201} Winterfall Intrusion
	["Neutral to Friendly: {quest:4970}, then {quest:5201}"] = "От равнодушия до дружелюбия: «{quest:4970}», затем «{quest:5201}»",
	-- {quest:4970} Frostsaber Provisions · {quest:5201} Winterfall Intrusion · {area:2244} Winterfall Village · {area:2255} Everlook
	-- plural, as words: Winterfall Shamans = {npc:7439} Winterfall Shaman · Winterfall Ursas = {npc:7438} Winterfall Ursa
	["Repeat {quest:4970}: 30 turn-ins reach Neutral 1,500, and then {quest:5201} opens: 5 Winterfall Shamans and 5 Winterfall Ursas in {area:2244}, just east of {area:2255}. The village has only a few Shamans, but every furbolg there shares their spawn points: kill all of them, not just the ones you need, and more Shamans and Ursas appear; more Ursas walk the ridge just south-west of the village. Take both quests on every trip: kill the furbolgs, pick up meat on the way back. Neutral to Friendly is 60 turn-ins."] = "Повторяйте «{quest:4970}». После 30 сдач у вас будет 1 500 репутации на уровне равнодушия и откроется «{quest:5201}»: убейте 5 шаманов и 5 урс племени Зимней Спячки в локации «{area:2244}», сразу к востоку от города {area:2255}. Шаманов в деревне мало, но они появляются на тех же местах, что и остальные фурболги. Убивайте всех, а не только нужных: так появится больше шаманов и урс. Ещё несколько урс бродят по гребню чуть юго-западнее деревни. Каждый раз берите оба задания: убейте фурболгов, а на обратном пути соберите мясо. От равнодушия до дружелюбия нужно 60 сдач.",

	-- Step 5: Friendly to Honored
	["Friendly to Honored"] = "«Дружелюбие» — «Уважение»",
	-- {quest:5201} Winterfall Intrusion · {quest:4970} Frostsaber Provisions · {area:1769} Timbermaw Hold · {item:21383} Winterfall Spirit Beads · {faction:589} Wintersaber Trainers
	["Friendly to Honored is 6,000: 120 turn-ins. {quest:5201} is the quickest; do {quest:4970} when the village is crowded or you pass the bears and chimaeras anyway. Every Winterfall furbolg you kill counts for {area:1769} too: 50 Timbermaw reputation per {quest:5201} up to the end of Honored with them, and about four {item:21383}. Take and hand in Salfa's Winterfall Activity (the Timbermaw guide) on your first trip to the village so {item:21383} start dropping, and keep the beads until your Timbermaw kills stop counting: then each 5 pay 50. You will reach Exalted with the Timbermaw long before the {faction:589}."] = "От дружелюбия до уважения нужно 6 000 репутации: 120 сдач. Быстрее всего выполнять «{quest:5201}». Беритесь за «{quest:4970}», если в деревне много игроков или вы всё равно идёте мимо медведей и химер. Каждый убитый фурболг Зимней Спячки также даёт репутацию с фракцией «{area:1769}»: за один заход по заданию «{quest:5201}» вы получите 50 репутации у Древобрюхов (до конца уровня уважения) и примерно четыре предмета «{item:21383}». В первый же поход в деревню возьмите и сдайте задание Сальфы «Боевые действия Зимней Спячки» (см. гайд по Древобрюхам), чтобы начали выпадать {item:21383}. Копите бусы, пока убийства не перестанут давать репутацию у Древобрюхов, а затем сдавайте: каждые 5 дают 50 репутации. Превознесения у Древобрюхов вы достигнете намного раньше, чем у фракции «{faction:589}».",

	-- Step 6: Honored to Exalted: Rampaging Giants too
	-- {quest:5981} Rampaging Giants
	["Honored to Exalted: {quest:5981} too"] = "От уважения до превознесения: добавьте «{quest:5981}»",
	-- {quest:5981} Rampaging Giants · {area:2249} Frostwhisper Gorge · {zone:1452} Winterspring · {area:2244} Winterfall Village · {npc:7446} Rabid Shardtooth · {item:12622} Shardtooth Meat
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant · Frostmaul Preservers = {npc:7429} Frostmaul Preserver
	["At Honored Rivern Frostwind adds {quest:5981}: 4 Frostmaul Giants and 4 Frostmaul Preservers, elite giants in {area:2249} in the south-east of {zone:1452}; the path down into the gorge starts at its north-west end. Take it on a trip south with a friend or two, or when {area:2244} is crowded; the {npc:7446} by the gorge drop {item:12622} most often. Honored to Exalted is 33,000: 660 turn-ins."] = "На уровне уважения Риверн Холодный Ветер даёт ещё одно задание — «{quest:5981}». Убейте 4 великанов ледяного молота и 4 оберегателей ледяного молота. Это элитные великаны в локации «{area:2249}» на юго-востоке зоны {zone:1452}. Спуск начинается с северо-западного конца теснины. Возьмите задание, если идёте на юг с одним-двумя друзьями или если в локации «{area:2244}» много игроков. У теснины водятся медведи ({npc:7446}): с них чаще всего выпадает {item:12622}. От уважения до превознесения нужно 33 000 репутации: 660 сдач.",
	-- {npc:7428} Frostmaul Giant
	["{npc:7428}, elite"] = "{npc:7428}, элита",
	-- {npc:7429} Frostmaul Preserver
	["{npc:7429}, elite"] = "{npc:7429}, элита",
}
