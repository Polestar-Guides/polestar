-- Russian (ruRU): the guide forever/reputation/timbermaw-hold (forever/reputation/timbermaw-hold.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Timbermaw Hold Reputation"] = "Репутация: Древобрюхи",
	["Safe passage through the tunnels, agility enchants and furbolg recipes; the trinket at Exalted."] = "Безопасный проход через туннели, чары на ловкость и рецепты фурболгов; аксессуар при превознесении.",
	["Recipes for Leatherworkers, Tailors, Enchanters and Alchemists from Friendly to Revered"] = "Рецепты для кожевников, портных, зачарователей и алхимиков от дружелюбия до почтения",

	-- Step 1: Grazle
	-- {faction:576} Timbermaw Hold · {npc:11554} Grazle · {npc:15395} Nafien · {npc:11556} Salfa · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["{faction:576} starts at Hostile (2,500 of 3,000), so its furbolgs attack you in their tunnels; {npc:11554}, {npc:15395} and {npc:11556} talk to everyone. {npc:11554} waits by the road in the south of {zone:1448}, near the {area:2479}. Every Deadwood and Winterfall furbolg you kill gives 5 reputation up to the last point of Honored, so the quests below pay twice. The Legacy perk Diplomat adds up to 10% to every gain."] = "{faction:576} изначально враждебны (2500 из 3000), поэтому в туннелях фурболги нападают на вас. Однако {npc:11554}, {npc:15395} и {npc:11556} разговаривают со всеми. {npc:11554} ждёт у дороги на юге зоны {zone:1448}, рядом с местом {area:2479}. Каждый убитый фурболг из племени Мертвого Леса или Зимней Спячки даёт 5 репутации вплоть до последнего очка уважения. Так что за задания ниже вы получите репутацию дважды: за убийства и за сдачу. Бонус наследия «Дипломат» увеличивает каждый прирост репутации на величину до 10%.",

	-- Step 2: Deadwood Village
	-- {zone:1448} Felwood · {item:21377} Deadwood Headdress Feather · {npc:9464} Overlord Ror · {npc:14342} Ragepaw
	["The Deadwood furbolgs (level 48-50) hold the village at the south end of {zone:1448}. Keep every {item:21377}: they are worth 10 reputation each later and never stop counting. {npc:9464} (15 reputation) and the rare {npc:14342} (25) live here and count until Exalted. Forever pays quests in full at any level; in Classic grey mobs gave about a fifth, about 1 a kill for these furbolgs at 60. Do it while leveling if you can."] = "Фурболги племени Мертвого Леса (48–50-й уровни) занимают деревню на южной окраине зоны {zone:1448}. Сохраняйте все перья: {item:21377}. Позже за каждое дадут 10 репутации независимо от её уровня. Здесь обитают {npc:9464} (15 репутации) и редкий противник {npc:14342} (25). За обоих дают репутацию вплоть до превознесения. В Forever задания дают полную репутацию на любом уровне. В Classic за серых противников давали около пятой части обычной репутации: на 60-м уровне — примерно по 1 за такого фурболга. По возможности займитесь этим, пока набираете уровни.",
	-- {npc:14342} Ragepaw
	["{npc:14342}, rare"] = "{npc:14342} — редкий противник",

	-- Step 3: Back to Grazle
	-- {npc:11554} Grazle
	["Back to {npc:11554}"] = "Вернитесь: {npc:11554}",

	-- Step 4: Nafien
	-- {npc:15395} Nafien · {zone:1448} Felwood
	["{npc:15395} stands at the {zone:1448} mouth of the Timbermaw tunnel, at the top of the road in the north of {zone:1448}."] = "{npc:15395} стоит у входа в туннель Древобрюхов со стороны зоны {zone:1448}, в верхней точке дороги на севере зоны {zone:1448}.",

	-- Step 5: Felpaw Village
	-- {npc:9462} Chieftain Bloodmaw
	-- plural, as words: Deadwood Avengers = {npc:7157} Deadwood Avenger
	["The northern Deadwood camp just south of the tunnel, its Deadwood Avengers up to level 55. They drop feathers about half the time: the best feather spot. {npc:9462} (up to level 56) gives 15 until Exalted. At 53 pull them one at a time."] = "Северный лагерь Мертвого Леса находится чуть южнее туннеля. Здесь встречаются мстители из племени Мертвого Леса вплоть до 55-го уровня. Перья выпадают с них примерно в половине случаев — это лучшее место для сбора. За убийство вождя ({npc:9462}, до 56-го уровня) дают 15 репутации вплоть до превознесения. На 53-м уровне выманивайте противников по одному.",

	-- Step 6: Back to Nafien
	-- {npc:15395} Nafien
	["Back to {npc:15395}"] = "Вернитесь: {npc:15395}",
	-- {quest:8460} Timbermaw Ally
	["These quests and their kills bring you just past Unfriendly (500 from the start). Forever pays {quest:8460} in full at any level. From Unfriendly the Timbermaw in the tunnel leave you alone."] = "За эти задания и убийства по пути вы наберете чуть больше 500 репутации от начальной отметки и перейдете к неприязни. На Forever задание {quest:8460} дает полную награду на любом уровне. Начиная с неприязни Древобрюхи в туннеле не нападают.",

	-- Step 7: Salfa
	-- {zone:1452} Winterspring · {npc:11556} Salfa
	["Walk through the tunnel to its {zone:1452} mouth; {npc:11556} stands just outside. Do not attack any Timbermaw: each one costs 25 reputation."] = "Пройдите туннель насквозь. На выходе в зону {zone:1452} вас ждет {npc:11556}. Не нападайте на Древобрюхов: за каждого убитого вы потеряете 25 репутации.",

	-- Step 8: Unfriendly to Neutral
	["Unfriendly to Neutral"] = "От неприязни до равнодушия",
	-- {quest:8464} Winterfall Activity · {npc:11558} Kernda · {zone:1448} Felwood · {area:2246} Frostfire Hot Springs · {area:2243} Timbermaw Post · {npc:11556} Salfa · {area:2244} Winterfall Village · {item:21383} Winterfall Spirit Beads
	-- plural, as words: Winterfall Ritual Totems = {quest:8471} Winterfall Ritual Totem
	["Unfriendly to Neutral is 3,000 (the bar counts up through Unfriendly from 0 to 3,000 before turning Neutral): about 570 more kills after these quests ({quest:8464}'s 150 comes later, at 58). The Deadwood and Winterfall Ritual Totems can drop and be accepted while you are still Unfriendly, but {npc:11558} will not take them until your Unfriendly bar reaches 3,000/3,000 (Neutral). Three camps: the northern Deadwood by the {zone:1448} mouth of the tunnel; the Winterfall camps around {area:2246} and {area:2243}, just south and south-east of {npc:11556} (Pathfinders give 6 a kill, Den Watchers and Totemics 5, the shortest walk to a turn-in); and {area:2244} in the east. Pick the least crowded. Keep all feathers; {item:21383} do not drop until {quest:8464} is handed in."] = "От неприязни до равнодушия нужно 3 000 репутации: шкала неприязни заполняется от 0 до 3 000. После этих заданий нужно убить еще около 570 противников (150 репутации за задание {quest:8464} вы получите позже, на 58-м уровне). Ритуальные тотемы Мертвого Леса и Зимней Спячки выпадают уже при неприязни, и задания с них можно сразу принять. Но {npc:11558} примет тотемы только при равнодушии, когда шкала неприязни достигнет 3 000/3 000. На выбор три места: северный лагерь Мертвого Леса у входа в туннель со стороны зоны {zone:1448}; лагеря Зимней Спячки в районах {area:2246} и {area:2243} (ориентир — {npc:11556}, лагеря чуть южнее и юго-восточнее; за следопыта дают 6 репутации, за дозорного логова или тотемиста — 5, отсюда ближе всего до места сдачи); {area:2244} на востоке. Выберите место, где меньше игроков. Сохраняйте все перья; {item:21383} начнут выпадать только после сдачи задания {quest:8464}.",
	-- plural, as words: Deadwood Headdress Feathers = {item:21377} Deadwood Headdress Feather
	["Deadwood Headdress Feathers: keep them"] = "Сохраняйте перья из головного убора племени Мертвого Леса",
	-- {area:2246} Frostfire Hot Springs
	-- plural, as words: Winterfall Pathfinders = {npc:7442} Winterfall Pathfinder
	["Winterfall Pathfinders, {area:2246}"] = "Следопыты из племени Зимней Спячки: {area:2246}",

	-- Step 9: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The northern Deadwood rarely drop a {quest:8470} (about 3%). From Neutral, {npc:11558} takes it in the tunnel, on the {zone:1448} side: 150 reputation and two Major Healing and Mana Potions."] = "С фурболгов северного лагеря Мертвого Леса изредка выпадает {quest:8470} (около 3%). Начиная с равнодушия тотем принимает {npc:11558} в туннеле со стороны зоны {zone:1448}. Награда — 150 репутации, два сильнейших лечебных зелья и два зелья маны.",

	-- Step 10: Kernda: the Deadwood totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Deadwood totem"] = "{npc:11558}: тотем Мертвого Леса",

	-- Step 11: Winterfall Ritual Totem
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda
	-- plural, as words: Mana Potions = {item:3827} Mana Potion
	["The Winterfall furbolgs rarely drop a {quest:8471} (3-4%). {npc:11558} takes it in the tunnel too: 150 reputation and three Major Healing and Mana Potions."] = "С фурболгов Зимней Спячки изредка выпадает {quest:8471} (3–4%). Этот тотем тоже принимает {npc:11558} в туннеле. Награда — 150 репутации, три сильнейших лечебных зелья и три зелья маны.",

	-- Step 12: Kernda: the Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: the Winterfall totem"] = "{npc:11558}: тотем Зимней Спячки",

	-- Step 13: To Azshara
	-- {zone:1447} Azshara
	["To {zone:1447}"] = "Путь в зону {zone:1447}",
	-- {area:1225} Ursolan · {zone:1447} Azshara · {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold · {area:1237} Valormok · {area:3137} Talrendis Point · {npc:235903} Ekkal
	["Neutral opens {area:1225}, the camp of the Blackmaw furbolgs in northern {zone:1447}: their quests and {npc:11555}'s in {faction:576} are levels 53-55, about 50,000 experience below level 60, all outdoors. Below Neutral the Blackmaw attack you. The nearest flight masters are {area:1237} (Horde) and {area:3137} (Alliance); {npc:235903} camps by the road between them and {area:1225}."] = "При равнодушии вам открывается {area:1225} — лагерь фурболгов Черночревов на севере зоны {zone:1447}. Их задания и те, что дает {npc:11555} из фракции {faction:576}, рассчитаны на 53–55-й уровни и целиком выполняются вне подземелий. До 60-го уровня за них можно получить около 50 000 опыта. Если репутация ниже равнодушия, Черночревы нападают. Ближайшие точки с распорядителями полетов — {area:1237} (Орда) и {area:3137} (Альянс). {npc:235903} разбил лагерь у дороги, ведущей от них в поселение {area:1225}.",
	-- {npc:235903} Ekkal
	["{npc:235903}'s camp"] = "{npc:235903}: лагерь",

	-- Step 14: Ekkal
	-- {npc:235903} Ekkal · {zone:1447} Azshara · {area:1219} Legashi Encampment
	-- plural, as words: Legashi Satyrs = {npc:6200} Legashi Satyr
	["{npc:235903} camps by the road in the middle of {zone:1447}. His satyrs come first: the Legashi Satyrs, Rogues and Hellcallers (51-53) of the {area:1219}, north-east of him."] = "{npc:235903} разбил лагерь у дороги в центре зоны {zone:1447}. Сначала займитесь сатирами по его заданию. К северо-востоку от него находится {area:1219}, где обитают сатиры, разбойники и призыватели огня из племени Легаши (51–53).",

	-- Step 15: The Legashi Encampment
	-- {area:1219} Legashi Encampment
	["The {area:1219}"] = "{area:1219}",

	-- Step 18: Ursolan
	-- {area:1225} Ursolan · {npc:235909} Furze · {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["Ride north up the road to {area:1225}. {npc:235909} sits on the camp's south-east side; {npc:236573} and {npc:235906} stand together on its west side."] = "Поезжайте по дороге на север. Ваша цель — {area:1225}. {npc:235909} сидит в юго-восточной части лагеря, а {npc:236573} и {npc:235906} стоят рядом в западной части.",

	-- Step 19: The Legashi Cauldron
	-- {object:506307} Legashi Cauldron (no name in this language: may be words)
	["The {object:506307}"] = "{object:506307}",
	-- {area:1219} Legashi Encampment
	["Ride east to the {area:1219}: the satyrs' cauldron stands in the middle of their camp."] = "Поезжайте на восток. Ваша цель — {area:1219}. Котел сатиров стоит в центре лагеря.",

	-- Step 20: The Legashi Encampment
	["Any of the encampment's satyrs may carry the recipe."] = "Рецепт может выпасть с любого сатира в лагере.",

	-- Step 22: Satyrweed
	-- plural, as words: Satyrweed Brambles = {object:507746} Satyrweed Bramble
	["The Satyrweed Brambles grow all around the encampment."] = "Кусты сатир-травы растут вокруг всего лагеря.",

	-- Step 23: Korsa
	-- {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["East to the {area:16234}: {npc:236770}, the missing Blackmaw scout, waits outside it."] = "Двигайтесь на восток. Ваша цель — {area:16234}. Снаружи ждет {npc:236770}, пропавший разведчик Черночревов.",

	-- Step 24: Graal
	-- {npc:237007} Graal · {npc:235892} Prince Halanox
	["{npc:237007} is held at the north end of the stronghold: free {npc:237007} and see the breakout through. Careful: {npc:235892} (55, elite) stands just south of there, around 67,19."] = "На северном краю оплота в плену находится {npc:237007}. Помогите пленнику освободиться и проследите, чтобы {npc:237007} благополучно выбрался. Осторожно: чуть южнее, примерно на 67, 19, стоит {npc:235892} (55, элита).",

	-- Step 25: The Legashi Stronghold: kill these as you meet them
	-- {area:16234} Legashi Stronghold
	["The {area:16234}: kill these as you meet them"] = "{area:16234}: убивайте этих противников по пути",
	-- {npc:235892} Prince Halanox
	["The Hellraisers, Soulstealers and Blackguards (53-54) hold the stronghold. Careful: {npc:235892} (55, elite) stands at its north-east end, around 67,19: leave him be."] = "В оплоте засели заклинатели ада, похитители душ и черные стражи (53–54). Осторожно: на северо-восточном краю, примерно на 67, 19, стоит {npc:235892} (55, элита). Не трогайте его.",

	-- Step 26: Master Feardred
	-- {quest:86777} Master Feardred · {item:235471} Fel Mote
	["{quest:86777} (53) walks the stronghold's south side; the {item:235471} floats nearby."] = "{quest:86777} (53) ходит по южной части оплота. Рядом парит {item:235471}.",

	-- Step 28: The Legashi Cauldron
	["Back west to the cauldron."] = "Вернитесь на запад к котлу.",

	-- Step 29: Ursolan
	-- {area:1225} Ursolan
	["Back west to {area:1225}."] = "Возвращайтесь на запад. Ваша цель — {area:1225}.",
	-- {npc:11555} Gorn One Eye · {faction:576} Timbermaw Hold
	["For {npc:11555} in {faction:576}, at the end of this part"] = "В конце этой части получатель — {npc:11555} из фракции {faction:576}",

	-- Step 30: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "Мохоногие олени",
	-- {area:1225} Ursolan · {item:235509} Satyrweed Tincture
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser · Thunderhead Skystormers = {npc:6378} Thunderhead Skystormer
	["The Mosshoof Coursers (52-53) and Thunderhead Skystormers (50-52) graze just east of {area:1225}, and the {item:235509} works on one brought low, three times."] = "Чуть восточнее поселения {area:1225} пасутся мохоногие олени (52–53) и громоголовые крыловоины (50–52). Оставьте зверю мало здоровья и примените предмет {item:235509}. Сделайте так трижды.",

	-- Step 32: Furze
	-- {npc:235909} Furze
	["Give {npc:235909} the panacea."] = "Передайте панацею. Получатель — {npc:235909}.",

	-- Step 34: To Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["To {area:1769}"] = "Путь в крепость: {area:1769}",
	-- {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:1998} Talonbranch Glade
	["Back to {zone:1448}: fly to {area:1997} (Horde) or {area:1998} (Alliance) and ride north up the road to the {zone:1448} mouth of the tunnel."] = "Вернитесь в зону {zone:1448}. Летите до точки {area:1997} (Орда) или {area:1998} (Альянс), затем поезжайте по дороге на север до входа в туннель со стороны зоны {zone:1448}.",

	-- Step 35: Gorn One Eye
	-- {npc:11555} Gorn One Eye · {npc:11558} Kernda · {npc:11557} Meilosh
	["{npc:11555} stands just inside the tunnel, by {npc:11558} and {npc:11557}."] = "{npc:11555} стоит в туннеле сразу за входом. Рядом стоят {npc:11558} и {npc:11557}.",

	-- Step 36: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw
	["{npc:9462} (55-56) leads the Deadwood of Felpaw Village, just west of the tunnel."] = "{npc:9462} (55–56) возглавляет фурболгов Мертвого Леса в деревне Сквернолапов, чуть западнее туннеля.",

	-- Step 38: Blackmaw Counter-Offensive
	-- {npc:11555} Gorn One Eye · {zone:1447} Azshara · {npc:235892} Prince Halanox
	["{npc:11555}'s next task sends you back to {zone:1447} against {npc:235892}, a level 55 elite: grouping up is advised."] = "{npc:11555} даст следующее задание и отправит вас обратно в зону {zone:1447}. Ваша цель — {npc:235892}, элитный противник 55-го уровня. Лучше собрать группу.",

	-- Step 39: Prince Halanox
	-- {npc:235892} Prince Halanox · {area:16234} Legashi Stronghold · {area:1225} Ursolan
	["{npc:235892} is elite (level 55) and waits in the {area:16234}, east of {area:1225}: grouping up is advised."] = "{npc:235892} — элитный противник 55-го уровня. Он ждет в локации {area:16234}, к востоку от поселения {area:1225}. Лучше собрать группу.",
	-- {item:235518} Timbermaw War Banner
	["{item:235518}: where players' recordings saw the objective done"] = "{item:235518}: здесь, судя по записям игроков, удалось выполнить задачу",

	-- Step 40: Gatekeeper Rageroar
	-- {area:1225} Ursolan · {npc:236573} Gatekeeper Rageroar · {area:1216} Blackmaw Hold
	["Back west to {area:1225}. {npc:236573} takes the victory and then offers Blackmaw Reclamation, the {area:1216} dungeon quest."] = "Возвращайтесь на запад. Ваша цель — {area:1225}. Доложите о победе: вас ждет {npc:236573}. Затем он предложит «Возвращение земель Черночревов» — задание для подземелья {area:1216}.",

	-- Step 41: Winterfall Village
	-- {area:2244} Winterfall Village · {zone:1452} Winterspring · {area:2255} Everlook · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall
	["{area:2244} lies in the east of {zone:1452}, just past {area:2255}. The Shamans, Den Watchers and Ursas share their spawn points, so kill every furbolg in the village to make the ones you need appear; more Ursas walk the ridge just south-west of the village. {npc:10199} (rare) and {npc:10738}, in the cave at the back, give 25 until Exalted. Alliance: the Wintersaber Trainers' Winterfall Intrusion asks for the same Shamans and Ursas."] = "{area:2244} находится на востоке зоны {zone:1452}, сразу за городом {area:2255}. Шаманы, дозорные логова и урсы появляются в одних и тех же местах. Убивайте всех фурболгов в деревне, чтобы на их месте появлялись нужные вам. Ещё несколько урс ходят по гребню чуть юго-западнее деревни. В пещере в глубине деревни вас ждут {npc:10199} (редкий) и {npc:10738}: за каждого дают по 25 репутации вплоть до превознесения. Альянс: те же шаманы и урсы нужны для задания «Вторжение племени Зимней Спячки» у укротителей ледопардов.",
	-- {npc:10199} Grizzle Snowpaw
	["{npc:10199}, rare"] = "{npc:10199} (редкий)",
	-- {npc:10738} High Chief Winterfall
	["{npc:10738}, elite"] = "{npc:10738} (элита)",

	-- Step 42: Back to Salfa
	-- {npc:11556} Salfa
	["Back to {npc:11556}"] = "Вернитесь: {npc:11556}",
	-- {quest:8466} Feathers for Grazle · {quest:8467} Feathers for Nafien · {quest:8469} Beads for Salfa · {item:21383} Winterfall Spirit Beads
	["{quest:8466}, {quest:8467} and {quest:8469} are open now, so {item:21383} start dropping: 50 reputation for 5 feathers or 5 beads, as often as you like. Do not hand them in yet."] = "Теперь доступны задания {quest:8466}, {quest:8467} и {quest:8469}, так что начинают выпадать {item:21383}. За каждые 5 перьев или 5 бус дают 50 репутации, число сдач не ограничено. Пока не сдавайте ни перья, ни бусы.",

	-- Step 43: Neutral to Friendly
	["Neutral to Friendly"] = "«Равнодушие» — «Дружелюбие»",
	["Neutral to Friendly is 3,000: 600 kills. Keep all feathers and beads."] = "От равнодушия до дружелюбия — 3 000 репутации: 600 убийств. Сохраняйте все перья и бусы.",

	-- Step 44: Meilosh
	-- {npc:11557} Meilosh · {zone:1448} Felwood · {item:13484} Recipe: Transmute Earth to Water · {item:22392} Formula: Enchant 2H Weapon - Agility · {item:20253} Pattern: Warbear Harness · {item:15065} Warbear Woolies · {quest:6031} Runecloth · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["{npc:11557} stands in the tunnel, near its {zone:1448} mouth. From Friendly he sells: {item:13484} (1 gold 50 silver), {item:22392} (2 gold 50 silver), {item:20253} (1 gold 60 silver) and {item:15065} (2 gold). He also takes 30 {quest:6031} once for 100 reputation and a choice of shoulders or gauntlets, and Tailors with skill 290 can bring him 2 {item:14342} for 100 more and the {item:15802} pattern."] = "{npc:11557} стоит в туннеле у входа со стороны зоны {zone:1448}. С дружелюбия у него в продаже: {item:13484} (1 золотой 50 серебряных), {item:22392} (2 золотых 50 серебряных), {item:20253} (1 золотой 60 серебряных) и {item:15065} (2 золотых). По заданию {quest:6031} ему можно один раз сдать 30 кусков рунной ткани за 100 репутации и наплечники или рукавицы на выбор. Портным с навыком 290 он даст ещё 100 репутации и научит шить по выкройке «{item:15802}», если принести материал: {item:14342} (2 шт.).",

	-- Step 45: Runecloth for Meilosh
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	["{quest:6031} for {npc:11557}"] = "{quest:6031}: принимает {npc:11557}",
	-- {quest:6031} Runecloth
	["{quest:6031} drops from the humanoids of the level 50-60 zones, the Deadwood and Winterfall furbolgs among them."] = "{quest:6031} выпадает с гуманоидов в зонах 50–60-го уровней, в том числе с фурболгов племён Мертвого Леса и Зимней Спячки.",

	-- Step 46: Sacred Cloth
	-- {npc:11557} Meilosh · {item:14342} Mooncloth · {item:15802} Mooncloth Boots
	["Tailors with skill 290: {npc:11557} takes 2 {item:14342} once for 100 reputation and teaches the {item:15802}."] = "Портным с навыком 290: {npc:11557} один раз примет материал «{item:14342}» (2 шт.), даст 100 репутации и научит шить по выкройке «{item:15802}».",

	-- Step 47: Friendly to Honored
	["Friendly to Honored"] = "«Дружелюбие» — «Уважение»",
	-- {npc:11557} Meilosh · {item:19445} Formula: Enchant Weapon - Agility · {item:19202} Pattern: Heavy Timbermaw Belt · {item:19044} Might of the Timbermaw · {skill:165} Leatherworking · {item:19047} Wisdom of the Timbermaw · {skill:197} Tailoring
	["Friendly to Honored is 6,000: 1,200 kills. Keep all feathers and beads. Honored opens at {npc:11557}: {item:19445} (3 gold), and for 2 gold 20 silver each {item:19202} and {item:19044} ({skill:165}) and {item:19047} ({skill:197})."] = "От дружелюбия до уважения — 6 000 репутации: 1 200 убийств. Сохраняйте все перья и бусы. С уважения {npc:11557} продаёт {item:19445} за 3 золотых. По 2 золотых 20 серебряных стоят {item:19202} и {item:19044} ({skill:165}), а также {item:19047} ({skill:197}).",

	-- Step 48: Honored to Revered
	["Honored to Revered"] = "«Уважение» — «Почтение»",
	["Honored to Revered is 12,000: 2,400 kills, the last ones that count. Kills stop at 11,999 of 12,000 Honored and never tip you into Revered: when they stop, hand in one set of 5 feathers or beads to cross over. Saving every feather and bead pays off now: about 4,800 kills from the start to the end of Honored leave you with about 2,100 feathers and beads, and that is all of Revered to Exalted. Turning them in early would cost you about 2,400 more kills."] = "От уважения до почтения — 12 000 репутации: последние 2 400 убийств, за которые дают репутацию. На отметке 11 999 из 12 000 уважения убийства перестанут давать репутацию. Чтобы перейти к почтению, сдайте 5 перьев или 5 бус. Вот зачем стоило всё сохранять: примерно за 4 800 убийств с самого начала до конца уважения у вас наберётся в общей сложности около 2 100 перьев и бус. Этого хватит на весь путь от почтения до превознесения. Если сдавать их раньше, потребуется примерно на 2 400 убийств больше.",
	-- {item:19445} Formula: Enchant Weapon - Agility · {skill:333} Enchanting
	["{item:19445} ({skill:333}), 3 gold"] = "{item:19445} ({skill:333}) — 3 золотых",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: once your kills stop, 5 feathers into Revered"] = "{quest:8467}: когда убийства перестанут давать репутацию, сдайте 5 перьев для перехода к почтению",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: or 5 beads"] = "{quest:8469}: или сдайте 5 бус",

	-- Step 49: Revered to Exalted
	["Revered to Exalted"] = "От «Почтения» до «Превознесения»",
	-- {npc:15395} Nafien · {npc:11554} Grazle · {npc:11556} Salfa · {npc:14342} Ragepaw · {npc:10199} Grizzle Snowpaw · {npc:10738} High Chief Winterfall · {npc:11557} Meilosh · {item:19204} Pattern: Heavy Timbermaw Boots · {item:19049} Timbermaw Brawlers · {skill:165} Leatherworking · {item:19050} Mantle of the Timbermaw · {skill:197} Tailoring
	["Kills stopped at the end of Honored. Revered to Exalted is 21,000: 420 turn-ins, 2,100 feathers and beads. Hand in the feathers to {npc:15395} at the tunnel or {npc:11554} in the south, the beads to {npc:11556}, five at a time. The named furbolgs (Ror, Bloodmaw, {npc:14342}, {npc:10199}, {npc:10738}) still count. Revered opens at {npc:11557}, for 4 gold each: {item:19204} and {item:19049} ({skill:165}) and {item:19050} ({skill:197})."] = "В конце уважения обычные убийства перестали давать репутацию. От почтения до превознесения — 21 000 репутации: 420 сдач, всего 2 100 перьев и бус. Сдавайте по пять за раз: перья принимают {npc:15395} у туннеля и {npc:11554} на юге, а бусы — {npc:11556}. Именные фурболги по-прежнему дают репутацию: Рор, Кровавая Утроба, {npc:14342}, {npc:10199}, {npc:10738}. С почтения {npc:11557} продаёт по 4 золотых за штуку: {item:19204} и {item:19049} ({skill:165}), а также {item:19050} ({skill:197}).",
	-- {quest:8467} Feathers for Nafien
	["{quest:8467}: 5 feathers, 50 reputation"] = "{quest:8467}: 5 перьев за 50 репутации",
	-- {quest:8466} Feathers for Grazle
	["{quest:8466}: 5 feathers, 50 reputation"] = "{quest:8466}: 5 перьев за 50 репутации",
	-- {quest:8469} Beads for Salfa
	["{quest:8469}: 5 beads, 50 reputation"] = "{quest:8469}: 5 бус за 50 репутации",

	-- Step 50: The Root of All Evil
	-- {npc:11555} Gorn One Eye · {npc:11557} Meilosh · {quest:8481} The Root of All Evil · {item:21144} Demon Summoning Torch · {npc:10738} High Chief Winterfall · {npc:15623} Xandivious · {item:21326} Defender of the Timbermaw
	["At Exalted, {npc:11555}, in the tunnel by {npc:11557}, gives {quest:8481}: his {item:21144}, planted in the mouth of {npc:10738}'s cave, calls the demon {npc:15623} (level 62, elite, a group's fight). The reward is {item:21326}, a trinket that calls a Timbermaw ally, and 200 reputation."] = "При превознесении {npc:11555} даёт задание {quest:8481}. Он стоит в туннеле, рядом с ним — {npc:11557}. Он выдаст вам {item:21144}. Установите факел у входа в пещеру, где обитает {npc:10738}. Появится демон {npc:15623} (62-й уровень, элита; соберите группу). Награда: 200 репутации и {item:21326} — аксессуар, призывающий союзника из племени Древобрюхов.",

	-- Step 51: Xandivious
	-- {area:2244} Winterfall Village · {npc:15623} Xandivious
	["{area:2244}, the cave at the back, with furbolgs around its mouth. The torch planted there calls {npc:15623}, and the Essence is in his Demon Bag."] = "{area:2244}: пещера в глубине деревни, у входа стоят фурболги. Установите там факел, и появится {npc:15623}. Сущность лежит в его демонической сумке.",
	-- {npc:15623} Xandivious
	["{npc:15623}, 25 reputation"] = "{npc:15623} — 25 репутации",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Alternate Deadwood feathers ({npc:15395}) and Winterfall beads ({npc:11556}), whichever camp is less crowded."] = "Чередуйте перья Мертвого Леса ({npc:15395}) и бусины Зимней Спячки ({npc:11556}) — где лагерь свободнее.",
	-- ["Deadwood furbolgs (level 48-50) camp at the southern end of {zone:1448}. Keep every {item:21377} they drop: {npc:11554} and {npc:15395} take them later."] = "Фурболги из племени Мертвого Леса (уровень 48-50) стоят лагерем на южном краю зоны {zone:1448}. Сохраняйте каждый выпавший {item:21377}: позже их примут {npc:11554} и {npc:15395}.",
	-- ["Feathers and beads to Friendly"] = "Перья и бусины до дружелюбия",
	-- ["Feathers for {npc:11554} and Feathers for {npc:15395} (Deadwood Headdress Feathers) and Beads for {npc:11556} ({item:21383}) repeat as often as you like; every Deadwood or Winterfall kill counts as well. {area:2244} is the densest bead spot."] = "«Перья для Гразла» ({npc:11554}), «Перья для Нафиэна» ({npc:15395}) (перья из головного убора Мертвого Леса) и «Бусы для Сальфы» ({npc:11556}; {item:21383}) повторяются сколько угодно; каждое убийство фурболга Мертвого Леса или Зимней Спячки тоже идет в зачет. {area:2244} — лучшее место для бусин.",
	-- ["Feathers to Honored"] = "Перья до уважения",
	-- ["Go through {faction:576} to its {zone:1452} exit; {npc:11556} stands just outside. The quests and kills so far usually reach Unfriendly, and then the Timbermaw let you pass. If they still show red, kill more Deadwood by the tunnel first."] = "Пройдите через туннель ({faction:576}) к выходу в {zone:1452}; {npc:11556} стоит сразу снаружи. Задания и убийства к этому моменту обычно дают неприязнь, и тогда Древобрюхи пропускают вас. Если они все еще красные, сначала убейте больше фурболгов Мертвого Леса у туннеля.",
	-- ["Keep turning in feathers and beads until Exalted."] = "Сдавайте перья и бусины до превознесения.",
	-- ["The northern Deadwood (level 53-55) camp just south of the tunnel. They drop feathers about half the time: the best feather spot. {npc:9462} gives 15 until Exalted."] = "Северные фурболги из племени Мертвого Леса (уровень 53-55) стоят лагерем чуть южнее туннеля. Перья с них падают примерно в половине случаев: лучшее место для перьев. {npc:9462} дает по 15 вплоть до превознесения.",
	-- ["The northern Deadwood camps by the tunnel are the densest feather spot (35% drop chance there). Hand feathers to {npc:15395} at the tunnel, or to {npc:11554} in the south."] = "Северные лагеря Мертвого Леса у туннеля — лучшее место для перьев (там шанс 35%). Сдавайте перья: {npc:15395} у туннеля или {npc:11554} на юге.",
	-- ["{area:2244} sits on the eastern side of {zone:1452}. Keep every {item:21383} you loot: {npc:11556} takes them."] = "{area:2244} — на восточной стороне зоны {zone:1452}. Сохраняйте каждый добытый предмет {item:21383}: их принимает {npc:11556}.",
	-- ["{faction:576} starts out Hostile, and its furbolgs in the tunnels attack until you reach Unfriendly. Every Deadwood and Winterfall furbolg you kill raises it, so the quests below pay twice. Forever's Legacy Diplomat perk increases reputation gains."] = "{faction:576}: репутация начинается с враждебности, и фурболги в туннелях нападают, пока вы не достигнете неприязни. Каждый убитый фурболг из племен Мертвого Леса и Зимней Спячки повышает ее, так что задания ниже окупаются дважды. Бонус наследия Forever «Дипломат» увеличивает получаемую репутацию.",
	-- ["{faction:576} to Exalted"] = "{faction:576}: до превознесения",
	-- ["{faction:576} to Revered"] = "{faction:576}: до почтения",
	-- ["{npc:11556}: Beads for {npc:11556}"] = "{npc:11556}: «Бусы для Сальфы» ({npc:11556})",
	-- ["{npc:15395} waits in northern {zone:1448} at the tunnel into {faction:576}."] = "{npc:15395} ждет на севере зоны {zone:1448} у туннеля: {faction:576}.",
	-- ["{npc:15395}: Feathers for {npc:15395}"] = "{npc:15395}: «Перья для Нафиэна» ({npc:15395})",
}
