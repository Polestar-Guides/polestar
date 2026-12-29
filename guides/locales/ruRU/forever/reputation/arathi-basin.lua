-- Russian (ruRU): the guide forever/reputation/arathi-basin (forever/reputation/arathi-basin.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Arathi Basin Reputation"] = "Репутация: Низина Арати",
	["Every 200 resources your team gathers pays it; Exalted gives a Legacy Point, epic shoulders and the tabard."] = "Репутацию дает каждые 200 ресурсов, собранных командой; «Превознесение» дает очко наследия, эпические наплечники и гербовую накидку.",
	["Master of Arathi Basin: a Legacy Point at Exalted"] = "Мастер Низины Арати: очко наследия при «Превознесении»",

	-- Step 1: Refuge Pointe
	-- {zone:1461} Arathi Basin
	["{zone:1461} is a 15 against 15 battle over five bases, from level 20: hold bases to gather resources, and the first team to 2000 wins. Queue at any battlemaster in the capitals or from the battleground screen. In Classic every 200 resources your team gathers pay everyone 10 reputation, so a win pays 100 and a close loss nearly as much; a game also pays 3 Arathi Basin Marks of Honor for a win, 1 for a loss. The two quests here pay 300 reputation together (200 and 100), once. Forever's Legacy Diplomat perk adds up to 10% to every number in this guide."] = "{zone:1461} — поле боя с 20-го уровня, где две команды по 15 игроков сражаются за пять баз. Удерживайте базы, чтобы получать ресурсы. Побеждает команда, которая первой наберет 2000 ресурсов. Встаньте в очередь у любого военачальника в столице или через окно полей боя. В Classic за каждые 200 ресурсов команды каждый игрок получает 10 очков репутации: за победу выходит 100, за поражение с небольшим отрывом — почти столько же. За победу также дают 3 почетных знака Низины Арати, за поражение — 1. Два местных задания разовые и вместе дают 300 очков репутации (200 и 100). На Forever бонус наследия «Дипломат» прибавляет до 10% ко всем значениям в этом гайде.",
	-- {npc:14983} Field Marshal Oslight
	["{npc:14983}: assault four bases, 200"] = "{npc:14983}: атакуйте четыре базы, 200",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: three marks, 100"] = "{npc:15351}: три знака, 100",

	-- Step 2: Arathi Basin (battleground)
	-- {zone:1461} Arathi Basin
	["{zone:1461} (battleground)"] = "{zone:1461} (поле боя)",
	-- {zone:1461} Arathi Basin
	["Assaulting a base means clicking its banner until it turns: you need not hold it. The Brigadier General asks for three marks. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1461} marks: hand in or spend them before you reach that."] = "Чтобы атака на базу засчиталась, нажмите на знамя и дождитесь, пока оно сменится. Удерживать базу не нужно. Бригадному генералу нужны три знака. На Forever для покупки PvP-экипировки помимо очков чести нужны почетные знаки, так что перед сдачей решите, на что их потратить. Можно носить не более 30 знаков поля боя «{zone:1461}». Сдавайте или тратьте их заранее.",
	-- {zone:1461} Arathi Basin
	["Queue for the {zone:1461} battleground at any battlemaster or from the battleground screen."] = "Встаньте в очередь на поле боя «{zone:1461}» у любого военачальника или через окно полей боя.",
	["Assault the Mine banner"] = "Атакуйте знамя рудника",
	-- {area:3422} Lumber Mill
	["Assault the {area:3422} banner"] = "Атакуйте знамя на базе «{area:3422}»",
	["Assault the Blacksmith banner"] = "Атакуйте знамя кузницы",
	["Assault the Farm banner"] = "Атакуйте знамя фермы",
	["three Arathi Basin Marks of Honor"] = "Три почетных знака Низины Арати",

	-- Step 3: Back to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Back to {area:320}"] = "Назад: {area:320}",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: three marks"] = "{npc:15351}: три знака",

	-- Step 4: League of Arathor to Friendly
	["League of Arathor to Friendly"] = "Лига Аратора до уровня «Дружелюбие»",
	-- {quest:8374} Claiming Arathi Basin · {area:320} Refuge Pointe
	["Neutral to Friendly is 3000 reputation. In Classic a win paid 100 and its 3 marks bring 50 more at the Brigadier General ({quest:8374}, again and again): about 150 a win, some 20 wins. Forever has not published its battleground rates, so count the games as a rough guide. Below level 50 the quests at {area:320} come in a version for your bracket (from level 20): 200 for assaulting the bases, then 100 and 50 per 3 marks at the Brigadier General."] = "От равнодушия до дружелюбия нужно 3000 очков репутации. В Classic за победу давали 100, а за полученные 3 знака бригадный генерал дает еще 50 (повторяемое задание «{quest:8374}»). Итого около 150 за победу, то есть примерно 20 побед. На Forever размеры наград за поля боя не опубликованы, так что число боев — лишь ориентир. С 20-го уровня и до 50-го в локации «{area:320}» доступны версии заданий для вашей группы уровней: 200 за атаку баз, затем 100 за первые 3 знака у бригадного генерала и по 50 за каждые следующие 3.",
	-- {npc:15351} Alliance Brigadier General · {quest:8374} Claiming Arathi Basin
	["{npc:15351}: {quest:8374} again, 50 reputation for 3 marks"] = "{npc:15351}: повторяйте задание «{quest:8374}» — 50 очков репутации за 3 знака",

	-- Step 5: Control Four Bases
	-- {npc:14983} Field Marshal Oslight · {quest:8115} Control Five Bases
	["At level 60 and Friendly, {npc:14983} asks your team to hold four bases at the same time: 200 reputation, once. It opens {quest:8115} for Exalted."] = "На 60-м уровне при дружелюбии {npc:14983} попросит вашу команду удержать четыре базы одновременно. Это разовое задание дает 200 очков репутации и открывает задание «{quest:8115}», для которого нужно превознесение.",
	-- {zone:1461} Arathi Basin
	["Inside the {zone:1461} battleground (queue at any battlemaster or the battleground screen): four bases held at once"] = "На поле боя «{zone:1461}» (встаньте в очередь у любого военачальника или через окно полей боя): удерживайте четыре базы одновременно",

	-- Step 6: League of Arathor to Honored
	["League of Arathor to Honored"] = "Лига Аратора до уровня «Уважение»",
	-- {npc:15127} Samuel Hawke · {npc:14983} Field Marshal Oslight · {item:20071} Talisman of Arathor · {zone:1461} Arathi Basin
	["Friendly to Honored is 6000 reputation, about 40 wins at the Classic rate. Friendly opens the first rewards at {npc:15127} beside {npc:14983}: the {item:20071} trinket for levels 28, 38, 48 and 58 (72s to 4g12s), and food and bandages that work in {zone:1461} (10s to 20s). He also gives one Arathor care package at Friendly (pick the one for your level): 10 reputation and a bag of battleground food and bandages."] = "От дружелюбия до уважения нужно 6000 очков репутации — около 40 побед по меркам Classic. При дружелюбии первые награды продает {npc:15127} (рядом стоит {npc:14983}): аксессуар «{item:20071}» для уровней 28, 38, 48 и 58 (от 72 сер. до 4 зол. 12 сер.), а также еду и бинты для поля боя «{zone:1461}» (от 10 до 20 сер.). При дружелюбии он также дает одну посылку с припасами Аратора на выбор. Выберите посылку для своего уровня: получите 10 очков репутации и сумку с едой и бинтами для поля боя.",
	-- {npc:15127} Samuel Hawke
	["{npc:15127}: Friendly rewards"] = "{npc:15127}: награды за дружелюбие",
	-- {npc:15351} Alliance Brigadier General
	["{npc:15351}: 50 reputation for 3 marks"] = "{npc:15351}: 50 очков репутации за 3 знака",

	-- Step 7: League of Arathor to Revered
	["League of Arathor to Revered"] = "Лига Аратора до уровня «Почтение»",
	["Honored to Revered is 12000 reputation, about 80 wins. Honored opens the Highlander's belts in plate, lamellar, chain, mail, leather, lizardhide and cloth for levels 28 to 58 (72s to 8g84s)."] = "От уважения до почтения нужно 12 000 очков репутации — около 80 побед. При уважении доступны пояса горца для уровней с 28-го по 58-й: латные, ламеллярные, плетеные, кольчужные, кожаные, из шкуры ящерицы и тканевые (от 72 сер. до 8 зол. 84 сер.).",
	-- {npc:15127} Samuel Hawke
	["{npc:15127}: Honored rewards"] = "{npc:15127}: награды за уважение",

	-- Step 8: League of Arathor to Exalted
	["League of Arathor to Exalted"] = "Лига Аратора до уровня «Превознесение»",
	["Revered to Exalted is 21000 reputation, about 140 wins: half of the whole climb. Revered opens the Highlander's boots and greaves for levels 28 to 58 (1g7s to 13g65s), the ones with the run-speed bonus."] = "От почтения до превознесения нужно 21 000 очков репутации — около 140 побед. Это половина всего пути. При почтении доступны сапоги и наголенники горца для уровней с 28-го по 58-й (от 1 зол. 7 сер. до 13 зол. 65 сер.). Они повышают скорость бега.",
	-- {npc:15127} Samuel Hawke
	["{npc:15127}: Revered rewards"] = "{npc:15127}: награды за почтение",

	-- Step 9: Samuel Hawke
	-- {item:20073} Cloak of the Honor Guard · {item:20069} Ironbark Staff
	["Exalted gives the Legacy Point \"Master of Arathi Basin\" and opens the epics: the level 60 Highlander's shoulders in every armor type (12g33s to 18g50s), {item:20073} (12g14s), {item:20069} (55g10s) and Sageclaw (44g24s), both from level 55."] = "Превознесение дает очко наследия «Мастер Низины Арати» и открывает эпические предметы: наплечники горца всех типов брони для 60-го уровня (от 12 зол. 33 сер. до 18 зол. 50 сер.), {item:20073} (12 зол. 14 сер.), а также два оружия с 55-го уровня: {item:20069} (55 зол. 10 сер.) и Коготь мудреца (44 зол. 24 сер.).",
	-- {npc:15127} Samuel Hawke
	["{npc:15127}: Exalted rewards"] = "{npc:15127}: награды за превознесение",

	-- Step 10: Control Five Bases
	-- {npc:14983} Field Marshal Oslight · {item:20132} Arathor Battle Tabard
	["At Exalted, {npc:14983} asks your team to hold all five bases at the same time. It pays 200 reputation and the {item:20132}, the only way to get it."] = "При превознесении {npc:14983} попросит вашу команду удержать все пять баз одновременно. Награда — 200 очков репутации и {item:20132}. Другого способа получить накидку нет.",
	-- {zone:1461} Arathi Basin
	["Inside the {zone:1461} battleground (queue at any battlemaster or the battleground screen): all five bases held at once"] = "На поле боя «{zone:1461}» удерживайте все пять баз одновременно. Встаньте в очередь у любого военачальника или через окно полей боя.",

	-- Step 11: Hammerfall
	-- {npc:15021} Deathmaster Dwire
	["{npc:15021}: assault four bases, 200"] = "{npc:15021}: атакуйте четыре базы — 200 репутации",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: three marks, 100"] = "{npc:15350}: три знака — 100 репутации",

	-- Step 12: Arathi Basin (battleground)
	-- {zone:1461} Arathi Basin
	["Assaulting a base means clicking its banner until it turns: you need not hold it. The Warbringer asks for three marks. Forever's PvP gear also costs Marks of Honor along with honor: decide what you want before you hand them in. You can carry at most 30 {zone:1461} marks: hand in or spend them before you reach that."] = "Чтобы атака на базу засчиталась, нажимайте на знамя, пока оно не сменит цвет. Удерживать базу не нужно. Ордынский вестник войны просит три знака. На Forever для покупки PvP-экипировки помимо очков чести нужны почетные знаки, так что перед сдачей решите, что хотите купить. Предел для поля боя «{zone:1461}» — 30 знаков при себе. Сдавайте или тратьте их заранее.",
	["Assault the Stables banner"] = "Атакуйте знамя у стойл",

	-- Step 13: Back to Hammerfall
	-- {area:321} Hammerfall
	["Back to {area:321}"] = "Назад: {area:321}",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: three marks"] = "{npc:15350}: три знака",

	-- Step 14: The Defilers to Friendly
	-- {faction:510} The Defilers
	["{faction:510} to Friendly"] = "{faction:510} до уровня «Дружелюбие»",
	-- {quest:8370} Conquering Arathi Basin · {area:321} Hammerfall
	["Neutral to Friendly is 3000 reputation. In Classic a win paid 100 and its 3 marks bring 50 more at the Warbringer ({quest:8370}, again and again): about 150 a win, some 20 wins. Forever has not published its battleground rates, so count the games as a rough guide. Below level 50 the quests at {area:321} come in a version for your bracket (from level 20): 200 for assaulting the bases, then 100 and 50 per 3 marks at the Warbringer."] = "От равнодушия до дружелюбия нужно 3000 репутации. В Classic за победу давали 100 репутации и 3 знака, а за их сдачу ордынскому вестнику войны — еще 50 (повторяемое задание «{quest:8370}»). Итого около 150 за победу, или примерно 20 побед. На Forever размеры наград за поля боя не опубликованы, так что число боев — лишь ориентир. С 20-го по 49-й уровень в локации «{area:321}» доступны версии заданий для вашей уровневой группы: 200 за атаку на базы, затем у вестника войны — 100 за первые 3 знака и по 50 за следующие тройки.",
	-- {npc:15350} Horde Warbringer · {quest:8370} Conquering Arathi Basin
	["{npc:15350}: {quest:8370} again, 50 reputation for 3 marks"] = "{npc:15350}: повторите «{quest:8370}» — 50 репутации за 3 знака",

	-- Step 15: Take Four Bases
	-- {npc:15021} Deathmaster Dwire · {quest:8122} Take Five Bases
	["At level 60 and Friendly, {npc:15021} asks your team to hold four bases at the same time: 200 reputation, once. It opens {quest:8122} for Exalted."] = "На 60-м уровне при дружелюбии {npc:15021} попросит вашу команду удержать четыре базы одновременно. Награда разовая — 200 репутации. Это открывает задание «{quest:8122}», доступное при превознесении.",

	-- Step 16: The Defilers to Honored
	-- {faction:510} The Defilers
	["{faction:510} to Honored"] = "{faction:510} до уровня «Уважение»",
	-- {npc:15126} Rutherford Twing · {npc:15021} Deathmaster Dwire · {item:20072} Defiler's Talisman · {zone:1461} Arathi Basin
	["Friendly to Honored is 6000 reputation, about 40 wins at the Classic rate. Friendly opens the first rewards at {npc:15126} beside {npc:15021}: the {item:20072} trinket for levels 28, 38, 48 and 58 (72s to 4g12s), and food and bandages that work in {zone:1461} (10s to 20s). He also gives one Defiler's care package at Friendly (pick the one for your level): 10 reputation and a bag of battleground food and bandages."] = "От дружелюбия до уважения нужно 6000 репутации — около 40 побед при наградах Classic. При дружелюбии {npc:15126} продает первые награды (рядом стоит {npc:15021}): аксессуар «{item:20072}» для уровней 28, 38, 48 и 58 (от 72 сер. до 4 зол. 12 сер.), а также еду и бинты для поля боя «{zone:1461}» (от 10 до 20 сер.). При дружелюбии он также дает одну посылку Осквернителя: выберите подходящую по уровню и получите 10 репутации и сумку с едой и бинтами для поля боя.",
	-- {npc:15126} Rutherford Twing
	["{npc:15126}: Friendly rewards"] = "{npc:15126}: награды за дружелюбие",
	-- {npc:15350} Horde Warbringer
	["{npc:15350}: 50 reputation for 3 marks"] = "{npc:15350}: 50 репутации за 3 знака",

	-- Step 17: The Defilers to Revered
	-- {faction:510} The Defilers
	["{faction:510} to Revered"] = "{faction:510} до уровня «Почтение»",
	["Honored to Revered is 12000 reputation, about 80 wins. Honored opens the Defiler's belts in plate, lamellar, chain, mail, leather, lizardhide and cloth for levels 28 to 58 (75s to 8g78s)."] = "От уважения до почтения нужно 12 000 репутации — около 80 побед. При уважении доступны пояса Осквернителя для уровней с 28-го по 58-й: латные, ламеллярные, плетеные, кольчужные, кожаные, из кожи ящерицы и тканевые (от 75 сер. до 8 зол. 78 сер.).",
	-- {npc:15126} Rutherford Twing
	["{npc:15126}: Honored rewards"] = "{npc:15126}: награды за уважение",

	-- Step 18: The Defilers to Exalted
	-- {faction:510} The Defilers
	["{faction:510} to Exalted"] = "{faction:510} до уровня «Превознесение»",
	["Revered to Exalted is 21000 reputation, about 140 wins: half of the whole climb. Revered opens the Defiler's boots and greaves for levels 28 to 58 (1g12s to 13g41s), the ones with the run-speed bonus."] = "От почтения до превознесения нужно 21 000 репутации — около 140 побед. Это половина всего пути. При почтении доступны сапоги и наголенники Осквернителя с прибавкой к скорости бега для уровней с 28-го по 58-й (от 1 зол. 12 сер. до 13 зол. 41 сер.).",
	-- {npc:15126} Rutherford Twing
	["{npc:15126}: Revered rewards"] = "{npc:15126}: награды за почтение",

	-- Step 19: Rutherford Twing
	-- {item:20068} Deathguard's Cloak · {item:20069} Ironbark Staff
	["Exalted gives the Legacy Point \"Master of Arathi Basin\" and opens the epics: the level 60 Defiler's shoulders in every armor type (12g75s to 20g), {item:20068} (13g18s), {item:20069} (50g46s) and Mindfang (42g83s), both from level 55."] = "За превознесение вы получите очко наследия «Мастер Низины Арати». Станут доступны эпические предметы: наплечники Осквернителя всех типов брони для 60-го уровня (от 12 зол. 75 сер. до 20 зол.), {item:20068} (13 зол. 18 сер.), а также два оружия с 55-го уровня: {item:20069} (50 зол. 46 сер.) и Мозгоклык (42 зол. 83 сер.).",
	-- {npc:15126} Rutherford Twing
	["{npc:15126}: Exalted rewards"] = "{npc:15126}: награды за превознесение",

	-- Step 20: Take Five Bases
	-- {npc:15021} Deathmaster Dwire · {item:20131} Battle Tabard of the Defilers
	["At Exalted, {npc:15021} asks your team to hold all five bases at the same time. It pays 200 reputation and the {item:20131}, the only way to get it."] = "При превознесении {npc:15021} попросит вашу команду удержать все пять баз одновременно. Награда — 200 репутации и {item:20131}. Другого способа получить накидку нет.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Exalted with the League of Arathor earns a Legacy Point."] = "Превознесение у Лиги Аратора дает очко наследия.",
	-- ["Exalted with {faction:510} earns a Legacy Point."] = "Превознесение у фракции {faction:510} дает очко наследия.",
	-- ["Keep playing {zone:1461}. On Call to Arms: {zone:1461} weekends the {npc:15350} in the capitals takes three Arathi Basin Marks of Honor for extra reputation."] = "Продолжайте играть: {zone:1461}. В выходные «К оружию!» ({zone:1461}) {npc:15350} в столицах принимает три почетных знака Низины Арати за дополнительную репутацию.",
	-- ["Keep playing {zone:1461}. On Call to Arms: {zone:1461} weekends the {npc:15351} in the capitals takes three Arathi Basin Marks of Honor for extra reputation."] = "Продолжайте играть: {zone:1461}. В выходные «К оружию!» ({zone:1461}) {npc:15351} в столицах принимает три почетных знака Низины Арати за дополнительную репутацию.",
	-- ["Keep playing {zone:1461}; wins with many bases held pay the most."] = "Продолжайте играть: {zone:1461}; больше всего дают победы с множеством удержанных баз.",
	-- ["{faction:509} fights for {zone:1461} from {area:320}. Their reputation comes from the battleground: the resources your team gathers pay it to everyone, so holding more bases for longer pays more. Queue at any battlemaster. Forever's Legacy Diplomat perk increases reputation gains."] = "{faction:509} сражается за зону {zone:1461}, база – {area:320}. Репутацию дает поле боя: ресурсы, собранные командой, приносят ее всем, так что чем больше баз и дольше, тем больше репутации. Встаньте в очередь у любого военачальника поля боя. Бонус наследия Forever «Дипломат» ускоряет рост репутации.",
	-- ["{faction:510} fight for {zone:1461} from {area:321}. Their reputation comes from the battleground: the resources your team gathers pay it to everyone, so holding more bases for longer pays more. Queue at any battlemaster. Forever's Legacy Diplomat perk increases reputation gains."] = "{faction:510} сражаются за зону {zone:1461}, база – {area:321}. Репутацию дает поле боя: ресурсы, собранные командой, приносят ее всем, так что чем больше баз и дольше, тем больше репутации. Встаньте в очередь у любого военачальника поля боя. Бонус наследия Forever «Дипломат» ускоряет рост репутации.",
	-- ["{npc:14983}'s The Battle for {zone:1461}! (assault every base) and Control Four Bases / Control Five Bases are one-time quests; {npc:14984} beside him takes Arathi Resource Crates."] = "Задания от NPC {npc:14983} – «Битва за Низину Арати» ({zone:1461}; атакуйте каждую базу) и «Контроль над четырьмя базами» / «Контроль над пятью базами» – одноразовые; {npc:14984} рядом с ним принимает: {item:19725}.",
	-- ["{npc:15021}'s The Battle for {zone:1461}! (assault every base) and Take Four Bases / Take Five Bases are one-time quests; {npc:15022} beside him takes Arathi Resource Crates."] = "Задания от NPC {npc:15021} – «Битва за Низину Арати» ({zone:1461}; атакуйте каждую базу) и «Захват четырех баз» / «Занять пять баз» – одноразовые; {npc:15022} рядом с ним принимает: {item:19725}.",
	-- ["{npc:15126} hands out one Defiler's care package by level"] = "{npc:15126} выдает по одному полевому комплекту Осквернителей за уровень",
	-- ["{npc:15127} hands out one Arathor care package by level"] = "{npc:15127} выдает по одному полевому комплекту Лиги Аратора за уровень",
}
