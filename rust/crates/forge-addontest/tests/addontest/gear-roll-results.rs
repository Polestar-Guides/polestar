//! What the others chose on a loot roll and who won it (addon/Polestar/UI/LootResults.lua, #7345), from the game's
//! loot history, with nobody else on Polestar and without ForeverLevelingBiS.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SETUP: &str = r#"
local PL, LR = Polestar.UI.PartyLoot, Polestar.UI.LootResults
local CAPE = "|cff0070dd|Hitem:5193::::::::|h[Cape]|h|r"
local SWORD = "|cff1eff00|Hitem:5191::::::::|h[Sword]|h|r"
local NEED_, GREED_, NONE, PASS_ = 0, 3, 4, 5
local link = {}
function GetLootRollItemLink(id) return link[id] end
local function roll(id, l) link[id] = l; stub.fire("START_LOOT_ROLL", id, 60000) end
local function bare(t) return (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
-- The client measures text as drawn, without its colour codes.
local text = Polestar.Widgets.Text
function Polestar.Widgets.Text(...)
	local fs = text(...)
	local whole = fs.GetUnboundedStringWidth
	function fs:GetUnboundedStringWidth() return whole({ font = self.font, text = bare(self.text or "") }) end
	return fs
end
-- One player's roll as the client gives it.
local function by(name, state, n, class) return { playerName = name, playerGUID = name, playerClass = class or "MAGE", isSelf = name == "Jar", state = state, isWinner = false, roll = n } end
local info = {}
C_LootHistory = {
	GetLootHistoryTime = function() return NOW end,
	GetSortedInfoForDrop = function(e, d) return info[e .. ":" .. d] end,
}
local function drop(key, l, rolls, winner, more)
	local i = { lootListKey = key, itemHyperlink = l, rollInfos = rolls, winner = winner, allPassed = false, startTime = START, duration = 60 }
	for k, v in pairs(more or {}) do i[k] = v end
	info["1:" .. key] = i
	stub.fire("LOOT_HISTORY_UPDATE_DROP", 1, key)
end
-- The cards as drawn: the chip, the item, the words, the line under them.
local function cards()
	local out, F = {}, PL.Frame()
	for _, c in ipairs(F and F:IsShown() and F.cards or {}) do
		if c:IsShown() then
			local p = { c.Chip:IsShown() and c.Chip.Text:GetText() or "-", c.Name:GetText() }
			if c.Why:IsShown() then p[#p + 1] = bare(c.Why:GetText() .. (c.Gain:IsShown() and "  " .. c.Gain:GetText() or "")) end
			for _, l in ipairs(c.Lines) do if l:IsShown() then p[#p + 1] = bare(l:GetText()) end end
			out[#out + 1] = table.concat(p, " | ")
		end
	end
	return out
end
"#;

fn run(script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: "w = stub.world; g = stub.gear; NOW, START, C_LootHistory = 1000, 990, {}
w.class, w.className, w.classID, w.level = \"WARRIOR\", \"Warrior\", 1, 30
NEED, GREED, PASS = \"Need\", \"Greed\", \"Pass\""
			.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "Maps/Maps.lua", "UI/UI.xml", "Quests/Party.lua"])],
		login: true,
		script: [SETUP, script].concat(),
		..Default::default()
	})
}

#[test]
fn the_others_choices_stand_on_the_roll_and_the_result_follows_for_a_few_seconds() {
	let out = run(r#"
roll(1, CAPE)
emit(cards())
drop(1, CAPE, { by("Ana", NEED_), by("Ben-OtherRealm", PASS_), by("Cy", NONE), by("Jar", NONE) })
emit(cards())
stub.fire("CANCEL_LOOT_ROLL", 1) -- you pressed: the roll window closes
emit(cards())
local ana = by("Ana", NEED_, 87)
drop(1, CAPE, { ana, by("Jar", NEED_, 45), by("Ben-OtherRealm", PASS_) }, ana)
emit(cards())
drop(1, CAPE, { ana, by("Jar", NEED_, 45) }, ana) -- the client tells it again
stub.advance(5)
emit(#cards())
stub.advance(2)
emit({ #cards(), PL.Frame():IsShown() })
drop(1, CAPE, { ana }, ana)
emit(#cards())"#);
	assert_eq!(out[0], json!({}), "no advice, nobody chose: nothing");
	assert_eq!(out[1], json!(["- | Cape | Ana: Need  \u{b7}  Ben: Pass"]), "you and who has not chosen are left out");
	assert_eq!(out[2], json!({}));
	assert_eq!(out[3], json!(["- | Cape | Ana won  Need 87 | You: Need 45"]));
	assert_eq!(out[4], 1);
	assert_eq!(out[5], json!([0, false]));
	assert_eq!(out[6], 0, "once each");
}

#[test]
fn you_win_all_pass_and_you_passed_read_plainly() {
	let out = run(r#"
local me, ana = by("Jar", GREED_, 91), by("Ana", GREED_, 12)
drop(1, CAPE, { me, ana }, me)
drop(2, SWORD, { by("Jar", PASS_), by("Ana", PASS_) }, nil, { allPassed = true })
drop(3, SWORD, { ana, by("Jar", PASS_) }, ana)
drop(4, CAPE, { ana, by("Jar", NONE) }, ana)
emit(cards())"#);
	assert_eq!(out[0], json!(["- | Cape | You won  Greed 91", "- | Sword | Everyone passed", "- | Sword | Ana won  Greed 12 | You: Pass", "- | Cape | Ana won  Greed 12"]));
}

#[test]
fn a_hover_names_every_roll_and_keeps_the_card() {
	let out = run(r#"
local ana = by("Ana", NEED_, 87)
drop(1, CAPE, { ana, by("Jar", NEED_, 45), by("Ben", PASS_) }, ana)
local c = PL.Frame().cards[1]
c.IsMouseOver = function() return true end
c:GetScript("OnEnter")(c)
local tip = {}
for i, l in ipairs(GameTooltip.lines or {}) do tip[i] = bare(type(l) == "table" and (l.left or l[1] or "") .. " " .. (l.right or l[2] or "") or tostring(l)) end
emit(tip)
stub.advance(20)
emit(#cards())
c.IsMouseOver = function() return false end
stub.advance(7)
emit(#cards())
roll(1, CAPE); drop(2, CAPE, { by("Ana", PASS_) })
emit({ c:IsMouseEnabled() })"#);
	let tip = out[0].to_string();
	for want in ["Cape", "Ana", "Need 87", "You", "Need 45", "Ben", "Pass"] {
		assert!(tip.contains(want), "{want} in {tip}");
	}
	assert_eq!(out[1], 1, "read: it stays");
	assert_eq!(out[2], 0);
	assert_eq!(out[3], json!([false]), "a roll's card lets clicks through");
}

#[test]
fn old_history_two_of_the_same_and_secret_values_say_nothing() {
	let out = run(r#"
local ana = by("Ana", NEED_, 87)
drop(1, CAPE, { ana }, ana, { startTime = 100 }) -- told again after a reload
emit(#cards())
roll(1, CAPE); roll(2, CAPE)
drop(2, CAPE, { by("Ana", NEED_) }); drop(3, CAPE, { by("Ana", PASS_) })
emit(#cards())
stub.fire("CANCEL_LOOT_ROLL", 1); stub.fire("CANCEL_LOOT_ROLL", 2)
g.secret[SWORD] = true
drop(4, SWORD, { ana }, ana)
g.secret.Ana = true
drop(5, CAPE, { ana, by("Jar", PASS_) }, ana)
emit(#cards())
for k = 10, 17 do local me = by("Jar", NEED_, k); drop(k, CAPE, { me }, me) end
emit(cards())
stub.fire("LOOT_HISTORY_CLEAR_HISTORY")
emit(#cards())"#);
	assert_eq!(out[0], 0);
	assert_eq!(out[1], 0, "whose choice is for which cannot be told");
	assert_eq!(out[2], 0);
	assert_eq!(
		out[3],
		json!(["- | Cape | You won  Need 13", "- | Cape | You won  Need 14", "- | Cape | You won  Need 15", "- | Cape | You won  Need 16", "- | Cape | You won  Need 17"]),
		"the newest five"
	);
	assert_eq!(out[4], 0);
}

#[test]
fn the_setting_lite_mode_and_a_client_without_the_history() {
	let out = run(r#"
local me = by("Jar", NEED_, 50)
Polestar.Set("party.rollResults", false)
drop(1, CAPE, { me }, me)
emit(#cards())
Polestar.Set("party.rollResults", true)
drop(2, CAPE, { me }, me)
emit(#cards())
Polestar.Set("ui.mode", "lite")
emit(#cards())
Polestar.Set("ui.mode", "full")
C_LootHistory = nil
Polestar.Set("party.rollResults", false); Polestar.Set("party.rollResults", true)
stub.fire("LOOT_HISTORY_UPDATE_DROP", 1, 3)
emit(#cards())"#);
	assert_eq!(out, vec![json!(0), json!(1), json!(0), json!(0)]);
}

#[test]
fn a_full_group_fits_and_the_stack_stays_short() {
	let out = run(r#"
roll(1, CAPE)
drop(1, CAPE, { by("Ana", NEED_), by("Ben", PASS_), by("Cy", GREED_), by("Dee", NEED_) })
emit(cards())
drop(1, CAPE, { by("Ana", NEED_), by("Ben", PASS_), by("Cy", GREED_), by("Dee", NEED_), by("Eve", NEED_), by("Fay", PASS_) })
emit(cards())
local me = by("Jar", NEED_, 50)
for k = 2, 6 do drop(k, SWORD, { me }, me) end
emit(#cards())
drop(1, CAPE, { by(("W"):rep(12), NEED_), by(("M"):rep(12), PASS_) })
emit(cards()[1])
for k = 2, 6 do roll(k, "|cff1eff00|Hitem:" .. 5200 + k .. "::::::::|h[Item]|h|r"); drop(20 + k, link[k], { by("Ana", NEED_) }) end
emit(#cards())"#);
	assert_eq!(out[0], json!(["- | Cape | Ana: Need  \u{b7}  Ben: Pass  \u{b7}  Cy: Greed | Dee: Need"]));
	assert_eq!(out[1], json!(["- | Cape | Ana: Need  \u{b7}  Ben: Pass  \u{b7}  Cy: Greed | Dee: Need  \u{b7}  +2"]));
	assert_eq!(out[2], 6);
	assert_eq!(out[3], "- | Cape | WWWWWWWWWWWW: Need | MMMMMMMMMMMM: Pass", "the longest names take a line each");
	assert_eq!(out[4], 6, "four rolls and the two newest results");
}

#[test]
fn names_read_on_a_light_look_and_on_the_dark_tooltip() {
	let out = run(r#"
Polestar.Set("ui.skin", "vellum")
local T, p = Polestar.Theme, { name = "Ana", class = "PRIEST", pick = "need", roll = 87 }
local function on(text, ground)
	local r, g, b = text:match("|cff(%x%x)(%x%x)(%x%x)")
	return T.Contrast({ tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255 }, ground) >= 4.4
end
emit({ on(LR.Name(p), T.Palette().panel), on(LR.Choice(p), T.Palette().panel), on(LR.Name(p, true), T.TIP_GROUND), on(LR.Choice(p, true), T.TIP_GROUND) })"#);
	assert_eq!(out[0], json!([true, true, true, true]));
}
