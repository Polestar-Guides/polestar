-- Russian (ruRU): the guide forever/horde/50-60/04-azshara (forever/horde/50-60/04-azshara.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:1237} Valormok · {zone:1448} Felwood · {area:340} Kargath · {zone:1427} Searing Gorge · {zone:1428} Burning Steppes · {zone:1435} Swamp of Sorrows · {zone:1419} Blasted Lands · {zone:1458} Undercity · {area:199} Felstone Field
	["{area:1237} and {zone:1448} first, then {area:340} and one south-to-north Eastern Kingdoms sweep through {zone:1427}, {zone:1428}, {zone:1435}, {zone:1419}, {zone:1458} and {area:199}."] = "Сначала {area:1237} и {zone:1448}, затем {area:340}. Дальше пройдите Восточные королевства с юга на север за один заход: {zone:1427}, {zone:1428}, {zone:1435}, {zone:1419}, {zone:1458} и {area:199}.",

	-- Step 1: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Летите сюда: {area:1637}",

	-- Step 2: Belgrom Rockmaul
	-- {area:1637} Orgrimmar · {zone:1448} Felwood · {zone:1456} Thunder Bluff · {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:8659} Jes'rimon · {object:172959} The Drag
	["Hearth back to {area:1637} (bound on the {zone:1448} guide), or fly from {zone:1456} if your Hearthstone is cooling down. {npc:3326} stands in the {object:172960} and {npc:8659} upstairs in {object:172959}."] = "Вернитесь в город {area:1637} камнем возвращения: вы привязали его там в гайде «{zone:1448}». Если камень еще не готов, летите из города {zone:1456}. В районе {object:172960} стоит {npc:3326}, а в районе {object:172959} наверху вас ждет {npc:8659}.",
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow
	["{npc:3326}, the {object:172960}"] = "{npc:3326}, {object:172960}",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, наверху в районе {object:172959}",
	-- {npc:8659} Jes'rimon · {quest:3563} Jes'rimon's Payment to Jediga · {area:1237} Valormok
	["{npc:8659}: {quest:3563}, turned in on this guide's {area:1237} stop"] = "{npc:8659}: примите «{quest:3563}». Сдайте задание на остановке «{area:1237}» в этом гайде.",

	-- Step 3: Jes'rimon: Payment
	-- {npc:8659} Jes'rimon
	["{npc:8659}: Payment"] = "{npc:8659}: плата",

	-- Step 6: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010} works in the Drag."] = "{npc:7010} работает в Волоке.",

	-- Step 7: Zilzibin Drumlore
	-- {quest:4494} March of the Silithid · {npc:7010} Zilzibin Drumlore · {area:976} Gadgetzan · {zone:1451} Silithus
	-- was: ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1423} guide's way to Un'Goro."] = "Только если задание {quest:4494} еще не выполнено: {npc:7010} работает в Волоке. Пестлезугг принимает его в месте {area:976} по пути в Ун'Горо в гайде по зоне {zone:1423}."
	["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1451} guide's first stop."] = "Только если вы еще не выполнили «{quest:4494}»: {npc:7010} работает на Волоке. Задание принимает Пестычинс в городе {area:976} на первой остановке гайда «{zone:1451}».",

	-- Step 8: Vehena
	-- {object:172961} Valley of Spirits
	["In the {object:172961}. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "Район — {object:172961}. На каждое пожертвование нужно 60 единиц шерсти, шелка или магической ткани из ваших сумок. Сдайте то, что есть, остальное пропустите.",

	-- Step 9: Rashona Straglash
	-- {object:172958} Valley of Honor
	["In the {object:172958}."] = "Ориентир: {object:172958}.",
	-- {item:14047} Runecloth
	["Both {item:14047} donations are handed in later in the route: save sixty {item:14047} for each if you want them."] = "Оба пожертвования тканью «{item:14047}» сдаются позже по маршруту. Если хотите их сдать, отложите по 60 единиц ткани «{item:14047}» на каждое.",

	-- Step 10: Paladin trainer
	["Paladin trainer"] = "Учитель паладинов",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {zone:1454} Orgrimmar
	["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{npc:246344} – здесь: {zone:1456}; в городе {zone:1454} нет учителя паладинов",

	-- Step 11: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "Летите сюда: {area:1237}",
	-- {area:1237} Valormok · {npc:8587} Jediga · {object:3202} Grom'gol
	["Fly north to {area:1237} for {npc:8587}'s payments and the level 54-55 Kalimdor loop before taking the {object:3202} zeppelin, so Eastern Kingdoms and the Plaguelands run cleanly on-level."] = "Летите на север: ваша цель — {area:1237}. Там плату принимает {npc:8587}. Пройдите круг по Калимдору на 54–55-м уровне и только потом садитесь на дирижабль до базы {object:3202}. Так вы попадете в Восточные королевства и Чумные земли на подходящем уровне.",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Распорядитель полетов: {zone:1454}",

	-- Step 12: Jediga: Payments
	-- {npc:8587} Jediga
	["{npc:8587}: Payments"] = "{npc:8587}: платежи",
	-- {npc:8659} Jes'rimon · {npc:8587} Jediga · {area:1237} Valormok · {npc:8578} Magus Rimtori · {area:1220} Thalassian Base Camp · {zone:1448} Felwood
	["Hand Magatha's and {npc:8659}'s payments back to {npc:8587} in {area:1237}, then finish {npc:8578} east at {area:1220} before riding west into {zone:1448}."] = "Магата и {npc:8659} передали плату. Ее ждет {npc:8587} в локации {area:1237}. Затем езжайте на восток: ваша цель — {npc:8578} в лагере {area:1220}. Убейте ее, прежде чем ехать на запад в зону {zone:1448}.",
	-- {npc:8587} Jediga
	["{npc:8587}: Magatha's Payment"] = "{npc:8587}: плата Магаты",
	-- {npc:8587} Jediga · {npc:8659} Jes'rimon
	["{npc:8587}: {npc:8659}'s Payment"] = "{npc:8587}: плата, которую передал {npc:8659}",

	-- Step 13: Magus Rimtori
	-- {area:1220} Thalassian Base Camp · {item:249390} Seals of the Sin'dorei · {npc:8578} Magus Rimtori · {npc:250023} Blackmaw Thrall
	["Ride east to {area:1220} now that you are 54+. The {item:249390} at one of the camp's tall crystals on the eastern side draw {npc:8578} (55), well clear of the {npc:250023} to the west. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead."] = "Теперь, когда у вас 54-й уровень или выше, езжайте на восток в локацию {area:1220}. На восточной стороне лагеря используйте {item:249390} у одного из высоких кристаллов, чтобы вызвать {npc:8578} (55) вдали от {npc:250023} на западе. Нужный кристалл выбирается случайно: каждый из двух других вместо нее призовет враждебного инфернала.",
	-- {npc:8578} Magus Rimtori
	["{npc:8578} (55) comes to the explosion and drops her head"] = "На взрыв придет {npc:8578} (55). Убейте ее и заберите голову.",

	-- Step 14: Ag'tor Bloodfist
	-- {area:1237} Valormok · {zone:1448} Felwood
	["Ride west back to {area:1237} to turn in Rimtori's head, then ride west into {zone:1448}."] = "Возвращайтесь на запад: ваша цель — {area:1237}. Сдайте там голову Римтори и продолжайте путь на запад в зону {zone:1448}.",

	-- Step 15: Ag'tor Bloodfist: Revenge Exacted
	-- {npc:8576} Ag'tor Bloodfist · {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, для NPC {npc:4485} ({zone:1454})",

	-- Step 16: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride west out of {zone:1447} through northern {zone:1440} and up into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "Выезжайте из зоны {zone:1447} на запад, пересеките северную часть зоны {zone:1440} и направляйтесь на север в зону {zone:1448}. {area:2479} — лагерь друидов сразу за границей.",
	-- {npc:10922} Greta Mosshoof · {zone:1413} Barrens
	["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "{npc:10922}: очищенная вода от Ислен из зоны {zone:1413}",

	-- Step 17: Greta Mosshoof: Dousing the Flames
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: Dousing the Flames"] = "{npc:10922}: тушение пламени",
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: catch-up if 5159 was handed in earlier"] = "{npc:10922}: если вы уже сдали 5159, возьмите продолжение",

	-- Step 18: Dousing the Flames of Protection
	-- {area:1770} Shadow Hold · {item:12906} Purified Moonwell Water
	["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770} кишит бойцами Совета Теней 53–55-го уровня. Они часто вступают в бой целыми группами, и многие умеют оглушать. Чтобы погасить жаровни, используйте предмет «{item:12906}», который дала Грета.",
	["Below ground"] = "Под землей",

	-- Step 19: Greta Mosshoof
	-- {quest:5242} A Final Blow · {area:1770} Shadow Hold
	["Back south to the Sanctuary, a short ride; keep {quest:5242} for the next guide's {area:1770} clear at 56+."] = "Возвращайтесь на юг в святилище, ехать недалеко. Оставьте «{quest:5242}» до следующего гайда: на 56-м уровне или выше вы зачистите локацию {area:1770}.",

	-- Step 20: Dreka'Sur
	-- {area:1997} Bloodvenom Post · {npc:9464} Overlord Ror · {npc:9620} Dreka'Sur · {area:493} Moonglade · {zone:1452} Winterspring
	["Ride north past {area:1997}: hand {npc:9464}'s tusks to {npc:9620} before continuing to {area:493} and {zone:1452}."] = "Езжайте на север мимо локации {area:1997}. Клыки, которые оставил {npc:9464}, принимает {npc:9620}. Сдайте их, прежде чем продолжать путь в локации {area:493} и {zone:1452}.",
	-- {npc:9620} Dreka'Sur · {npc:9464} Overlord Ror
	["{npc:9620}: {npc:9464}'s tusks"] = "{npc:9620}: клыки, которые оставил {npc:9464}",

	-- Step 21: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "Перелёт: {area:493}",
	-- {area:493} Moonglade · {area:1997} Bloodvenom Post · {zone:1448} Felwood · {area:1769} Timbermaw Hold
	["You have the {area:493} flight path: fly straight north from {area:1997} instead of riding back up {zone:1448} through {area:1769}."] = "Маршрут полета «{area:493}» уже открыт. Летите прямо на север из локации {area:1997}, вместо того чтобы ехать обратно на север по зоне {zone:1448} через локацию {area:1769}.",

	-- Step 23: Rabine Saturna
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:11801} Rabine Saturna · {area:2361} Nighthaven · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul · {zone:2482} Mount Hyjal
	["Take the {area:493} branch of {area:1769}. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it (you also pass her again at 58+ on {zone:2482}'s {area:493} stop)."] = "Внутри {area:1769} выберите ответвление в сторону зоны {area:493}. Вас ждёт {npc:11801} в поселении {area:2361}.\n{npc:11801} предлагает задание {quest:5527} с 56-го уровня, но только если вы хотя бы раз заходили в подземелье {area:2577}. Если задания нет, продолжайте без него. Вы ещё раз проедете мимо на уровне 58+, когда по маршруту зоны {zone:2482} сделаете остановку в зоне {area:493}.",

	-- Step 24: Rabine Saturna
	-- {zone:1451} Silithus
	["Both quests lead to {zone:1451}: keep them."] = "Оба задания ведут в край {zone:1451}: сохраните их.",

	-- Step 25: Rabine Saturna: Wasteland
	-- {quest:1123} Rabine Saturna
	["{quest:1123}: catch-up if 1123 was handed in earlier"] = "{quest:1123}: наверстайте пропущенное, если задание 1123 уже сдано",

	-- Step 26: Faustron
	-- {area:493} Moonglade · {area:656} Lake Elune'ara · {npc:12740} Faustron · {zone:2482} Mount Hyjal
	["Before leaving {area:493}, ride to the south-western edge of {area:656} and learn the flight path from {npc:12740} so {zone:2482} can fly straight back here."] = "Прежде чем покинуть зону {area:493}, поезжайте на юго-западный берег водоёма {area:656}. Там вас ждёт {npc:12740}. Откройте маршрут полета, чтобы при прохождении зоны {zone:2482} можно было прилететь прямо сюда.",

	-- Step 28: Donova Snowden
	-- {zone:1452} Winterspring · {area:2246} Frostfire Hot Springs · {npc:9298} Donova Snowden · {zone:1451} Silithus
	["From the tunnel's {zone:1452} exit, ride south to {area:2246}. Leave Meet at the Grave for your return to {npc:9298} right before {zone:1451}."] = "Выезжайте из туннеля со стороны зоны {zone:1452} и направляйтесь на юг в район {area:2246}. Отложите задание «Встречаемся на кладбище» на потом: прямо перед переходом в зону {zone:1451} вас снова ждёт {npc:9298}.",

	-- Step 29: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: убивайте их по пути",
	-- {item:14047} Runecloth
	["Pathfinders and Totemics share the furbolg camps around the hot springs. Kill Totemics first and save every {item:14047} you loot for Meilosh."] = "Землепроходцы и тотемисты встречаются в одних и тех же лагерях фурболгов вокруг горячих источников. В первую очередь убивайте тотемистов. Сохраняйте всю добытую ткань {item:14047} для Мелиоша.",
	-- {item:12771} Empty Firewater Flask · {area:2246} Frostfire Hot Springs
	["{item:12771}: about one Winterfall furbolg in ten at {area:2246} carries one; keep killing Pathfinders and Totemics until it drops"] = "{item:12771} выпадает примерно с каждого десятого фурболга племени Зимней Спячки в районе {area:2246}. Убивайте землепроходцев и тотемистов, пока не найдёте флягу.",
	-- {quest:8471} Winterfall Ritual Totem
	["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, редкая добыча с фурболгов Зимней Спячки",

	-- Step 30: Donova Snowden: Winterfall Firewater
	-- {item:12771} Empty Firewater Flask · {npc:9298} Donova Snowden · {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron
	["Hand the {item:12771} to {npc:9298} right beside the hot springs, then dip through {area:1769} to the {object:176091} before tackling the level 55-56 Den Watchers at 54+."] = "Прямо у горячих источников вас ждёт {npc:9298} — отдайте предмет {item:12771}. Затем проедьте через крепость {area:1769} к котлу {object:176091}. Уже после этого, на уровне 54+, беритесь за дозорных логова 55–56-го уровня.",

	-- Step 31: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {object:176091} Deadwood Cauldron · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Quick dip west through {area:1769} to the {object:176091} in {area:1762}, just outside the {zone:1448} mouth; the Deadwood furbolgs around the cauldron are hostile."] = "Ненадолго сверните на запад через крепость {area:1769}. Сразу за выходом из туннеля со стороны зоны {zone:1448}, в поселении {area:1762}, находится {object:176091}. Фурболги из племени Мертвого Леса вокруг котла враждебны.",

	-- Step 32: Kernda
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {zone:1448} Felwood · {area:1769} Timbermaw Hold
	["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Только если вам выпал {quest:8471} и у вас нейтральная репутация с Древобрюхами: у входа в крепость {area:1769} со стороны зоны {zone:1448} вас ждёт {npc:11558}.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} ходит поблизости. Ищите в пределах круга на карте.",

	-- Step 33: Gorn One Eye
	-- {area:1769} Timbermaw Hold · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw · {zone:1448} Felwood
	["Inside {area:1769}, hand Rageroar's letter to {npc:11555} and take {quest:87346}, right outside the {zone:1448} tunnel mouth."] = "Внутри крепости {area:1769} вас ждёт {npc:11555}, прямо у выхода из туннеля со стороны зоны {zone:1448}. Передайте ему письмо Яростного Рёва и возьмите задание {quest:87346}.",

	-- Step 34: Gorn One Eye: Chieftain Bloodmaw
	-- {npc:11555} Gorn One Eye
	["{npc:11555}: catch-up if 86798 was handed in earlier"] = "{npc:11555}: наверстайте пропущенное, если задание 86798 уже сдано",

	-- Step 35: Chieftain Bloodmaw
	-- {npc:9462} Chieftain Bloodmaw · {area:1762} Felpaw Village · {zone:1448} Felwood
	["{npc:9462} (55-56) stands just north of {area:1762} right outside the {zone:1448} tunnel mouth."] = "{npc:9462} (55–56) стоит чуть севернее поселения {area:1762}, сразу за выходом из туннеля со стороны зоны {zone:1448}.",

	-- Step 36: Timbermaw Hold
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden
	["Step back into {area:1769} to hand Gorn One Eye Bloodmaw's head before crossing east to {npc:9298}."] = "Вернитесь в крепость {area:1769} и отдайте Горну Одноглазу голову Кровавой Утробы. Затем проезжайте на восток, где вас ждёт {npc:9298}.",
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["{npc:11555}, inside {area:1769}"] = "{npc:11555} — внутри {area:1769}",

	-- Step 37: Donova Snowden: Mystery Goo
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs
	["Back through the tunnel to {npc:9298} at {area:2246}."] = "Вернитесь через туннель к горячим источникам {area:2246}. Там вас ждёт {npc:9298}.",
	-- {quest:5086} Toxic Horrors · {zone:1448} Felwood
	["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} – здесь: {zone:1448}, в следующий раз: сохраните задание.",

	-- Step 38: Frostfire Hot Springs: Den Watchers
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: Den Watchers"] = "{area:2246}: дозорные логова",
	-- plural, as words: Winterfall Den Watchers = {npc:7440} Winterfall Den Watcher · Winterfall Shamans = {npc:7439} Winterfall Shaman
	["Work the Winterfall Den Watchers (55-56) along the western edge of the hot springs camp now that you are 54+, staying clear of the higher-level Winterfall Shamans further east."] = "Теперь, на уровне 54+, убивайте дозорных логова из племени Зимней Спячки (55–56) на западной окраине лагеря у горячих источников. Держитесь подальше от шаманов племени Зимней Спячки: они стоят восточнее и выше уровнем.",

	-- Step 39: Donova Snowden: Winterfall
	-- {npc:9298} Donova Snowden
	["{npc:9298}: Winterfall"] = "{npc:9298}: племя Зимней Спячки",

	-- Step 40: Return to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Return to {zone:1454}"] = "Возвращение в город {zone:1454}",
	-- {zone:1454} Orgrimmar · {area:1237} Valormok · {area:2255} Everlook · {area:1997} Bloodvenom Post
	["Hearth back to {zone:1454} (bound at the start of this guide), or fly to {zone:1454} from {area:1237}, {area:2255} or {area:1997} if your Hearthstone is cooling down."] = "Используйте камень возвращения: в начале гайда вы привязали его к городу {zone:1454}. Если камень ещё не готов, летите в город {zone:1454} с одной из точек: {area:1237}, {area:2255} или {area:1997}.",

	-- Step 41: Belgrom Rockmaul: Return to Orgrimmar
	-- {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:4485}: Return to {zone:1454}"] = "{npc:4485}: возвращение в город {zone:1454}",
	-- {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor · {object:3202} Grom'gol
	["Turn in {quest:91531} to {npc:4485} in the {object:172958} before taking the {object:3202} zeppelin."] = "Перед посадкой на дирижабль до базы {object:3202} сдайте задание {quest:91531}. Его принимает {npc:4485} в районе {object:172958}.",

	-- Step 42: Into Durotar
	-- {zone:1411} Durotar
	["Into {zone:1411}"] = "В зону {zone:1411}",

	-- Step 43: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "Дирижабль: {object:3202}",

	-- Step 44: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "Летите сюда: {area:340}",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202}: распорядитель полётов",

	-- Step 45: Kargath
	-- {area:340} Kargath · {zone:1418} Badlands · {npc:9082} Thal'trak Proudtusk · {npc:9079} Hierophant Theodora Mulvadania · {quest:4061} The Rise of the Machines · {zone:1428} Burning Steppes
	["{area:340} is built into the cliffs on the {zone:1418}' west edge. Take {npc:9082}'s quest and {npc:9079}'s {quest:4061} for {zone:1428}."] = "{area:340} выстроен в скалах на западной границе зоны {zone:1418}. Возьмите задания для зоны {zone:1428}: одно предлагает {npc:9082}, а задание {quest:4061} — {npc:9079}.",
	-- {npc:9079} Hierophant Theodora Mulvadania · {zone:1428} Burning Steppes
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["{npc:9079}: War Reavers in {zone:1428}"] = "{npc:9079}: боевые разорители в зоне {zone:1428}",

	-- Step 46: Kargath's poster
	-- {area:340} Kargath
	["{area:340}'s poster"] = "{area:340}: объявление",
	-- {area:1584} Blackrock Depths · {area:254} Blackrock Mountain · {area:340} Kargath
	["For your {area:1584} run, next, on the way through {area:254}: the WANTED poster in {area:340} wants the Anvilrage dwarves inside thinned out."] = "В поселении {area:340} прочтите объявление о розыске перед предстоящим походом в подземелье {area:1584} по пути через гору {area:254}. По объявлению нужно перебить часть дворфов из клана Ярости Горна внутри подземелья.",

	-- Step 47: Thunderheart
	-- {npc:9084} Thunderheart · {area:340} Kargath · {npc:9079} Hierophant Theodora Mulvadania · {quest:3906} Disharmony of Flame · {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths · {area:254} Blackrock Mountain
	["{npc:9084} stands in {area:340} beside the {npc:9079}. His {quest:3906} is {npc:9026} (52, elite), at the {area:1584} portal inside {area:254}, on the way through the mountain: a fight for a group."] = "В поселении {area:340} рядом стоят {npc:9084} и {npc:9079}. Первый даёт задание {quest:3906}. Его цель — {npc:9026} (52, элита). По пути через гору {area:254} вы встретите его у портала в подземелье {area:1584}. Для боя нужна группа.",

	-- Step 48: Into the Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into the {zone:1427}"] = "В край {zone:1427}",
	-- {area:340} Kargath · {zone:1427} Searing Gorge · {npc:8479} Velarok Windblade
	["Take the pass out of {area:340}'s west side into the {zone:1427} and ride west toward {npc:8479} and the western ridge."] = "Покиньте поселение {area:340} с западной стороны и через перевал въезжайте в зону {zone:1427}. Продолжайте на запад, в сторону западного хребта, где вас ждёт {npc:8479}.",

	-- Step 50: The Flame's Casing
	-- plural, as words: Twilight Fire Guards = {npc:5861} Twilight Fire Guard
	["Work the Twilight Fire Guards (48-49) and Geomancers (49-50) at the north-eastern edge of the Twilight camps, well under you now and clear of the higher-level Flamebringer elites further west."] = "На северо-восточной окраине лагерей Сумеречного Молота убивайте сумеречных огнестражей (48–49) и геомантов (49–50). Они уже заметно ниже вас уровнем. Дальше на западе стоят элитные пламяносы более высокого уровня — держитесь от них подальше.",

	-- Step 51: Weathered Etching
	-- {object:441061} Weathered Etching (no name in this language: may be words) · {npc:7506} Bloodmage Lynnore · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["On the western ridge past the Twilight camp, check the {object:441061} for {npc:7506} in the {zone:1419}, visited right after {zone:1428}."] = "На западном хребте за лагерем Сумеречного Молота осмотрите {object:441061}. Это для задания, по которому вас ждёт {npc:7506} в зоне {zone:1419}. Туда вы отправитесь сразу после зоны {zone:1428}.",

	-- Step 53: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "Еще раз выслушайте историю NPC {npc:8479}.",

	-- Step 54: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "Задание «{quest:3453}» лежит на земле у ног NPC {npc:8479}; задание «{quest:3462}» стоит рядом с ним.",

	-- Step 55: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Сторожевые жаровни",

	-- Step 56: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade
	["Back north to {npc:8509} beside {npc:8479}."] = "Вернитесь на север. Вас ждёт {npc:8509}, рядом стоит {npc:8479}.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "В сокровищнице {object:149502} лежит {item:10575}. Сохраните этот предмет: в зоне {zone:1428} он понадобится NPC по имени {npc:9459}.",

	-- Step 57: Into Blackrock Mountain
	-- {area:254} Blackrock Mountain
	["Into {area:254}"] = "Вход в гору {area:254}",
	-- {area:254} Blackrock Mountain
	["Ride south across the gorge to the long bridge into {area:254}. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals."] = "Поезжайте на юг через ущелье к длинному мосту, ведущему внутрь горы {area:254}. Спуститесь по цепным переходам и выйдите через южный выход. Не сворачивайте на дорожки к порталам подземелий.",
	-- {area:254} Blackrock Mountain
	["Bridge into {area:254}"] = "Мост: {area:254}",

	-- Step 58: Overmaster Pyron
	-- {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths
	["With your group: {npc:9026} (52, elite) guards the way to the {area:1584} portal, down the walkways inside the mountain."] = "С группой спуститесь по переходам внутри горы: путь к порталу в подземелье {area:1584} охраняет {npc:9026} (52, элита).",

	-- Step 59: Blackrock Depths
	-- {area:1584} Blackrock Depths · {zone:1428} Burning Steppes
	["{area:1584} is a dungeon for a group of five from about level 48, the biggest in the mountain: its Anvilrage dwarves are this quest's, and you need not go further in than they are. Its portal is deep inside the mountain, down the chain walkways from the bridge.\nInside: the Anvilrage Guardsmen, Wardens and Footmen. Then back out of the portal and on through the mountain's southern exit to the {zone:1428}."] = "{area:1584} – подземелье для группы из пяти игроков примерно с 48-го уровня, самое большое в горе: его дворфы из клана Гнева Наковальни нужны для этого задания, и дальше них заходить не нужно. Его портал – глубоко внутри горы, вниз по цепным мосткам от моста.\nВнутри: стражники, надзиратели и пехотинцы из клана Гнева Наковальни. Затем назад через портал и дальше через южный выход из горы в зону {zone:1428}.",
	-- {quest:4081} KILL ON SIGHT: Dark Iron Dwarves
	["{quest:4081}: the Anvilrage dwarves, inside"] = "{quest:4081}: дворфы из клана Гнева Наковальни, внутри",

	-- Step 60: Flame Crest
	-- {area:252} Blackrock Stronghold · {area:251} Flame Crest
	["The mountain lets you out beside {area:252}, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at {area:251}."] = "Из горы вы выйдете рядом с местом {area:252}, полным орков 55-57 уровня. Езжайте по дороге на восток вдоль северных скал к лагерю Орды ({area:251}).",

	-- Step 61: Sha'ni Proudtusk
	-- {quest:3821} Dreadmaul Rock · {npc:9136} Sha'ni Proudtusk
	["Follow the cliffs south to {quest:3821}, the Firegut ogres' hill. {npc:9136}'s remains lie at its foot."] = "Идите вдоль скал на юг сюда: {quest:3821} – холм огров клана Огненного Чрева. Останки ({npc:9136}) лежат у подножия.",

	-- Step 62: Krom'Grul
	-- {quest:3822} Krom'Grul · {quest:3821} Dreadmaul Rock
	["{quest:3822} (54) walks the caves and mine tunnels of {quest:3821}, not the hill above them: enter through the north-east cave mouth (82.7, 38.9) or the south-west mouth (75.5, 48.0), which lead into the same tunnels. If he isn't home, clear the ogres around the entrances until he comes back."] = "{quest:3822} (54) ходит по пещерам и шахтным туннелям в районе {quest:3821}, а не по холму над ними. Войдите в пещеру с северо-востока (82.7, 38.9) или с юго-запада (75.5, 48.0): оба входа ведут в одни и те же туннели. Если его нет на месте, убивайте огров у входов, пока он не вернётся.",
	-- {quest:3821} Dreadmaul Rock
	["{quest:3821} cave"] = "{quest:3821}: пещера",

	-- Step 63: Cyrus Therepentous
	-- {quest:3821} Dreadmaul Rock · {zone:1428} Burning Steppes · {npc:9459} Cyrus Therepentous · {object:149502} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	["Ride north-east from {quest:3821} to the small cave in the far east of the {zone:1428}. Slip inside {npc:9459}'s cave, open the {object:149502} from the {zone:1427} for its {item:10575}, and tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "Из района {quest:3821} поезжайте на северо-восток к небольшой пещере на дальнем востоке зоны {zone:1428}. Внутри вас ждёт {npc:9459}. Зайдите в пещеру и откройте сокровищницу {object:149502}, которую вы забрали в зоне {zone:1427}: внутри лежит {item:10575}. Ваш собеседник — {npc:9459}: скажите, что принесли доказательство своих деяний. Сражаться с драконом не нужно.\nОсторожно: по холмам вокруг пещеры, где живёт {npc:9459}, бродит Волхан (60, редкий огненный элементаль). Если он поблизости, подождите, пока он пройдёт.",
	-- {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous
	["{item:10575}, from the hoard inside {npc:9459}'s cave"] = "{item:10575}: достаньте из сокровищницы в пещере, где вас ждёт {npc:9459}",
	-- {npc:9459} Cyrus Therepentous · {area:1584} Blackrock Depths
	["{npc:9459}' next errand is in {area:1584}: leave it."] = "{npc:9459} предложит следующее задание для подземелья {area:1584}. Не берите его.",

	-- Step 64: Black Broodlings
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["Black Broodlings"] = "Детеныши черного дракона",
	-- {npc:7047} Black Broodling · {npc:10267} Tinkee Steamboil · {npc:7040} Black Dragonspawn · {npc:7044} Black Drake
	["Bring each {npc:7047} low before capturing its essence with {npc:10267}'s device.\nCareful: Volchan roams the eastern hills. Let him pass and pull broodlings away from the elite {npc:7040} and {npc:7044}."] = "Ваша цель — {npc:7047}. Каждому детенышу сначала оставьте мало здоровья, затем захватите его сущность устройством, которое дала {npc:10267}.\nОсторожно: по восточным холмам бродит Волхан. Дайте ему пройти и выманивайте детенышей подальше от элитных противников: {npc:7040} и {npc:7044}.",

	-- Step 65: War Reavers
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["War Reavers"] = "Боевые разорители",
	-- {area:250} Ruins of Thaurissan · {npc:8978} Thauris Balgarr
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["Hunt War Reavers on the flats east of the {area:250}.\nCareful: watch for {npc:8978} near the ruins. Give him room when pulling a reaver."] = "Охотьтесь на боевых разорителей на равнине к востоку от руин ({area:250}).\nОсторожно: у руин бродит {npc:8978}. Выманивайте разорителей подальше от него.",

	-- Step 66: Tablet of the Seven
	-- {area:250} Ruins of Thaurissan · {quest:4296} Tablet of the Seven
	["Ride west into the {area:250} for the {quest:4296}."] = "Езжайте на запад в {area:250} для задания «{quest:4296}».",

	-- Step 67: Flame Crest
	-- {area:251} Flame Crest
	["Back north-east to {area:251}."] = "Назад на северо-восток сюда: {area:251}.",
	-- {npc:10267} Tinkee Steamboil · {quest:4808} Felnok Steelspring · {area:2255} Everlook
	["{npc:10267}: {quest:4808} in {area:2255}, turned in on 50-60/05's {area:2255} stop"] = "{npc:10267}: задание «{quest:4808}» ведет в {area:2255}. Сдайте его на остановке «{area:2255}» в гайде 50-60/05.",

	-- Step 70: Hierophant Theodora Mulvadania
	-- {npc:9079} Hierophant Theodora Mulvadania · {npc:2921} Lotwil Veriatus
	["{npc:9079}: quick delivery east to {npc:2921}"] = "{npc:9079}: быстрая доставка на восток. Получатель — {npc:2921}.",

	-- Step 71: Lotwil Veriatus
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus
	["Quick ride east from {area:340} to {npc:2921}'s camp, then ride back to the {area:340} flight master."] = "Езжайте из поселения {area:340} на восток до лагеря, где находится {npc:2921}, затем возвращайтесь к распорядителю полетов в поселении {area:340}.",

	-- Step 73: Warlord Goretooth
	-- {area:1584} Blackrock Depths · {npc:9077} Warlord Goretooth · {area:340} Kargath
	["The Anvilrage dwarves of your {area:1584} run: {npc:9077}, in {area:340}."] = "Дворфы из клана Гнева Наковальни из подземелья {area:1584}: {npc:9077}, здесь: {area:340}.",

	-- Step 74: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "Летите сюда: {area:75}",
	-- {area:340} Kargath
	["{area:340} flight master"] = "Распорядитель полетов: {area:340}",

	-- Step 75: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "В место {area:75}",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: take the {object:3202} flight and ride east through {zone:1431} and {zone:1430}. Learn {area:75}'s flight path when you arrive."] = "Если маршрут полета в {area:75} еще не открыт, летите в {object:3202}, затем езжайте на восток через зоны {zone:1431} и {zone:1430}. По прибытии откройте маршрут полета в {area:75}.",

	-- Step 76: Fel'zerul
	["On the top floor"] = "На верхнем этаже",

	-- Step 77: Fallen Hero of the Horde
	-- {zone:1419} Blasted Lands
	["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "Призрачный орк стоит у дороги на границе болота, у входа в каньон, ведущий в {zone:1419}. Выслушайте его историю.",

	-- Step 79: Fallen Hero of the Horde
	-- {npc:7623} Dispatch Commander Ruag · {area:75} Stonard
	["for {npc:7623} in {area:75}"] = "Получатель — {npc:7623}, место — {area:75}",

	-- Step 80: Stonard
	-- {area:75} Stonard · {npc:7643} Bengor · {quest:2623} The Swamp Talker
	["Ride back east to {area:75}: Ruag and {npc:7643} open {quest:2623} (level 50, non-elite) in the south-eastern swamp."] = "Возвращайтесь на восток в {area:75}. Руаг и {npc:7643} откроют задание «{quest:2623}» на юго-востоке болота (цель 50-го уровня, не элитная).",

	-- Step 81: The Swamp Talker
	-- {npc:950} Swamp Talker · {item:8463} Warchief's Orders
	["Ride south-east into the swamp to find {npc:950} (level 50, non-elite) and take back the {item:8463}."] = "Езжайте на юго-восток в болото. Ваша цель — {npc:950} (50-й уровень, не элита). Заберите {item:8463}.",

	-- Step 82: Fallen Hero of the Horde
	-- {npc:10996} Fallen Hero · {zone:1419} Blasted Lands
	["Ride back west to the {npc:10996} by the {zone:1419} canyon and hear the rest of his tale."] = "Возвращайтесь на запад к каньону, ведущему в {zone:1419}. Там вас ждет {npc:10996}. Дослушайте его рассказ.",

	-- Step 83: Bloodmage Lynnore
	-- {zone:1419} Blasted Lands · {npc:7506} Bloodmage Lynnore
	["Ride south through the canyon into the {zone:1419}: {npc:7506} stands by the road just inside."] = "Езжайте на юг через каньон в {zone:1419}. Сразу за входом у дороги стоит {npc:7506}.",
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "{quest:81917}: сектанты Культа Приверженцев Тени в восточном лагере",

	-- Step 85: The bloodmages
	["The bloodmages"] = "Волшебники крови",
	-- {npc:7505} Bloodmage Drazial · {npc:7506} Bloodmage Lynnore
	["Take the five beast-part quests from {npc:7505} and {npc:7506}: at 54-55+ every beast here is at or below your level."] = "{npc:7505} и {npc:7506} дают пять заданий на добычу частей зверей. Возьмите все пять: на 54–55-м уровне и выше здесь нет зверей выше вас уровнем.",

	-- Step 86: Serpent's Coil: kill these as you meet them
	-- {area:1440} Serpent's Coil
	["{area:1440}: kill these as you meet them"] = "{area:1440}: убивайте их по пути",
	-- {zone:1419} Blasted Lands · {area:1440} Serpent's Coil
	["Work the basilisks and vultures in the northern {zone:1419} around {area:1440}."] = "Охотьтесь на василисков и стервятников на севере зоны {zone:1419}, вокруг места {area:1440}.",

	-- Step 87: Blasted Lands: Ashmane Boars
	-- {zone:1419} Blasted Lands
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar
	["{zone:1419}: Ashmane Boars"] = "{zone:1419}: пеплогривые вепри",
	-- plural, as words: Ashmane Boars = {npc:5992} Ashmane Boar · Blasted Boar Lungs = {item:8392} Blasted Boar Lung · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Ashmane Boars for Blasted Boar Lungs.\nCareful: watch for Grunter, Spiteflayer and the level 60 Snickerfang Matriarchs."] = "Добывайте легкие вепря с пеплогривых вепрей.\nОсторожно: здесь встречаются Хрюггер, Злобоклюй и матриархи-хихикальщицы 60-го уровня.",

	-- Step 88: Shadowsworn Cultists: Chains That Bind
	-- {quest:81917} Chains That Bind
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["Shadowsworn Cultists: {quest:81917}"] = "Сектанты Культа Приверженцев Тени: {quest:81917}",
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist · Ashmane Boars = {npc:5992} Ashmane Boar
	["The Shadowsworn Cultists, Thugs and Adepts (51-53) camp in the eastern hills south of the Ashmane Boars."] = "Сектанты, головорезы и адепты Культа Приверженцев Тени (51–53-й уровни) разбили лагерь в восточных холмах, к югу от пеплогривых вепрей.",

	-- Step 89: Blasted Lands: Scorpok Stingers
	-- {zone:1419} Blasted Lands
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger
	["{zone:1419}: Scorpok Stingers"] = "{zone:1419}: скорпоки-острожалы",
	-- plural, as words: Scorpok Stingers = {npc:5988} Scorpok Stinger · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Scorpok Stingers on the flats.\nCareful: watch for level 60 Snickerfang Matriarchs."] = "Охотьтесь на скорпоков-острожалов на равнине.\nОсторожно: здесь встречаются матриархи-хихикальщицы 60-го уровня.",

	-- Step 90: Blasted Lands: Snickerfang Hyenas
	-- {zone:1419} Blasted Lands
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena
	["{zone:1419}: Snickerfang Hyenas"] = "{zone:1419}: гиены-хихикальщицы",
	-- plural, as words: Snickerfang Hyenas = {npc:5985} Snickerfang Hyena · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Hunt Snickerfang Hyenas on the flats.\nCareful: check for level 60 Snickerfang Matriarchs before pulling."] = "Охотьтесь на гиен-хихикальщиц на равнине.\nОсторожно: прежде чем выманить гиену, убедитесь, что рядом нет матриархов-хихикальщиц 60-го уровня.",

	-- Step 92: Bloodmage Lynnore: Chains That Bind hand-in
	-- {npc:7506} Bloodmage Lynnore · {quest:81917} Chains That Bind
	["{npc:7506}: {quest:81917} hand-in"] = "{npc:7506}: сдайте {quest:81917}.",

	-- Step 93: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Летите сюда: {area:1497}",
	-- {area:75} Stonard
	["{area:75} flight master"] = "Распорядитель полетов: {area:75}",

	-- Step 94: Harbinger Balthazad
	-- {npc:10879} Harbinger Balthazad · {object:36078} Trade Quarter
	["{npc:10879}, the {object:36078}, beside the bat master"] = "{npc:10879}, {object:36078}, рядом с распорядителем полетов",

	-- Step 95: Genavie Callow
	-- {quest:1164} To Steal From Thieves · {npc:4486} Genavie Callow
	["Only if you still carry {quest:1164} from Arathi: {npc:4486} stands beside the flight master."] = "Только если у вас еще есть задание «{quest:1164}» из Нагорья Арати: {npc:4486} стоит рядом с распорядителем полетов.",

	-- Step 96: Oran Snakewrithe
	-- {quest:2782} Rin'ji's Secret · {zone:1425} Hinterlands · {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter
	["Only if you still carry {quest:2782} from the {zone:1425}: {npc:7825} stands in the {object:36082}."] = "Только если у вас еще есть задание «{quest:2782}» из зоны {zone:1425}: вас ждет {npc:7825}, место — {object:36082}.",

	-- Step 97: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter · {zone:1425} Hinterlands
	["{npc:7825}, {object:36082} (Highvale objectives in the {zone:1425} guide)"] = "{npc:7825}, {object:36082} (задачи в Высокодолье описаны в гайде «{zone:1425}»)",

	-- Step 98: Apothecary Zinge
	-- {quest:864} Return to Apothecary Zinge
	["Only if you carry {quest:864} from Tanaris Field Sampling."] = "Только если после сбора образцов в Танарисе у вас есть задание «{quest:864}».",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, the Apothecarium"] = "{npc:5204}, Фармацевтический квартал",

	-- Step 99: Chemist Cuely
	-- {quest:3568} Seeping Corruption · {npc:8390} Chemist Cuely · {npc:8393} Thersa Windsong
	["Turn in {quest:3568} to {npc:8390} in the Apothecarium and hand the follow-up right beside him to {npc:8393}."] = "В Фармацевтическом квартале задание «{quest:3568}» принимает {npc:8390}. Возьмите продолжение и сразу сдайте его: рядом с ним стоит {npc:8393}.",
	-- {npc:8390} Chemist Cuely
	["{npc:8390}, the Apothecarium"] = "{npc:8390}, Фармацевтический квартал",

	-- Step 100: Thersa Windsong
	-- {npc:8393} Thersa Windsong
	["{npc:8393}, beside him"] = "{npc:8393}, рядом с ним",

	-- Step 101: Andron Gant
	-- {npc:6522} Andron Gant · {object:36126} Royal Quarter · {npc:8587} Jediga · {zone:1447} Azshara · {area:1237} Valormok
	["{npc:6522} stands just outside the Apothecarium, on the way to the {object:36126}: take his payment back to {npc:8587} in {zone:1447} (turned in on 50-60/05's {area:1237} stop)."] = "{npc:6522} стоит сразу за Фармацевтическим кварталом, по дороге в {object:36126}. Отвезите его плату в зону {zone:1447}. Получатель — {npc:8587} (сдайте на остановке «{area:1237}» в гайде 50-60/05).",

	-- Step 102: Andron Gant: Payment
	-- {npc:6522} Andron Gant
	["{npc:6522}: Payment"] = "{npc:6522}: плата",

	-- Step 103: Chemist Fuely
	-- {zone:1448} Felwood · {object:174848} Testing Equipment · {npc:10136} Chemist Fuely
	-- plural, as words: Un'Goro Slime Samples = {item:12235} Un'Goro Slime Sample · Corrupted Felwood Samples = {item:12234} Corrupted Felwood Sample · Pure Un'Goro Samples = {item:12236} Pure Un'Goro Sample
	["Inside the Apothecarium: test your {zone:1448} and Un'Goro Slime Samples at the {object:174848} right beside {npc:10136} for five Corrupted Felwood Samples and five Pure Un'Goro Samples, then turn both quests in."] = "В Фармацевтическом квартале найдите {object:174848}: рядом стоит {npc:10136}. Проверьте образцы слизи из зоны {zone:1448} и из Ун'Горо. Получите пять оскверненных образцов из Оскверненного леса и пять чистых образцов из Ун'Горо, затем сдайте оба задания.",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze"] = "{npc:10136}: …и образцы слизи",

	-- Step 104: The Undercity
	-- {object:36126} Royal Quarter
	["Lady Sylvanas holds the {object:36126}."] = "Леди Сильвана – здесь: {object:36126}.",

	-- Step 105: The Undercity: training
	-- {object:1661} The Undercity
	["{object:1661}: training"] = "{object:1661}: обучение",

	-- Step 107: The Bulwark
	-- {zone:1458} Undercity · {zone:1420} Tirisfal Glades · {area:152} The Bulwark
	["Leave the {zone:1458} and ride east along the road through {zone:1420} to the {area:152}, the Forsaken fort on the border."] = "Покиньте город {zone:1458} и езжайте на восток по дороге через край {zone:1420} к {area:152} – форту Отрекшихся на границе.",
	-- {quest:5405} Argent Dawn Commission
	["Equip the {quest:5405}: Scourgestones only drop while you wear it."] = "Наденьте {quest:5405}: камни Плети падают, только пока он на вас.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries · {quest:5096} Scarlet Diversions
	["{item:12814}, from the {object:176092} next to Derrington: {quest:5096}, done on the way back"] = "{item:12814}, из места {object:176092} рядом с Деррингтоном: {quest:5096}, выполняется на обратном пути",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: the termites are in {area:2627}, on the next guide"] = "{npc:11615}: термиты – здесь: {area:2627}, в следующем гайде",

	-- Step 108: Scarlet forward camp
	["Scarlet forward camp"] = "Передовой лагерь Алого ордена",
	["The Scarlets around the tents reach level 54, and the Invokers are casters."] = "У палаток встречаются бойцы Алого ордена вплоть до 54-го уровня. Призыватели атакуют заклинаниями.",

	-- Step 109: Janice Felstone
	-- {npc:10778} Janice Felstone
	["Back a few steps west to Felstone Farm, the first farm along the road; {npc:10778} waits in the house."] = "Вернитесь немного на запад к ферме Фелстоунов – первой ферме у дороги; {npc:10778} ждет в доме.",
	["Upstairs"] = "Наверху",
	-- {object:175894} Janice's Parcel
	["{object:175894}, beside the house; inside"] = "{object:175894}: рядом с домом, внутри постройки",

	-- Step 110: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["Ride east past {area:200} to the {area:202}: {npc:10739} camps inside the farmhouse."] = "Езжайте на восток: минуйте {area:200} и продолжайте путь в {area:202}. В фермерском доме расположился {npc:10739}.",
	["Inside"] = "Внутри",

	-- Step 111: Diseased Wolves
	["Diseased Wolves"] = "Больные волки",
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt
	["The wolves roam the fields between Andorhal, {area:200} and the {area:202}."] = "Волки бродят по полям между тремя местами: Андорал, {area:200} и {area:202}.",

	-- Step 112: Mulgris Deepriver
	["His next hunt, the Diseased Grizzlies (55-56), runs in the next guide."] = "На следующую охоту по его заданию — на больных гризли 55–56-го уровня — вы отправитесь в следующем гайде.",

	-- Step 113: The Bulwark
	-- {area:152} The Bulwark · {quest:5096} Scarlet Diversions
	["Ride west back to the {area:152} to turn in {quest:5096} and pick up the watchtowers and first cauldron."] = "Вернитесь на запад в {area:152}, сдайте «{quest:5096}» и возьмите задания на сторожевые башни и первый котел.",

	-- Step 114: Royal Quarter
	-- {zone:1458} Undercity · {object:175894} Janice's Parcel · {npc:10781} Royal Overseer Bauhaus · {object:36078} Trade Quarter · {npc:8403} Jeremiah Payson
	["Short ride west to the {zone:1458} for {object:175894}: {npc:10781} stands in the {object:36078}, beside the guild and tabard registrars near the bank, and {npc:8403} stands nearby."] = "Для задания с посылкой ({object:175894}) езжайте немного на запад в {zone:1458}. Вам нужен {object:36078}: у банка, рядом с регистраторами гильдий и гербовых накидок, стоит {npc:10781}. Неподалеку стоит {npc:8403}.",
	-- {npc:8403} Jeremiah Payson
	["{npc:8403}, nearby"] = "{npc:8403}, неподалеку",
	-- {quest:79095} The Apothecary's Metaphysical Primer · {area:159} Brill
	-- plural, as words: Library Books = {object:386759} Library Book
	["Only with {quest:79095} from {area:159}'s alchemy shop in your bags (the Library Books guide)"] = "Только если в сумках есть «{quest:79095}» из алхимической лавки в поселке {area:159} (гайд «Библиотечные книги»)",

	-- Step 115: Felstone Field
	-- {area:152} The Bulwark · {npc:11075} Cauldron Lord Bilemaw
	["Ride back east past the {area:152} to Felstone Farm. {npc:11075} guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "Езжайте обратно на восток: минуйте {area:152} и доберитесь до фермы Джанис. Котел в поле охраняет {npc:11075}. Осторожно: обычно вместе с ним сражаются еще один-два противника из нежити. После использования котла могут напасть и другие хранители.",

	-- Step 117: Good Luck Other-Half-Charm
	-- {item:12722} Good Luck Other-Half-Charm · {npc:10778} Janice Felstone
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["Jabbering Ghouls on Felstone Farm carry the {item:12722}. {npc:10778} is upstairs."] = "На ферме Джанис с бормочущих вурдалаков выпадает {item:12722}. На втором этаже вас ждет {npc:10778}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north to {npc:8420} with the rune, then south-west along the road."] = "Возвращайтесь на север к NPC {npc:8420} с руной, затем на юго-запад по дороге.",
	-- ["Back north-west to {npc:8420}."] = "Возвращайтесь на северо-запад к NPC {npc:8420}.",
	-- ["Back to the Sin'dorei Tome: hand in the seals, then use it to call {npc:8578}.\nCareful: Which crystal is linked to Rimtori is random. Each of the other two summons a hostile infernal instead."] = "Вернитесь к фолианту син'дорай: вложите печати, затем используйте его, чтобы призвать NPC {npc:8578}.\nОсторожно: какой кристалл связан с Римтори – случайно. Каждый из двух других вместо этого призывает враждебного инфернала.",
	-- ["Both {item:14047} donations are handed in later in the route: start saving {item:14047}."] = "Оба пожертвования ({item:14047}) сдаются позже по маршруту: начните копить {item:14047}.",
	-- ["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Очищенную воду нужно отнести сюда: {area:2479} ({zone:1448}) – сохраните на потом.",
	-- ["Crossroads flight master"] = "Распорядитель полетов на Перекрестке",
	-- ["Each of the camp's three officers (53) carries a seal: {npc:247006} in the middle of the camp, {npc:247013} at its eastern end, and {npc:246991}, who walks its western half: take him on the east side of his walk, where the arrow points.\nCareful: the {npc:250023}, a level 55-57 elite, stands at the camp's western edge, close to the far end of Hawkhelm's walk: wait for Hawkhelm to come back east."] = "У каждого из трех офицеров лагеря (53) есть печать: {npc:247006} – в центре лагеря, {npc:247013} – в его восточном конце, а {npc:246991} ходит по западной половине: атакуйте его в восточной части маршрута, куда указывает стрелка.\nОсторожно: {npc:250023}, элита 55-57 уровня, стоит у западного края лагеря, рядом с дальним концом маршрута Ястребиного Шлема: дождитесь, пока он вернется на восток.",
	-- ["Fly to the {area:380}"] = "Летите сюда: {area:380}",
	-- ["Fly to {area:1237}"] = "Летите сюда: {area:1237}",
	-- ["Fly to {area:392}"] = "Летите сюда: {area:392}",
	-- ["Fly to {zone:1454}; {npc:4485} is in the {object:172958}, {npc:3326} and {npc:8659} in the {object:172960}."] = "Летите сюда: {zone:1454}; {npc:4485} – здесь: {object:172958}, {npc:3326} и {npc:8659} – здесь: {object:172960}.",
	-- ["Fly to {zone:1454}; {npc:4485} is in the {object:172958}."] = "Летите сюда: {zone:1454}; {npc:4485} – здесь: {object:172958}.",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "От выхода из туннеля в зону {zone:1452} езжайте на юг: {area:2246}.",
	-- ["In the {object:172961}. Have the Wool, Silk and Mageweave in your bags."] = "Ориентир: {object:172961}. Держите в сумках шерсть, шелковый материал и магическую ткань.",
	-- ["Keep the deliveries for {npc:8659}, {npc:6522}, {npc:4485} and {npc:3326}: you pass {zone:1454} and the {zone:1458} next. Magatha's, in {zone:1456}, is off this route: leave it."] = "Сохраните поручения для NPC {npc:8659}, {npc:6522}, {npc:4485} и {npc:3326}: дальше вы проходите через {zone:1454} и {zone:1458}. Задание для Магаты ({zone:1456}) не по этому маршруту: оставьте его.",
	-- ["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Мастерская Лив – в северном конце пристани ({area:392}); {object:149036} стоит внутри.",
	-- ["Makrinni Burrowers"] = "Макриннские землерои",
	-- ["On north-east across the middle of {zone:1447}: {npc:235903} camps by the road."] = "Дальше на северо-восток через середину зоны {zone:1447}: {npc:235903} стоит лагерем у дороги.",
	-- ["Only if {quest:4494} isn't done yet: {npc:7010} works in the Drag. Pestlezugg takes it in {area:976} on the {zone:1423} guide's way to Un'Goro."] = "Только если задание {quest:4494} еще не выполнено: {npc:7010} работает в Волоке. Пестлезугг принимает его в месте {area:976} по пути в Ун'Горо в гайде по зоне {zone:1423}.",
	-- ["Open {object:149036} for the {item:10556}"] = "Откройте {object:149036}, чтобы получить {item:10556}",
	-- ["Ride back west to {area:1237}."] = "Возвращайтесь на запад сюда: {area:1237}.",
	-- ["Ride east to the ruins on the coast. Fill Cuely's four vials at the tide pools along the shore; Spitelash naga patrol between them."] = "Езжайте на восток к руинам на побережье. Наполните четыре склянки Карабоса в приливных лужах вдоль берега; между ними патрулируют наги клана Бича Злобы.",
	-- ["Ride east to the ruins on the coast. The four tablets lie among the ruins, guarded by Spitelash naga (52-55): pull them one at a time."] = "Езжайте на восток к руинам на побережье. Четыре скрижали лежат среди руин под охраной наг из племени Хлещущих Злобой (52-55): выманивайте по одному.",
	-- ["Ride north up the road to the Crossroads; {npc:256386} stands there. Open each crate she hands you and bring back what is inside. Fly on to {area:1237} from the Crossroads."] = "Езжайте на север по дороге к Перекрестку; там стоит {npc:256386}. Открывайте каждый ящик, который она дает, и приносите ей содержимое. Затем летите с Перекрестка сюда: {area:1237}.",
	-- ["Ride north-east to the goblin's camp on the cliffs above the {area:1227}, just north of the blood elves."] = "Езжайте на северо-восток к лагерю гоблина на скалах над местом {area:1227}, чуть к северу от эльфов крови.",
	-- ["Ride south to the northern edge of the {area:1221}. The Spitelash Sirens and Myrmidons (50-52) there carry {npc:8420}'s rune; it doesn't drop often, so work your way along the edge until it does."] = "Езжайте на юг к северному краю места {area:1221}. Сирены и мирмидоны из клана Бича Злобы (50-52) носят руну для NPC {npc:8420}; она падает нечасто, так что продвигайтесь вдоль края, пока не выпадет.",
	-- ["Rimtori's camp is at the east end of the base camp. Read the {object:151286} there, then kill the Magus.\nCareful: Which crystal is linked to Rimtori is random. Each of the other two summons a hostile infernal instead."] = "Лагерь Римтори – в восточной части основного лагеря. Прочтите там предмет {object:151286}, затем убейте волшебника.\nОсторожно: какой кристалл связан с Римтори, определяется случайно. Каждый из двух других вместо этого призывает враждебного инфернала.",
	-- ["Rimtori's camp is at the east end of the base camp. Read the {object:151286} there: on Forever the Sin'dorei Tome beside it then asks for the seals of the camp's three officers."] = "Лагерь Римтори – в восточной части лагеря. Прочитайте там {object:151286}: на Forever лежащий рядом фолиант син'дорай затем потребует печати трех офицеров лагеря.",
	-- ["South-west along the road: {npc:235903} takes the satyrs."] = "На юго-запад по дороге: {npc:235903} принимает сатиров.",
	-- ["The Legashi satyrs"] = "Сатиры Легаши",
	-- ["The Legashi satyrs (51-52) hold the hills north of the blood elves' camp: {npc:235903} wants five of each kind."] = "Сатиры Легаши (51-52) занимают холмы к северу от лагеря эльфов крови: {npc:235903} нужно по пять каждого вида.",
	-- ["The Makrinni Burrowers (50-51) dig in the sands just east of the ruins, on the way north-east; they and the buried caches there give up the Highborne Treasure Fragments."] = "Макриннские землерои (50-51) роются в песках чуть к востоку от руин, по пути на северо-восток; с них и из закопанных тайников там добываются фрагменты сокровища высокорожденных.",
	-- ["The blood elves camp on the cliffs in the north-east, by the {area:1227}.\nCareful: a {npc:250023}, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side."] = "Эльфы крови стоят лагерем на скалах на северо-востоке, у места {area:1227}.\nОсторожно: у западного края лагеря стоит {npc:250023}, элитный противник 55-57 уровня: бейте эльфов крови с восточной стороны лагеря.",
	-- ["The blood elves camp on the cliffs in the north-east, by the {area:1227}. {npc:8420}'s four pieces of equipment lie in the crates around the camp; the Blood Elf Arcanists carry {npc:247473}'s wand.\nCareful: a {npc:250023}, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side."] = "Эльфы крови стоят лагерем на скалах на северо-востоке, у места {area:1227}. Четыре предмета снаряжения для {npc:8420} лежат в ящиках вокруг лагеря; у чародеев эльфов крови – жезл для {npc:247473}.\nОсторожно: у западного края лагеря стоит {npc:250023}, элитный противник 55-57 уровня: бейте эльфов крови с восточной стороны лагеря.",
	-- ["The zeppelin tower stands just north-east of {zone:1454}'s main gate; take the {zone:1458} zeppelin."] = "Башня дирижаблей стоит чуть к северо-востоку от главных ворот ({zone:1454}); садитесь на дирижабль ({zone:1458}).",
	-- ["Xylem's tower stands on the cliff just north of {area:1237}: {npc:8395}, in {area:1237}, teleports you up for free (talk to him); otherwise the path winds up its north side."] = "Башня Ксилема стоит на утесе чуть к северу от места {area:1237}: {npc:8395} ({area:1237}) бесплатно телепортирует вас наверх (поговорите с ним); иначе тропа вьется вверх по северному склону.",
	-- ["Zeppelin to {zone:1458}"] = "Дирижабль: {zone:1458}",
	-- ["Zeppelin tower"] = "Башня дирижаблей",
	-- ["{area:1221}: kill these as you meet them"] = "{area:1221}: убивайте их по пути",
	-- ["{area:1237} flight master"] = "Распорядитель полетов: {area:1237}",
	-- ["{area:2255} flight master"] = "Распорядитель полетов: {area:2255}",
	-- ["{area:392} flight master"] = "Распорядитель полетов: {area:392}",
	-- ["{area:392}, {zone:1454} and the {zone:1458}, then into the Plaguelands."] = "{area:392}, {zone:1454} и {zone:1458}, затем в Чумные земли.",
	-- ["{item:246680}, from the Blood Elf Arcanists"] = "{item:246680} – с чародеев эльфов крови",
	-- ["{item:246721}, from {npc:246991}"] = "{item:246721}, с NPC {npc:246991}",
	-- ["{item:246722}, from {npc:247013}"] = "{item:246722}, с NPC {npc:247013}",
	-- ["{item:246725}, from {npc:247006}"] = "{item:246725}, с NPC {npc:247006}",
	-- ["{npc:11044}, in the Apothecarium"] = "{npc:11044}, в Районе Фармацевтов",
	-- ["{npc:15188}, {object:172957}: keep it for {zone:1451}"] = "{npc:15188}, {object:172957}: сохраните для края {zone:1451}",
	-- ["{npc:235903}: {quest:86746}, the satyrs north of the blood elves' camp"] = "{npc:235903}: {quest:86746}, сатиры к северу от лагеря эльфов крови",
	-- ["{npc:247473}: {quest:91569}, a wand from the blood elves' arcanists"] = "{npc:247473}: {quest:91569}, жезл с чародеев эльфов крови",
	-- ["{npc:256386} stands in the {area:380}. Open each crate she hands you and bring back what is inside."] = "{npc:256386} стоит здесь: {area:380}. Открывайте каждый ящик, который она дает, и приносите ей содержимое.",
	-- ["{npc:256386}'s crates"] = "Ящики: {npc:256386}",
	-- ["{npc:3326}, the {object:172960}"] = "{npc:3326}, {object:172960}",
	-- ["{npc:5901} camps on the shore just north of {area:392}."] = "{npc:5901} стоит лагерем на берегу чуть к северу от места {area:392}.",
	-- ["{npc:6522} stands in the {object:36073}."] = "{npc:6522} стоит здесь: {object:36073}.",
	-- ["{npc:7825} stands in the {object:36082}."] = "{npc:7825} стоит здесь: {object:36082}.",
	-- ["{npc:8390} works in the Apothecarium."] = "{npc:8390} работает в Аптекарии.",
	-- ["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, для NPC {npc:4485} ({zone:1454})",
	-- ["{npc:8578}'s camp"] = "Лагерь: {npc:8578}",
	-- ["{npc:8587}: the tome goes to {npc:3326} in {zone:1454}"] = "{npc:8587}: фолиант нужно отнести NPC {npc:3326} ({zone:1454})",
	-- ["{npc:8659}, the {object:172960}"] = "{npc:8659}, {object:172960}",
	-- ["{quest:5050} goes back to {npc:10778} in the {area:28}: keep it."] = "{quest:5050} сдается персонажу {npc:10778} ({area:28}): сохраните задание.",
	-- ["{quest:5050} goes back to {npc:10778} in the {zone:1422}: keep it."] = "{quest:5050} сдается персонажу {npc:10778} ({zone:1422}): сохраните задание.",
	-- ["{quest:91538}: for {npc:8587} in {area:1237}"] = "{quest:91538}: для NPC {npc:8587} ({area:1237})",
	-- ["{zone:1454} flight master"] = "Распорядитель полетов: {zone:1454}",
	-- ["{zone:1456} flight master"] = "Распорядитель полетов: {zone:1456}",
}
