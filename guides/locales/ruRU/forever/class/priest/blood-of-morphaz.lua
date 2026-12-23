-- Russian (ruRU): the guide forever/class/priest/blood-of-morphaz (forever/class/priest/blood-of-morphaz.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {area:1417} Sunken Temple
	["17,060 XP and 1g55s at 50: {zone:1447}, then Morphaz in the {area:1417} (group of 5). The item choice may be gone."] = "17,060 XP и 1з 55с на 50-м уровне: зона {zone:1447}, затем Морфаз — {area:1417} (группа из 5). Выбора предмета может не быть.",
	["17,060 experience and 1 gold 55 silver"] = "17 060 опыта и 1 золотой 55 серебряных",

	-- Step 1: Cenarion Aid: High Priest Rohan
	-- {zone:1455} Ironforge · {npc:11406} High Priest Rohan · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {quest:8254} Cenarion Aid · {item:7972} Ichor of Undeath
	["At 50 in {zone:1455}, {npc:11406} in the {object:32386} ({object:32362}) offers {quest:8254}. Before you leave a city, buy an {item:7972} at the Auction House (a few silver): the third quest asks for one and it drops rarely."] = "На 50-м уровне {npc:11406} предлагает задание {quest:8254}. Город — {zone:1455}, район — {object:32362}, зал — {object:32386}. Прежде чем покинуть город, купите на аукционе предмет {item:7972} за несколько серебряных. Для третьего задания нужна одна штука, а выпадает она редко.",

	-- Step 2: Cenarion Aid: Brother Joshua
	-- {npc:5489} Brother Joshua · {zone:1453} Stormwind · {quest:8254} Cenarion Aid · {npc:11406} High Priest Rohan · {zone:1455} Ironforge · {item:7972} Ichor of Undeath · {object:2096} Trade District
	["At 50, {npc:5489} at the altar of {zone:1453}'s Cathedral of Light offers {quest:8254} ({npc:11406} in {zone:1455} has it too). Before you leave, buy an {item:7972} at the Auction House in the {object:2096} (a few silver): the third quest asks for one and it drops rarely."] = "На 50-м уровне {npc:5489} предлагает задание {quest:8254} у алтаря в Соборе Света (город — {zone:1453}). Его также даёт {npc:11406} (город — {zone:1455}). Перед уходом купите на аукционе в районе {object:2096} предмет {item:7972} за несколько серебряных. Для третьего задания нужна одна штука, а выпадает она редко.",

	-- Step 3: Cenarion Aid: Ur'kyo
	-- {npc:6018} Ur'kyo · {zone:1454} Orgrimmar · {object:172961} Valley of Spirits · {quest:8254} Cenarion Aid · {item:7972} Ichor of Undeath
	["At 50, {npc:6018} in {zone:1454}'s {object:172961} offers {quest:8254}. Before you leave, buy an {item:7972} at the Auction House (a few silver): the third quest asks for one and it drops rarely."] = "На 50-м уровне {npc:6018} предлагает задание {quest:8254}. Город — {zone:1454}, район — {object:172961}. Перед уходом купите на аукционе предмет {item:7972} за несколько серебряных. Для третьего задания нужна одна штука, а выпадает она редко.",

	-- Step 4: Ogtinc
	-- {npc:8405} Ogtinc · {area:1221} Ruins of Eldarath · {area:3137} Talrendis Point · {area:1237} Valormok
	["{npc:8405}, a furbolg, lives on the clifftop north-east of the {area:1221}. Alliance: fly to {area:3137}; Horde: fly to {area:1237}. Ride east and leave the road at the fork before the ruins, then follow the northern cliff edge east to him: the naga ruins and the beach below are walled in by cliffs with no way up."] = "Фурболг {npc:8405} живёт наверху, на утёсе к северо-востоку от руин ({area:1221}). Альянс: пункт перелёта — {area:3137}; Орда: {area:1237}. Езжайте на восток. На развилке перед руинами сверните с дороги и двигайтесь к фурболгу на восток вдоль северного края обрыва. Руины наг и пляж внизу окружены отвесными скалами, оттуда не подняться.",

	-- Step 5: Of Coursers We Know
	-- {zone:1447} Azshara · {npc:8405} Ogtinc · {item:20027} Healthy Courser Gland · {item:7972} Ichor of Undeath
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers (level 52-53, not elite) graze all over {zone:1447}, thickest north-east of {npc:8405} and south of the mountains; about one in three drops a {item:20027}, so plan on a dozen kills for four. They enrage at 30% health: finish them fast. Killing them costs no Cenarion Circle reputation. Keep any {item:7972} you loot."] = "Мохоногие олени (52–53-й уровень, не элита) пасутся по всей зоне {zone:1447}. Больше всего их к северо-востоку от утёса, где живёт {npc:8405}, и к югу от гор. Примерно с каждого третьего выпадает {item:20027}: чтобы собрать четыре железы, рассчитывайте убить около дюжины скакунов. На 30% здоровья они впадают в ярость — добивайте быстро. Репутация с Кругом Кенария за убийства не снижается. Если выпадет {item:7972}, сохраните добычу.",

	-- Step 7: The Ichor of Undeath
	-- {item:7972} Ichor of Undeath · {npc:7864} Lingering Highborne · {area:1221} Ruins of Eldarath · {npc:8405} Ogtinc · {zone:1447} Azshara · {zone:1440} Ashenvale · {npc:7523} Suffering Highborne · {zone:1452} Winterspring
	["Carrying an {item:7972} already? It counts at once. Otherwise any undead may drop one, rarely: the {npc:7864} (level 48) in the {area:1221} below {npc:8405}'s cliff drop it about one kill in ten, the highborne ghosts on {zone:1447}'s border with {zone:1440} (level 45-46) a little less, the Anguished and {npc:7523} in {zone:1452} (54-55) about one in eight. The Auction House is usually quicker."] = "Если в сумке уже есть {item:7972}, предмет сразу зачтётся. Иначе он может выпасть с любой нежити, но редко. В руинах ({area:1221}) под утёсом, где живёт {npc:8405}, цель — {npc:7864} (48-й уровень): предмет выпадает примерно с каждого десятого. С призраков высокорождённых (45–46-й уровень) на границе зон {zone:1447} и {zone:1440} он выпадает чуть реже. В зоне {zone:1452} цели — измученные высокорождённые и {npc:7523} (54–55-й уровень): предмет выпадает примерно с каждого восьмого. Обычно быстрее купить его на аукционе.",

	-- Step 9: Morphaz in the Sunken Temple
	-- {area:1417} Sunken Temple
	["Morphaz in the {area:1417}"] = "Морфаз — {area:1417}",
	-- {area:1417} Sunken Temple · {area:75} Stonard · {area:1438} Nethergarde Keep · {zone:1419} Blasted Lands · {area:74} Pool of Tears · {npc:5710} Jammal'an the Prophet
	["Morphaz is a level 52 elite green dragon inside the {area:1417}, a five-player dungeon: bring a group of five (a level 60 group clears it with ease). Horde: fly to {area:75}; Alliance: fly to {area:1438} in the {zone:1419} and ride north. The temple stands in the middle of the {area:74}: climb the steps on its south side, swim down through the flooded hall and take the stairs to the portal. Inside, Morphaz only appears late: kill the six troll minibosses on the upper balconies, then {npc:5710} below them; that wakes the drakes Weaver and Dreamscythe in the Pit of Sacrifice, and killing both brings Morphaz and Hazzas. The pair patrols together and cannot be split: pull them into a hallway and have the tank face them away from the group (breath and a knockback). Loot him in a party, not a raid group: the blood always drops."] = "Морфаз — элитный зелёный дракон 52-го уровня. Его логово — {area:1417}, подземелье на пятерых. Соберите полную группу (на 60-м уровне пройдёте без труда). Орда: пункт перелёта — {area:75}. Альянс: пункт перелёта — {area:1438} (зона {zone:1419}), дальше езжайте на север. Храм стоит посреди водоёма {area:74}. Поднимитесь по ступеням с южной стороны храма, нырните и проплывите вниз через затопленный зал, затем идите по лестнице к порталу. Морфаз появится лишь ближе к концу. Убейте шестерых троллей-мини-боссов на верхних балконах. Следующая цель — {npc:5710}, внизу под балконами. После его смерти в Яме Жертвоприношений проснутся драконы Ткачик и Жнец Снов. Убейте обоих, чтобы появились Морфаз и Хаззас. Они патрулируют вместе, разделить их нельзя. Заманите обоих в коридор. Пусть танк развернёт их спиной к группе: у них есть дыхание и отбрасывание. Забирайте добычу с Морфаза в обычной группе, не в рейде: кровь выпадает всегда.",
	-- {quest:8257} Blood of Morphaz · {area:1417} Sunken Temple
	["{quest:8257}: the {area:1417} entrance"] = "{quest:8257}: вход ({area:1417})",

	-- Step 10: Greta Mosshoof
	-- {npc:10922} Greta Mosshoof · {area:2479} Emerald Sanctuary · {zone:1448} Felwood · {area:1997} Bloodvenom Post · {area:415} Astranaar · {zone:1440} Ashenvale · {item:19990} Blessed Prayer Beads · {item:20006} Circle of Hope
	["{npc:10922} is at the {area:2479} in southern {zone:1448}. Horde: fly to {area:1997} and ride south-east; Alliance: fly to {area:415} in {zone:1440} and ride north into {zone:1448}. She takes the blood for experience and gold. Look at the reward window before you hand in: Classic let you pick {item:19990}, {item:20006} or Woestave, and Forever's notes say that choice may be gone."] = "Вас ждёт {npc:10922}. Место — {area:2479}, на юге зоны {zone:1448}. Орда: пункт перелёта — {area:1997}, дальше езжайте на юго-восток. Альянс: пункт перелёта — {area:415} (зона {zone:1440}), дальше езжайте на север в зону {zone:1448}. За кровь она даст опыт и золото. Перед сдачей проверьте окно наград: в Classic на выбор давались {item:19990}, {item:20006} или Горепосох. Судя по заметкам Forever, выбора может уже не быть.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any undead can drop it. The {npc:7864} in the {area:1221}, below {npc:8405}'s cliffs, are the nearest; Highborne Apparitions and Lichlings haunt the ruins near {area:3137}."] = "Она может выпасть с любой нежити. Ближе всего — {npc:7864} в месте {area:1221}, под скалами, где живет {npc:8405}; тени высокорожденных и призраки высокорожденных бродят по руинам у места {area:3137}.",
	-- ["At 50 {npc:5489} in {zone:1453}'s Cathedral of Light or {npc:11406} in {zone:1455}'s {object:32386} offers it."] = "На 50-м уровне его дает {npc:5489} (Собор Света, {zone:1453}) или {npc:11406} ({zone:1455}, {object:32386}).",
	-- ["At 50 {npc:6018} in {zone:1454}'s {object:172961} offers it."] = "На 50-м уровне его дает {npc:6018} ({zone:1454}, {object:172961}).",
	-- ["Experience and gold"] = "Опыт и золото",
	-- ["Experience and gold at 50 through {zone:1447} and the {area:1417}; Forever removed the Classic item choice."] = "Опыт и золото на 50-м уровне через зону {zone:1447} и {area:1417}; Forever убрал выбор предмета из классики.",
	-- ["Morphaz is an elite dragon boss inside the {area:1417}, a level 50 dungeon: bring a group of five. The temple stands in the middle of the {area:74}; swim down into it to reach the entrance. Horde: fly to {area:75}; Alliance: fly to {area:42} or {area:1438} and ride on."] = "Морфаз — элитный босс-дракон внутри подземелья {area:1417} (уровень 50): соберите группу из пяти. Храм стоит посреди места {area:74}; нырните вниз, чтобы добраться до входа. Орда: летите в {area:75}; Альянс: летите в {area:42} или {area:1438} и езжайте дальше.",
	-- ["Mosshoof Coursers graze all over {zone:1447}; about one in three drops a {item:20027}."] = "Мохоногие олени пасутся по всей зоне {zone:1447}; примерно с каждого третьего падает {item:20027}.",
	-- ["{npc:10922} is at the {area:2479} in southern {zone:1448}."] = "{npc:10922} находится здесь: {area:2479}, юг зоны {zone:1448}.",
	-- ["{npc:8405} lives atop the cliffs north-east of the {area:1221}. Alliance: fly to {area:3137}; Horde: fly to {area:1237}."] = "{npc:8405} живет на вершине скал к северо-востоку от места {area:1221}. Альянс: летите в {area:3137}; Орда: летите в {area:1237}.",
	-- ["{quest:8254} (Alliance)"] = "{quest:8254} (Альянс)",
	-- ["{quest:8254} (Horde)"] = "{quest:8254} (Орда)",
}
