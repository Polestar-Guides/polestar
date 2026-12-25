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
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: format!(
			"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = \"WARRIOR\", \"Warrior\", 1, 30
HEADSLOT, BACKSLOT, NEED, GREED = \"Head\", \"Back\", \"Need\", \"Greed\"
{}",
			if flb { FLB } else { "" }
		),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "Maps/Maps.lua", "UI/UI.xml"])],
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
