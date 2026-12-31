//! Need or Greed on a loot roll (addon/Polestar/Gear/Roll.lua, shown by UI/PartyLoot.lua, #7345), with and
//! without ForeverLevelingBiS and with nobody else in the party running Polestar.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SETUP: &str = r#"
local G, PL, T = Polestar.Gear, Polestar.UI.PartyLoot, Polestar.Theme
Polestar.ItemDB.Register({ schema = 1, build = "test" }, {
	[9001] = "1 20 15 2 4 3 str5 sta3 armor150",
	[9002] = "1 25 20 2 4 3 str10 sta4 armor170",
	[9003] = "1 25 20 2 4 3 str10 sta4 armor170",
	[9004] = "1 20 15 2 4 1 int10 spi5 armor30",
	[9005] = "1 35 40 2 4 3 str8 sta8 armor300",
	[9006] = "1 35 30 2 4 4 str8 sta8 armor300",
	[9040] = "16 20 15 2 4 1 sta3",
	[9050] = "11 20 15 2 4 0 sta3",
})
for id = 9001, 9050 do g.defineItem("item:" .. id, { name = "Item " .. id, sellPrice = 1200, minLevel = id == 9005 and 40 or 15 }) end
g.defineItem("item:2589", { name = "Linen Cloth", classID = 7, sellPrice = 13 })
g.defineItem("item:6256", { name = "Fishing Pole", classID = 2, subclassID = 20, equipLoc = "INVTYPE_2HWEAPON", sellPrice = 5 })
g.defineItem("item:2901", { name = "Mining Pick", classID = 2, subclassID = 14, equipLoc = "INVTYPE_WEAPON", sellPrice = 16 })
local names = { [9001] = "Worn Helm", [9002] = "Better Helm", [9003] = "Unscored Helm", [9004] = "Cloth Cap", [9005] = "Later Helm",
	[9006] = "Plate Helm", [9040] = "Cloak", [9050] = "Ring", [2589] = "Linen Cloth", [6256] = "Fishing Pole", [2901] = "Mining Pick" }
local onRoll, canNeed = {}, true
function GetLootRollItemLink(id) local i = onRoll[id]; return i and "|cff1eff00|Hitem:" .. i .. "::::::::|h[" .. names[i] .. "]|h|r" end
function GetLootRollItemInfo(id) return 1, names[onRoll[id]], 1, 2, false, canNeed, true end
local rawInfo, rawInstant = C_Item.GetItemInfo, C_Item.GetItemInfoInstant
local function short(link) return type(link) == "string" and link:match("item:%d+") or link end
function C_Item.GetItemInfo(link) return rawInfo(short(link)) end
function C_Item.GetItemInfoInstant(link) return rawInstant(short(link)) end
local function roll(id, item, ms) onRoll[id] = item; stub.fire("START_LOOT_ROLL", id, ms or 60000) end
local function bare(t) return (t:gsub("|cff%x%x%x%x%x%x", ""):gsub("|r", "")) end
-- A card as drawn: the chip, the item, the words of why.
local function cards()
	local out = {}
	for _, c in ipairs(PL.Frame() and PL.Frame():IsShown() and PL.Frame().cards or {}) do
		if c:IsShown() then
			local parts = { c.Chip:IsShown() and c.Chip.Text:GetText() or "-", c.Name:GetText() }
			if c.Why:IsShown() then parts[#parts + 1] = bare(c.Why:GetText() .. (c.Gain:IsShown() and "  " .. c.Gain:GetText() or "")) end
			out[#out + 1] = table.concat(parts, " | ")
		end
	end
	return out
end
local function say(item) roll(1, item); local out = cards()[1] or false; stub.fire("CANCEL_LOOT_ROLL", 1); return out end
local function shown() local f = PL.Frame(); return f and f:IsShown() or false end
g.equip(1, "item:9001")
G.RefreshPlayer()
"#;

// Helms against the worn one, the cloak and the ring against nothing; 9003 has no score. PENDING: 9002 is on its way.
const FLB: &str = r#"
local scores = { [9001] = 80, [9002] = 100, [9004] = 40, [9005] = 130, [9040] = 10, [9050] = 5 }
local function id(item) return type(item) == "number" and item or tonumber(tostring(item):match("item:(%d+)")) end
ForeverLevelingBiS_API = { version = 2, OnChanged = function() end,
	ScoreItem = function(i) if PENDING and id(i) == 9002 then return nil, true end return scores[id(i)] end,
	GetGain = function(i)
		i = id(i)
		if PENDING and i == 9002 then return nil, true end
		if not scores[i] or i == 9005 then return nil end
		if i == 9040 or i == 9050 then return scores[i] end
		return scores[i] - (GetInventoryItemLink("player", 1) and 80 or 0)
	end }
"#;

fn run(flb: bool, script: &str) -> Vec<Value> {
	run_files(flb, &["stub_world.lua", "stub_gear.lua"], &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "Maps/Maps.lua", "UI/UI.xml"], script)
}

// In a party with Ana, who runs Polestar.
fn party(script: &str) -> Vec<Value> {
	run_files(
		true,
		&["stub_world.lua", "stub_gear.lua", "stub_party.lua"],
		&["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "Maps/Maps.lua", "UI/UI.xml", "Quests/QuestDB.lua", "Quests/Party.lua"],
		&[
			r#"
local P, p = Polestar.Party, stub.party
local function ana(text) p.receive("Ana-TestRealm", text) end
local function told() local out = {}; for _, m in ipairs(p.sent) do if m.text:sub(1, 3) == "2R|" then out[#out + 1] = m.chatType .. " " .. m.text end end return out end
"#,
			script,
		]
		.concat(),
	)
}

fn run_files(flb: bool, stubs: &[&'static str], files: &[&str], script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: stubs.to_vec(),
		before: format!(
			"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = \"WARRIOR\", \"Warrior\", 1, 30
HEADSLOT, BACKSLOT, NEED, GREED = \"Head\", \"Back\", \"Need\", \"Greed\"
{}",
			if flb { FLB } else { "" }
		),
		addons: vec![Addon::files("Polestar", files)],
		login: true,
		script: [SETUP, script].concat(),
		..Default::default()
	})
}

#[test]
fn a_roll_says_need_on_an_upgrade_and_greed_on_the_rest() {
	let out = run(
		true,
		"emit({ say(9002), say(9040), say(9004), say(9006), say(9005), say(9003), say(9001) })
canNeed = false
emit(say(9002))
-- The worn helm is known by its item and suffix, whatever else its link holds; a second ring still fits.
g.equip(11, \"item:9050\")
emit(say(9050))
canNeed = true
roll(1, 9002)
local c, legible = PL.Frame().cards[1], { T.Legible(0x1e / 255, 1, 0) }
local function same(fs, r, g, b) local x, y, z = fs:GetTextColor(); return math.abs(x - r) + math.abs(y - g) + math.abs(z - b) < 0.01 end
emit({ need = same(c.Chip.Text, T.Color(\"success\")), name = same(c.Name, unpack(legible)) })",
	);
	assert_eq!(
		out[0],
		json!([
			"Need | Better Helm | Upgrade for you  +25%",
			"Need | Cloak | Upgrade for you",
			"Greed | Cloth Cap | Not an upgrade",
			false,
			"Greed | Later Helm | Not until level 40",
			false,
			"Greed | Worn Helm | You have one"
		]),
		"plate at 30 has no score, and neither has the unscored helm"
	);
	assert_eq!(out[1], "Greed | Better Helm | Need isn't offered", "the game offers no Need");
	assert_eq!(out[2], false);
	assert_eq!(out[3], json!({ "need": true, "name": true }), "Need in the gain's green, the item in its quality's colour");
}

#[test]
fn without_flb_only_what_the_class_can_never_wear_gets_a_pick() {
	let out = run(
		false,
		"emit({ say(9002), say(9005) })
w.class, w.className, w.classID = \"MAGE\", \"Mage\", 8
G.RefreshPlayer()
emit({ say(9002), say(9004) })",
	);
	assert_eq!(out[0], json!([false, false]));
	assert_eq!(out[1], json!(["Greed | Better Helm | You can't use it", false]));
}

#[test]
fn cloth_tools_and_fishing_poles_say_nothing() {
	let out = run(true, "emit({ say(2589), say(6256), say(2901), shown() })");
	assert_eq!(out[0], json!([false, false, false, false]));
}

#[test]
fn a_secret_link_says_nothing_and_a_secret_need_flag_leaves_the_advice() {
	let out = run(
		true,
		"local link = \"|cff1eff00|Hitem:9002::::::::|h[Better Helm]|h|r\"
g.secret[link] = true
emit({ say(9002), shown() })
g.secret[link] = nil
canNeed = false
g.secret[false] = true
emit(say(9002))",
	);
	assert_eq!(out[0], json!([false, false]));
	assert_eq!(out[1], "Need | Better Helm | Upgrade for you  +25%");
}

#[test]
fn rolls_stand_together_each_goes_with_its_own_and_a_score_on_its_way_is_said_once_there() {
	let out = run(
		true,
		"PENDING = true
G.Invalidate(\"items\")
roll(1, 9002); roll(2, 9004)
emit(cards())
PENDING = false
G.Invalidate(\"items\")
emit(cards())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
emit(cards())
roll(3, 9040, 5000)
stub.advance(6.5)
emit(cards())
stub.advance(60)
emit({ #cards(), shown() })",
	);
	let cap = "Greed | Cloth Cap | Not an upgrade";
	assert_eq!(out[0], json!([cap]));
	assert_eq!(out[1], json!(["Need | Better Helm | Upgrade for you  +25%", cap]));
	assert_eq!(out[2], json!([cap]));
	assert_eq!(out[3], json!([cap]), "the cloak's time ran out");
	assert_eq!(out[4], json!([0, false]));
}

#[test]
fn the_setting_and_gear_advice_turn_it_off_and_on_even_mid_roll() {
	let out = run(
		true,
		"roll(1, 9002)
emit({ #cards(), shown() })
Polestar.Set(\"gear.rollAdvice\", false)
emit({ #cards(), shown(), say(9004) })
Polestar.Set(\"gear.rollAdvice\", true)
emit(say(9004) ~= false)
Polestar.Set(\"gear.enabled\", false)
emit(say(9004))",
	);
	assert_eq!(out[0], json!([1, true]));
	assert_eq!(out[1], json!([0, false, false]));
	assert_eq!(out[2], true);
	assert_eq!(out[3], false);
}

#[test]
fn an_item_that_helps_a_partner_more_is_greed_and_your_gain_goes_out_once_per_roll() {
	let out = party(
		"roll(1, 9002)
emit(told())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
p.join(\"Ana\"); ana(\"1H|0.6.0\"); stub.advance(8)
roll(2, 9002)
G.Invalidate(\"items\")
emit(told())
ana(\"2R|9002:0|40\")
emit(cards())
ana(\"2R|9002:0|10\")
emit(cards())
stub.fire(\"CANCEL_LOOT_ROLL\", 2)
roll(3, 9002)
emit(#cards())
roll(4, 9004)
ana(\"2R|9004:0|e\")
ana(\"2R|9004:77|50\")
roll(5, 2589)
emit(cards())
emit(told())",
	);
	let mine = "Need | Better Helm | Upgrade for you  +25%";
	assert_eq!(out[0], json!({}), "nobody there runs Polestar: nothing goes out");
	assert_eq!(out[1], json!(["PARTY 2R|9002:0|25"]), "once, however often the line is worked out");
	assert_eq!(out[2], json!(["Greed | Better Helm | Best for Ana  +40%"]));
	assert_eq!(out[3], json!(["Need | Better Helm | Best for you  +25%"]), "yours is the bigger one");
	assert_eq!(out[4], 1, "the next roll of it starts afresh");
	assert_eq!(out[5], json!([mine, "Greed | Cloth Cap | Best for Ana"]), "another suffix is another item, cloth is nobody's");
	assert_eq!(out[6], json!(["PARTY 2R|9002:0|25", "PARTY 2R|9002:0|25"]), "no upgrade, no message");
}

#[test]
fn the_card_has_one_answer_whoever_gains() {
	let out = party(
		"p.join(\"Ana\"); p.join(\"Ben\"); ana(\"1H|0.6.0\"); p.receive(\"Ben-TestRealm\", \"1H|0.6.0\"); stub.advance(8)
roll(1, 9002)
ana(\"2R|9002:0|50\"); p.receive(\"Ben-TestRealm\", \"2R|9002:0|e\")
emit(cards())
p.receive(\"Ben-TestRealm\", \"2R|9002:0|30\")
emit(cards())
ana(\"2R|9002:0|30\"); p.receive(\"Ben-TestRealm\", \"2R|9002:0|5\")
emit(cards())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
-- No score of your own: named, but nothing to press on their account.
roll(2, 9003); ana(\"2R|9003:0|25\")
emit(cards())",
	);
	assert_eq!(out[0], json!(["Greed | Better Helm | Best for Ben"]), "an empty slot goes before any percent");
	assert_eq!(out[1], json!(["Greed | Better Helm | Best for Ana  +50%"]));
	assert_eq!(out[2], json!(["Need | Better Helm | Also good for Ana  +25%"]), "a near tie: roll for it");
	assert_eq!(out[3], json!(["- | Unscored Helm | Best for Ana  +25%"]));
}

#[test]
fn a_refused_message_is_tried_again_while_the_roll_is_up() {
	let out = party(
		"p.join(\"Ana\"); ana(\"1H|0.6.0\"); stub.advance(8)
p.result = 3
local before = #told()
roll(1, 9002)
stub.advance(3.5)
local refused = #told() - before
p.result = 0
stub.advance(3)
local sent = #told() - before
stub.advance(20)
emit({ refused = refused, sent = sent, later = #told() - before })
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
p.result, before = 3, #told()
roll(2, 9002)
stub.fire(\"CANCEL_LOOT_ROLL\", 2)
stub.advance(20)
emit(#told() - before)",
	);
	assert_eq!(out[0], json!({ "refused": 2, "sent": 3, "later": 3 }), "again until it goes out, then no more");
	assert_eq!(out[1], 1, "the roll is over: not tried again");
}

#[test]
fn sharing_showing_and_the_setting_each_hold_for_partner_upgrades() {
	let out = party(
		"p.join(\"Ana\"); ana(\"1H|0.6.0\"); stub.advance(8)
Polestar.Set(\"party.share\", false)
roll(1, 9002); ana(\"2R|9002:0|40\")
emit({ told = #told(), lines = #cards() })
emit(cards())
Polestar.Set(\"party.share\", true); Polestar.Set(\"party.show\", false)
emit(cards())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
Polestar.Set(\"party.show\", true); Polestar.Set(\"gear.rollAdvice\", false)
local before = #told()
roll(2, 9002); ana(\"2R|9002:0|40\")
emit({ told = #told() - before, lines = #cards() })",
	);
	assert_eq!(out[0], json!({ "told": 0, "lines": 1 }), "not sharing");
	assert_eq!(out[1], json!(["Greed | Better Helm | Best for Ana  +40%"]), "theirs still shows");
	assert_eq!(out[2], json!(["Need | Better Helm | Upgrade for you  +25%"]), "not showing: only yours");
	assert_eq!(out[3], json!({ "told": 0, "lines": 0 }));
}

#[test]
fn the_roll_message_round_trips_and_other_decoders_drop_it() {
	let out = party(
		"emit({ P.EncodeRoll(\"9002:0\", 24.6), P.EncodeRoll(\"9002:-12\", \"e\"), P.EncodeRoll(\"9002:0\", 5000), P.EncodeRoll(\"9002:0\", 0.2) })
emit({ P.EncodeRoll(\"9002:0\", 0) == nil, P.EncodeRoll(\"9002:0\") == nil, P.EncodeRoll(nil, 5) == nil })
emit({ P.DecodeRoll(\"2R|9002:0|25|later\") }); emit({ P.DecodeRoll(\"2R|9002:-12|e\") })
emit({ P.DecodeRoll(\"2R|9002:0|1000\") == nil, P.DecodeRoll(\"2R|9002|5\") == nil, P.DecodeRoll(\"2R|9002:0|x\") == nil, P.DecodeRoll(\"1R|9002:0|5\") == nil })
local m = \"2R|9002:0|25\"
emit({ P.Decode(m) == nil, P.DecodePos(m) == nil, P.DecodeUnit(m) == nil, P.DecodeAt(m) == nil, P.DecodeAnswer(m) == nil, P.DecodeWhy(m) == nil,
	P.DecodeDone(m) == nil, P.DecodeRest(m) == nil, P.DecodeHello(m) == nil })
emit({ P.RollItem(\"|Hitem:9002:0:0:0:0:0:1180:0:30|h[x]|h\"), P.RollItem(\"item:9002\"), P.RollItem(5) == nil })",
	);
	assert_eq!(out[0], json!(["2R|9002:0|25", "2R|9002:-12|e", "2R|9002:0|999", "2R|9002:0|1"]));
	assert_eq!(out[1], json!([true, true, true]));
	assert_eq!(out[2], json!(["9002:0", 25]));
	assert_eq!(out[3], json!(["9002:-12", "e"]));
	assert_eq!(out[4], json!([true, true, true, true]));
	assert_eq!(out[5], json!([true, true, true, true, true, true, true, true, true]));
	assert_eq!(out[6], json!(["9002:1180", "9002:0", true]));
}

#[test]
fn many_rolls_stay_a_short_stack_and_the_next_one_follows() {
	let out = run(
		true,
		"for i = 1, 6 do roll(i, i == 5 and 9004 or 9002) end
emit(#cards())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
emit({ #cards(), cards()[4] })",
	);
	assert_eq!(out[0], 4);
	assert_eq!(out[1], json!([4, "Greed | Cloth Cap | Not an upgrade"]));
}

#[test]
fn a_long_name_gives_way_to_the_number() {
	let out = run(
		true,
		"local LC, link = Polestar.UI.LootCard, \"|cff1eff00|Hitem:9002::::::::|h[Helm]|h|r\"
local c = LC.New(UIParent)
local function room(why)
	LC.Set(c, { link = link, pick = \"greed\", why = why, gain = 62 }, 260)
	return { bare(c.Gain:GetText()), c.Why:GetWidth() + c.Gain:GetStringWidth() + c.Chip:GetWidth() + 32 + 8 * 2 <= 260 }, c.Why:GetWidth()
end
local long, wide = room(\"Best for \" .. (\"W\"):rep(60))
local short, narrow = room(\"Ana\")
emit({ long, short, narrow < wide })",
	);
	assert_eq!(out[0], json!([["+62%", true], ["+62%", true], true]), "and it follows a short one closely");
}

#[test]
fn a_members_name_reads_on_a_light_look() {
	let out = party(
		"p.join(\"Ana\"); p.set(\"Ana\", { level = 30, class = \"PRIEST\", classID = 5, race = \"Human\", raceID = 1 })
ana(\"1H|0.6.0\"); stub.advance(8)
for _, look in ipairs({ \"vellum\", \"polestar\" }) do
	Polestar.Set(\"ui.skin\", look)
	roll(1, 9002); ana(\"2R|9002:0|60\")
	local r, g, b = PL.Frame().cards[1].Why:GetText():match(\"|cff(%x%x)(%x%x)(%x%x)Ana\")
	local function part(v) return tonumber(v, 16) / 255 end
	emit(Polestar.Theme.Contrast({ part(r), part(g), part(b) }, Polestar.Theme.Palette().panel) >= 4.4)
	stub.fire(\"CANCEL_LOOT_ROLL\", 1)
end",
	);
	assert_eq!(out, [json!(true), json!(true)], "white on cream would not");
}
