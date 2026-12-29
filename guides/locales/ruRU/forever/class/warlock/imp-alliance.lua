-- Russian (ruRU): the guide forever/class/warlock/imp-alliance (forever/class/warlock/imp-alliance.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Imp (Alliance)"] = "Бес (Альянс)",
	["Your first demon at level 1-4: the imp, from your start zone's warlock trainer."] = "Ваш первый демон на 1-4 уровне: бес, у учителя чернокнижников в стартовой зоне.",

	-- Step 1: Drusilla La Salle (Humans)
	-- {npc:459} Drusilla La Salle
	["{npc:459} (Humans)"] = "{npc:459} (люди)",
	-- {item:9576} Tainted Letter · {npc:197} Marshal McBride · {npc:459} Drusilla La Salle · {area:24} Northshire Abbey
	["Your first letter ({item:9576}, from {npc:197} after Kobold Camp Cleanup) points you to {npc:459}, the warlock trainer in the little graveyard beside {area:24}. She asks for a book the Defias stole."] = "После задания «Зачистка лагеря кобольдов» {npc:197} вручит вам первое письмо — {item:9576}. В нём сказано, что вас ждёт {npc:459}, учитель чернокнижников на маленьком кладбище; рядом находится {area:24}. Она попросит вернуть книгу, которую украло Братство Справедливости.",

	-- Step 2: The Stolen Books
	-- {object:83763} Stolen Books
	["The {object:83763}"] = "{object:83763}",
	-- plural, as words: Defias Thugs = {npc:38} Defias Thug
	["The Defias tent stands in the vineyard east of the Abbey. The book is small: it lies on the ground just right of the tent's opening, beside a blue jug. Three Defias Thugs (level 3-4) guard the tent; pull them one at a time, or step inside the tent and click the book, where they cannot reach you. The book respawns three minutes after someone takes it."] = "Палатка Братства Справедливости стоит в винограднике к востоку от аббатства. Книжка маленькая и лежит на земле сразу справа от входа в палатку, рядом с синим кувшином. Палатку охраняют трое головорезов из Братства Справедливости (3–4-й уровень). Выманивайте их по одному или зайдите в палатку и нажмите на книгу: там они вас не достанут. Книга снова появится через три минуты после того, как её заберут.",
	-- {item:6785} Powers of the Void · {object:83763} Stolen Books
	["{item:6785}, from the {object:83763}"] = "{item:6785}, из ящика ({object:83763})",

	-- Step 3: Summon Imp
	-- {npc:459} Drusilla La Salle · {spell:688} Summon Imp
	["{npc:459} teaches you {spell:688} at the hand-in: summon it right away, it costs nothing and fights beside you."] = "Когда вы сдадите задание, {npc:459} научит вас заклинанию «{spell:688}». Сразу призовите беса: призыв ничего не стоит, а бес будет сражаться рядом с вами.",

	-- Step 4: Alamar Grimm (Gnomes)
	-- {npc:460} Alamar Grimm
	["{npc:460} (Gnomes)"] = "{npc:460} (гномы)",
	-- {item:9577} Tainted Memorandum · {npc:658} Sten Stoutarm · {npc:460} Alamar Grimm · {area:77} Anvilmar
	-- plural, as words: Feather Charms = {item:6753} Feather Charm
	["Your first letter ({item:9577}, from {npc:658} after Dwarven Outfitters) points you to {npc:460}, the warlock trainer upstairs inside {area:77}. He asks for three Feather Charms."] = "После задания «Дворфийские экипировщики» {npc:658} даст вам первое письмо — {item:9577}. В нём сказано, куда идти: {area:77}, верхний этаж. Там вас ждёт {npc:460}, учитель чернокнижников. Он попросит три оберега из перьев.",

	-- Step 5: Feather Charms
	-- plural, as words: Feather Charms = {item:6753} Feather Charm
	["Feather Charms"] = "Обереги из перьев",
	-- {area:77} Anvilmar · {area:132} Coldridge Valley
	-- plural, as words: Frostmane Novices = {npc:946} Frostmane Novice
	["The Frostmane Novices (level 3-4) sit at the back of the troll cave south of {area:77}, near Grek'nir the Cold by the icy pool: take the left tunnel past the entrance. Four kills in five drop a charm, but only two or three novices spawn, so you may wait out their three-minute respawn. They throw frostbolts from range; the Troll Whelps at the cave mouth jump anyone who passes. With the charms, your hearthstone takes you straight back: a new character's is set to {area:132}."] = "Послушники племени Мерзлогривов (3–4-го уровня) сидят в глубине пещеры троллей к югу от места {area:77}, у ледяного водоёма рядом с Грек'ниром Холодным. За входом сверните в левый туннель. Оберег выпадает в четырёх случаях из пяти, но послушников всего двое или трое, так что, возможно, придётся подождать три минуты, пока они появятся снова. Они бьют издалека ледяными стрелами, а юные тролли у входа нападают на всех, кто проходит мимо. Собрав обереги, вернитесь камнем возвращения: у нового персонажа место привязки — {area:132}.",

	-- Step 6: Summon Imp
	-- {npc:460} Alamar Grimm · {spell:688} Summon Imp
	["{npc:460} teaches you {spell:688} at the hand-in: summon it right away, it costs nothing and fights beside you."] = "Когда вы сдадите задание, {npc:460} научит вас заклинанию «{spell:688}». Сразу призовите беса: призыв ничего не стоит, а бес сражается вместе с вами.",
}
