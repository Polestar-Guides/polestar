//! Need or Greed on a loot roll, and why (addon/Polestar/Gear/Roll.lua, shown by UI/PartyLoot.lua, #7345), with and
//! without ForeverLevelingBiS and with nobody else in the party running Polestar.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const DOT: &str = "  \u{b7}  ";

const SETUP: &str = r#"
local G, PL = Polestar.Gear, Polestar.UI.PartyLoot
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
local function plain() local out = {}; for i, l in ipairs(PL.Lines()) do out[i] = (l:gsub("|cff%x%x%x%x%x%x", ""):gsub("|r", "")) end return out end
local function say(item) roll(1, item); local out = plain()[1] or false; stub.fire("CANCEL_LOOT_ROLL", 1); return out end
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
fn a_roll_says_need_on_an_upgrade_and_greed_on_the_rest_with_why() {
	let out = run(
		true,
		"emit({ say(9002), say(9040), say(9004), say(9006), say(9005), say(9003), say(9001) })
canNeed = false
emit(say(9002))
-- The same helm with another random suffix is another item.
local plainLink = GetLootRollItemLink
function GetLootRollItemLink(id) return (plainLink(id):gsub(\"::::::::\", \"::::::1180::\")) end
emit(say(9001))
g.equip(11, \"item:9050\")
GetLootRollItemLink = plainLink
emit(say(9050))",
	);
	assert_eq!(
		out[0],
		json!([
			format!("Better Helm{DOT}Need{DOT}+20.0 (+25%) upgrade{DOT}Head"),
			format!("Cloak{DOT}Need{DOT}upgrade (empty slot){DOT}Back"),
			format!("Cloth Cap{DOT}Greed{DOT}not an upgrade{DOT}sells for 12s"),
			format!("Plate Helm{DOT}you can wear it at level 40{DOT}sells for 12s"),
			format!("Later Helm{DOT}+50.0 (+63%) upgrade at level 40{DOT}Head"),
			format!("Unscored Helm{DOT}sells for 12s"),
			format!("Worn Helm{DOT}Greed{DOT}you wear one already{DOT}sells for 12s"),
		])
	);
	assert_eq!(out[1], format!("Better Helm{DOT}+20.0 (+25%) upgrade{DOT}Head").as_str(), "the game offers no Need: none advised");
	assert_eq!(out[2], format!("Worn Helm{DOT}Greed{DOT}not an upgrade{DOT}sells for 12s").as_str());
	assert_eq!(out[3], format!("Ring{DOT}you wear one already{DOT}sells for 12s").as_str(), "a second ring still fits: no pick");
}

#[test]
fn without_flb_nothing_is_called_an_upgrade_or_not_one() {
	let out = run(
		false,
		"emit({ say(9002), say(9005) })
w.class, w.className, w.classID = \"MAGE\", \"Mage\", 8
G.RefreshPlayer()
emit({ say(9002), say(9004) })",
	);
	assert_eq!(out[0], json!([format!("Better Helm{DOT}sells for 12s"), format!("Later Helm{DOT}you can wear it at level 40{DOT}sells for 12s")]));
	assert_eq!(
		out[1],
		json!([format!("Better Helm{DOT}Greed{DOT}armor you cannot wear{DOT}sells for 12s"), format!("Cloth Cap{DOT}sells for 12s")])
	);
}

#[test]
fn cloth_tools_and_fishing_poles_say_nothing() {
	let out = run(true, "emit({ say(2589), say(6256), say(2901), shown() })");
	assert_eq!(out[0], json!([false, false, false, false]));
}

#[test]
fn rolls_stand_together_each_goes_with_its_own_and_a_score_on_its_way_is_said_once_there() {
	let out = run(
		true,
		"PENDING = true
G.Invalidate(\"items\")
roll(1, 9002); roll(2, 9004)
emit(plain())
PENDING = false
G.Invalidate(\"items\")
emit(plain())
stub.fire(\"CANCEL_LOOT_ROLL\", 1)
emit(plain())
roll(3, 9040, 5000)
stub.advance(6.5)
emit(plain())
stub.advance(60)
emit({ #plain(), shown() })",
	);
	let cap = format!("Cloth Cap{DOT}Greed{DOT}not an upgrade{DOT}sells for 12s");
	assert_eq!(out[0], json!([cap]));
	assert_eq!(out[1], json!([format!("Better Helm{DOT}Need{DOT}+20.0 (+25%) upgrade{DOT}Head"), cap]));
	assert_eq!(out[2], json!([cap]));
	assert_eq!(out[3], json!([cap]), "the cloak's time ran out");
	assert_eq!(out[4], json!([0, false]));
}

#[test]
fn the_setting_and_gear_advice_turn_it_off_and_on_even_mid_roll() {
	let out = run(
		true,
		"roll(1, 9002)
emit({ #plain(), shown() })
Polestar.Set(\"gear.rollAdvice\", false)
emit({ #plain(), shown(), say(9004) })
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
