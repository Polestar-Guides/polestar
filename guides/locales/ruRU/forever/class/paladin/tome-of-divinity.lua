-- Russian (ruRU): the guide forever/class/paladin/tome-of-divinity (forever/class/paladin/tome-of-divinity.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:7328} Redemption
	["{spell:7328} (Alliance)"] = "{spell:7328} (Альянс)",
	-- {spell:7328} Redemption
	["{spell:7328} at 12, the paladin's resurrection: an easy chain through your capital and its home zone."] = "{spell:7328} на 12-м уровне, воскрешение паладина: простая цепочка заданий в вашей столице и её родной зоне.",

	-- Step 1: The summons (Human)
	["The summons (Human)"] = "Призыв (человек)",
	-- {npc:927} Brother Wilhelm · {area:87} Goldshire · {npc:6171} Duthorian Rall · {zone:1453} Stormwind · {npc:5149} Brandur Ironhammer · {zone:1455} Ironforge
	["At 12 {npc:927}, the paladin trainer in {area:87}, sends you to {npc:6171} in {zone:1453}'s Cathedral of Light. The errand is optional, a little XP: {npc:5149} in {zone:1455} gives the same one (taking one closes the other), and {npc:6171} starts the chain without it."] = "На 12-м уровне учитель паладинов {npc:927} в поселении {area:87} отправит вас в Собор Света (город {zone:1453}). Там вас ждёт {npc:6171}. Поручение необязательное и даёт немного опыта. Такое же даёт {npc:5149} в городе {zone:1455}: если принять одно, другое станет недоступно. {npc:6171} начнёт цепочку и без поручения.",

	-- Step 2: The summons (Dwarf)
	["The summons (Dwarf)"] = "Призыв (дворф)",
	-- {npc:5149} Brandur Ironhammer · {zone:1455} Ironforge · {object:32362} Mystic Ward · {npc:6179} Tiza Battleforge · {npc:1232} Azar Stronghammer · {area:131} Kharanos · {npc:928} Lord Grayson Shadowbreaker · {zone:1453} Stormwind
	["At 12 {npc:5149}, the paladin trainer in {zone:1455}'s {object:32362}, sends you upstairs to {npc:6179}. The errand is optional, a little XP: {npc:1232} in {area:131} and {npc:928} in {zone:1453} give the same one (taking one closes the others), and {npc:6179} starts the chain without it."] = "На 12-м уровне учитель паладинов {npc:5149} (город {zone:1455}, район {object:32362}) отправит вас наверх, где вас ждёт {npc:6179}. Поручение необязательное и даёт немного опыта. Такое же дают {npc:1232} в поселении {area:131} и {npc:928} в городе {zone:1453}: если принять одно, остальные станут недоступны. {npc:6179} начнёт цепочку и без поручения.",

	-- Step 3: Duthorian Rall
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, Cathedral of Light"] = "{npc:6171}, Собор Света",

	-- Step 5: The Tome of Divinity
	-- {npc:6171} Duthorian Rall · {quest:2998} Tome of Divinity · {item:2589} Linen Cloth
	["{npc:6171} stands inside the Cathedral of Light. He hands you the {quest:2998}: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask {npc:6171} for a new copy. Bring 10 {item:2589} for the next step if you have it."] = "{npc:6171} стоит внутри Собора Света. Он даст вам книгу «{quest:2998}». Щёлкните по ней правой кнопкой в сумке, чтобы начать следующее задание. Если появится сообщение, что задание уже выполнено, уничтожьте книгу: {npc:6171} даст новую по вашей просьбе. Если есть {item:2589}, возьмите 10 шт. для следующего шага.",
	-- {quest:2998} Tome of Divinity
	["Right-click the {quest:2998}"] = "Щёлкните правой кнопкой по книге «{quest:2998}»",

	-- Step 6: Stephanie Turner
	-- {npc:6174} Stephanie Turner · {object:2096} Trade District · {item:2589} Linen Cloth · {zone:1436} Westfall
	["{npc:6174} stands at a corner in the middle of the {object:2096}, outside a general goods store. She wants 10 {item:2589}: humanoids drop it (Riverpaw gnolls in {zone:1436} about every other kill, Defias and kobolds a little less), or buy it at the Auction House a few steps away in the {object:2096}."] = "{npc:6174} стоит на углу у лавки хозяйственных товаров в центре района {object:2096}. Ей нужен {item:2589} (10 шт.). Он падает с гуманоидов: в зоне {zone:1436} — примерно с каждого второго гнолла из стаи Речной Лапы, с членов Братства Справедливости и кобольдов — чуть реже. Можно и купить его на аукционе в нескольких шагах от неё, в том же районе {object:2096}.",
	-- {item:2589} Linen Cloth
	["{item:2589} x10: humanoids, or the Auction House"] = "{item:2589} x10: гуманоиды или аукцион",

	-- Step 7: The Symbol of Life
	-- {item:6866} Symbol of Life
	["The {item:6866}"] = "{item:6866}",
	-- {npc:6171} Duthorian Rall · {item:6866} Symbol of Life · {npc:6173} Gazin Tenorm · {npc:6172} Henze Faulk
	["Back to the Cathedral. {npc:6171} gives you the {item:6866}; {npc:6173} lies wounded by the altar of the same hall. Keep the symbol: you need it on {npc:6172}. If you lose it, {npc:6171} gives you another (The {item:6866})."] = "Вернитесь в собор. {npc:6171} даст вам {item:6866}. В том же зале у алтаря лежит раненый {npc:6173}. Сохраните знак: следующая цель для него — {npc:6172}. Если потеряете знак, {npc:6171} выдаст ещё один ({item:6866}).",

	-- Step 8: Henze Faulk
	-- {npc:6172} Henze Faulk · {area:56} Heroes' Vigil · {area:86} Stone Cairn Lake · {item:6866} Symbol of Life · {spell:116} Frostbolt
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} lies dead on {area:56}, the island in {area:86} in eastern Elwynn, on top of one of the mounds around the stone circle. Target his body and use the {item:6866} to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes. The Defias Rogue Wizards on the island (level 9-10) cast {spell:116} from far off: they stand apart, so pull one at a time."] = "На востоке Элвиннского леса найдите озеро {area:86} и остров {area:56}. Там на вершине одного из холмов вокруг каменного круга лежит мёртвый {npc:6172}. Выберите его тело целью и используйте {item:6866}, чтобы воскресить его, затем поговорите с ним. Если другой паладин только что воскресил его, тело появится снова примерно в течение трёх минут. Бродячие волшебники Братства Справедливости на острове (уровни 9–10) издалека применяют заклинание «{spell:116}». Они стоят порознь, так что выманивайте их по одному.",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["{item:6866} on {npc:6172}'s body"] = "Используйте {item:6866}. Цель — мёртвый {npc:6172}",

	-- Step 9: The Defias Script
	-- {item:6846} Defias Script
	["The {item:6846}"] = "{item:6846}",
	-- {npc:6172} Henze Faulk · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["The Defias Rogue Wizards around the big stone tablet east of {npc:6172} carry the {item:6846}: about one kill in two drops it, but some players need many kills. They respawn in three minutes."] = "К востоку от места, где лежит {npc:6172}, вокруг большой каменной плиты стоят бродячие волшебники Братства Справедливости. С них падает {item:6846} — примерно с каждого второго, но некоторым игрокам приходится убить многих. Волшебники появляются снова через три минуты.",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: волшебники-плуты из Братства Справедливости",

	-- Step 10: Redemption
	-- {npc:6173} Gazin Tenorm · {npc:6171} Duthorian Rall · {spell:7328} Redemption
	["Back to the Cathedral of Light: {npc:6173} takes the script, {npc:6171} teaches you {spell:7328}."] = "Вернитесь в Собор Света: {npc:6173} заберёт документ, а {npc:6171} обучит вас заклинанию «{spell:7328}».",

	-- Step 11: Tiza Battleforge
	-- {npc:6179} Tiza Battleforge · {object:32386} Hall of Mysteries
	["{npc:6179}, upstairs in the {object:32386}"] = "{npc:6179} — наверху ({object:32386})",

	-- Step 14: The Tome of Divinity
	-- {npc:6179} Tiza Battleforge · {object:32386} Hall of Mysteries · {object:32362} Mystic Ward · {quest:2997} Tome of Divinity · {item:2589} Linen Cloth
	["{npc:6179} stands upstairs in the {object:32386}, in the {object:32362}: take the ramp at the back of the hall. She hands you the {quest:2997}: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask {npc:6179} for a new copy. Bring 10 {item:2589} for the next step if you have it."] = "В районе {object:32362} находится {object:32386}. Поднимитесь по пандусу в глубине зала. Наверху стоит {npc:6179}. Она даст вам книгу «{quest:2997}». Щёлкните по ней правой кнопкой в сумке, чтобы начать следующее задание. Если появится сообщение, что задание уже выполнено, уничтожьте книгу: {npc:6179} даст новую по вашей просьбе. Если есть {item:2589}, возьмите 10 шт. для следующего шага.",
	-- {quest:2997} Tome of Divinity
	["Right-click the {quest:2997}"] = "Щёлкните правой кнопкой мыши по «{quest:2997}».",

	-- Step 15: John Turner
	-- {npc:6175} John Turner · {item:2589} Linen Cloth · {zone:1432} Loch Modan
	-- plural, as words: Dark Iron Ambushers = {npc:1981} Dark Iron Ambusher
	["{npc:6175} walks the outer ring of the Commons, past the front gate, the bank and the Auction House. He wants 10 {item:2589}: humanoids drop it (in {zone:1432} the Dark Iron Ambushers, Tunnel Rat kobolds and Stonesplinter troggs about two kills in five), or buy it at the Auction House on his ring."] = "{npc:6175} ходит по внешнему кольцу Общего зала мимо главных ворот, банка и аукциона. Ему нужен {item:2589} — 10 шт. Материал выпадает с гуманоидов: в зоне {zone:1432} его можно добыть с засадников из клана Чёрного Железа, кобольдов-туннельщиков и троггов из племени Камнедробов примерно в двух случаях из пяти. Можно и купить его на аукционе по пути следования Тернера.",

	-- Step 16: The Symbol of Life
	-- {object:32386} Hall of Mysteries · {npc:6179} Tiza Battleforge · {item:6866} Symbol of Life · {npc:6178} Muiredon Battleforge · {npc:6177} Narm Faulk
	["Back upstairs in the {object:32386}. {npc:6179} gives you the {item:6866}; her husband {npc:6178} rests on the same floor. Keep the symbol: you need it on {npc:6177}. If you lose it, {npc:6179} gives you another (The {item:6866})."] = "Вернитесь наверх, в {object:32386}. {npc:6179} даст вам {item:6866}; её муж {npc:6178} отдыхает на том же этаже. Сохраните знак: он понадобится для цели {npc:6177}. Если потеряете знак, {npc:6179} даст вам новый ({item:6866}).",

	-- Step 17: Narm Faulk
	-- {npc:6177} Narm Faulk · {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:131} Kharanos · {area:212} Helm's Bed Lake · {object:147516} Dark Iron · {item:6866} Symbol of Life
	["{npc:6177} lies dead in {zone:1426}, not {zone:1432}: east past {area:131}, north-east of Ironband's compound, on the smallest of three little hills between {area:212} and the {object:147516} camp. Target his body and use the {item:6866} to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes."] = "{npc:6177} лежит мёртвым. Нужная зона — {zone:1426}, а не {zone:1432}. Идите на восток мимо поселения {area:131}. Тело лежит к северо-востоку от лагеря Сталекрута, на самом маленьком из трёх холмов между местом {area:212} и лагерем клана {object:147516}. Возьмите тело в цель, примените {item:6866}, чтобы воскресить его, и поговорите с ним. Если другой паладин только что воскресил его, тело появится снова примерно в течение трёх минут.",
	-- {item:6866} Symbol of Life · {npc:6177} Narm Faulk
	["{item:6866} on {npc:6177}'s body"] = "Цель: {npc:6177}. Примените {item:6866} к его телу.",

	-- Step 18: The Dark Iron Script
	-- {item:6847} Dark Iron Script
	["The {item:6847}"] = "{item:6847}",
	-- {item:6847} Dark Iron Script
	["The Dark Iron Spies (level 9-11, twelve of them) sneak around the little house below the lake, just south of Narm; you see them from his hill. About one kill in two drops the {item:6847}. They run for help at low health: finish them or step back. They respawn in three minutes."] = "Двенадцать шпионов из клана Чёрного Железа (9–11-го уровня) крадутся вокруг домика ниже озера, чуть южнее Нарма. С его холма их видно. Примерно с каждого второго выпадает {item:6847}. Когда у них остаётся мало здоровья, они бегут за помощью: добейте их или отступите. Они появляются снова через три минуты.",
	-- {item:6847} Dark Iron Script
	["{item:6847}: Dark Iron Spies"] = "{item:6847}: шпионы из клана Черного Железа",

	-- Step 19: Redemption
	-- {object:32386} Hall of Mysteries · {npc:6178} Muiredon Battleforge · {npc:6179} Tiza Battleforge · {spell:7328} Redemption
	["Back up to the {object:32386}: {npc:6178} takes the script, {npc:6179} teaches you {spell:7328}."] = "Вернитесь наверх, в {object:32386}: {npc:6178} заберёт послание, а {npc:6179} научит вас заклинанию «{spell:7328}».",
}
