'use strict';
// The WoW Forever look (Theme/Looks/GameSkins.lua, Theme/Theme.lua,
// Theme/Looks/Parts.lua), as 0.4.4 drew it and players asked to have back:
// - the guide window: the Settings panel's black ground inside the micro
//   menu box's bronze line, the Settings tabs' outlines on the strip, the
//   square plates under the header's icons, the quest tracker's header
//   behind the focus and the current goal lit on its gold card; in the
//   Transparent style no ground and no line, its text outlined
// - the toasts: the same black ground and bronze line
// - the big windows: the bronze metal frame round the flat black ground, the
//   game's red panel buttons (UI-Panel-Button), the cards on the dropdown's
//   box
// - the menus: the dropdown's box over the menu ground, Polestar's own rows,
//   headings, check and separators

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SETUP = `
C_Texture = C_Texture or {}
C_Texture.GetAtlasInfo = function(name)
	return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 32, height = 32 }
end
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/forever", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "forever")
stub.advance(0.5)
`;

const near = (a, b) => Math.abs(a - b) < 0.01;

test('Forever guide window: black ground in the bronze line, outlined tabs, plates and the lit goal; none of it with Transparent on', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local Theme, GF = Polestar.Theme, Polestar.UI.GuideFrame
local F = _G.PolestarGuideFrame
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(0.5)
local p = Theme.GuideParts()
local fKit = F.psSkin and F.psSkin.kit or {}
local perKit = p.person.psSkin and p.person.psSkin.kit or {}
local prevKit = p.nav.Prev.psSkin and p.nav.Prev.psSkin.kit or {}
local tabKit = GF.tabs[1] and GF.tabs[1].psSkin and GF.tabs[1].psSkin.kit or {}
local r = GF.rows[1]
assert(r, "expected an active goal row")

local toast = Polestar.Nav.alerts.NewBanner(UIParent)
assert(toast, "expected alert banner")
local tKit = toast.psSkin and toast.psSkin.kit or {}

local function ground()
	local cr, cg, cb, a = F.psSkin.bg:GetVertexColor()
	local _, _, rowFlags = r.Text:GetFont()
	local tKit = GF.tabs[1] and GF.tabs[1].psSkin and GF.tabs[1].psSkin.kit or {}
	return {
		fill = F.psSkin.bg:IsShown(),
		rgb = { cr, cg, cb },
		alpha = a,
		inset = F.psSkin.kitInset or 0,
		edge = fKit.edge and fKit.edge:IsShown() and fKit.slim[1]:IsShown() or false,
		edgeTex = fKit.slim and fKit.slim[1]:GetTexture() or "",
		tabFill = tKit.tabFill and tKit.tabFill:IsShown() or false,
		tabArt = tKit.tabArt and tKit.tabArt[1] and tKit.tabArt[1]:IsShown() and tKit.tabArt[1]:GetTexture() or "",
		outlined = rowFlags and rowFlags:find("OUTLINE") ~= nil or false,
	}
end

local out = {
	opaque = ground(),
	strip = Theme.Metric("guideTabs", 28),
	pad = { Theme.Metric("guidePad", 12), Theme.Metric("guideLitInset", 4) },
	headerTex = perKit.header and perKit.header[1] and perKit.header[1]:IsShown() and perKit.header[1]:GetTexture() or "",
	rowLit = rawget(r, "psKitLit") and true or false,
	plate = prevKit.plate and prevKit.plate:IsShown() or false,
	tabArt = tabKit.tabArt and tabKit.tabArt[1] and tabKit.tabArt[1]:IsShown() and tabKit.tabArt[1]:GetTexture() or "",
	toastFill = toast.psSkin and toast.psSkin.bg and toast.psSkin.bg:IsShown() or false,
	toastEdgeTex = tKit.slim and tKit.slim[1] and tKit.slim[1]:IsShown() and tKit.slim[1]:GetTexture() or "",
}
Polestar.Set("guideWindow.bgOpacity", 0.47); stub.advance(0.5)
out.thinned = ground()
Polestar.Set("guideWindow.bgOpacity", nil)
Polestar.Set("ui.style", "transparent"); stub.advance(0.5)
out.transparent = ground()
Polestar.Set("ui.style", "standard"); stub.advance(0.5)
out.back = ground()
emit(out)`,
	}).emitted;
	assert.equal(out.opaque.fill, true, 'Transparent off: the guide window draws its ground');
	assert.deepEqual(out.opaque.rgb, [0, 0, 0], "the Settings panel's black");
	assert.ok(near(out.opaque.alpha, 0.96), `the ground at 0.96 (got ${out.opaque.alpha})`);
	assert.equal(out.opaque.edge, true, 'Transparent off: the bronze line round the window');
	assert.equal(out.opaque.inset, 3, 'Transparent off: black ground inset 3 inside the bronze frame (#6728)');
	assert.match(out.opaque.edgeTex, /UI-HUD-ActionBar-Frame/, "the line is the micro menu box's");
	assert.equal(out.opaque.outlined, false, 'Transparent off: no outline on the text');
	assert.equal(out.strip, 30, 'the tab strip 30 high, the tab outlines clear of the edge');
	assert.deepEqual(out.pad, [18, 10], 'the rows and the lit goal clear of the bronze line');
	assert.match(out.headerTex, /UI-QuestTracker-Primary-Objective-Header/, "the quest tracker's header behind the focus");
	assert.equal(out.rowLit, true, 'the current goal lit on its card');
	assert.equal(out.plate, true, "the header's icons on their square plates");
	assert.match(out.tabArt, /Options_Tab/, "the guide tabs in the Settings tabs' outlines");
	assert.equal(out.toastFill, true, 'a toast keeps its ground');
	assert.match(out.toastEdgeTex, /UI-HUD-ActionBar-Frame/, "a toast keeps the bronze line");
	assert.ok(near(out.thinned.alpha, 0.96 * 0.47 / 0.94), `the window's opacity thins the ground (got ${out.thinned.alpha})`);
	assert.equal(out.transparent.fill, false, 'Transparent on: no ground');
	assert.equal(out.transparent.edge, false, 'Transparent on: no bronze line');
	assert.equal(out.transparent.tabFill, false, 'Transparent on: no black tab fill (#6728)');
	assert.equal(out.transparent.tabArt, '', 'Transparent on: no tab outline border (#6728)');
	assert.equal(out.transparent.outlined, true, 'Transparent on: the text outlined');
	assert.deepEqual(out.back, out.opaque, 'Transparent off again: as before');
});

test('Forever big windows: the flat black ground in the metal frame, the red panel buttons, cards on the dropdown box', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Options'],
		script: `${SETUP}
local Theme, W = Polestar.Theme, Polestar.Widgets
Polestar.UI.ShowOptions()
local win = Polestar.UI.Options.frame
assert(win, "expected Options shell window")
local wKit = win.psSkin and win.psSkin.kit or {}
local wr, wg, wb, wa = win.psSkin.bg:GetVertexColor()
local btn = W.Button(win, "Apply", function() end)
btn:SetSize(120, 22)
Theme.Repaint(btn)
local red = btn.psSkin and btn.psSkin.red
local grp = W.RowPanel(win)
local gKit = grp.psSkin and grp.psSkin.kit or {}
emit({
	ground = { wr, wg, wb, wa },
	metal = wKit.metal and wKit.metal:IsShown() or false,
	button = red and red[1]:IsShown() and red[1]:GetTexture() or "",
	kitButton = (btn.psSkin.kit and btn.psSkin.kit.red) and true or false,
	group = gKit.menuBg and gKit.menuBg[1] and gKit.menuBg[1]:IsShown() and gKit.menuBg[1]:GetTexture() or "",
	groupFill = grp.psSkin.bg and grp.psSkin.bg:IsShown() or false,
	groupEdge = gKit.slim and gKit.slim[1] and gKit.slim[1]:IsShown() or false,
	legibility = Theme.Legibility(Theme.Palette()),
})`,
	}).emitted;
	assert.deepEqual(out.ground.slice(0, 3), [0, 0, 0], "the Settings panel's black");
	assert.equal(out.ground[3], 1, `the ground at the window's opacity, whole by default (got ${out.ground[3]})`);
	assert.equal(out.metal, true, "the window in Forever's bronze metal");
	assert.match(out.button, /UI-Panel-Button-Up/, 'text buttons are the red panel button');
	assert.equal(out.kitButton, false, 'no 128-RedButton on Forever');
	assert.match(out.group, /common-dropdown-bg/, "a settings group on the dropdown's box");
	assert.equal(out.groupFill, false, 'no ground of its own under the box');
	assert.equal(out.groupEdge, false, 'no bronze line round a group');
	assert.ok(out.legibility >= 1, `Forever palette meets legibility floor (got ${out.legibility})`);
});

test("Forever dropdown menus: the dropdown's box over the menu ground, Polestar's own rows", () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local Theme, W = Polestar.Theme, Polestar.Widgets
W.ShowMenu(PolestarGuideFrame, {
	{ bar = { { text = "Lock", icon = "lock", checked = true }, { text = "Pause", icon = "pause", checked = false } } },
	{ separator = true },
	{ text = "Show:", heading = true },
	{ text = "Choose guide", icon = "search" },
	{ text = "Compact mode", checked = true },
}, { short = true })
local m = _G.PolestarMenu
local mKit = m.psSkin and m.psSkin.kit or {}
local rHead, rAction, rCheck = m.rows[1], m.rows[2], m.rows[3]
local function is(fs, token)
	local r, g, b = fs:GetTextColor()
	local tr, tg, tb = Theme.Color(token)
	return math.abs(r - tr) < 0.01 and math.abs(g - tg) < 0.01 and math.abs(b - tb) < 0.01
end
local _, artSub = mKit.menuBg[1]:GetDrawLayer()
local out = {
	art = mKit.menuBg[1]:GetTexture() or "",
	artSub = artSub,
	artAlpha = mKit.menuBg[1]:GetAlpha(),
	headingMuted = is(rHead.Text, "textMuted"),
	restDim = is(rAction.Text, "textDim"),
	check = rCheck.Check:GetTexture() == Theme.Media("check"),
	sep = m.seps[1]:GetTexture() or "",
	barLit = m.Bar.buttons[1].Lit:GetTexture() or "",
}
W.HideMenu()
emit(out)`,
	}).emitted;
	assert.match(out.art, /common-dropdown-bg/, "the dropdown's box");
	assert.equal(out.artSub, -7, 'the box under the rows');
	assert.ok(near(out.artAlpha, 0.925), `the box at 0.925 (got ${out.artAlpha})`);
	assert.equal(out.headingMuted, true, 'headings in textMuted');
	assert.equal(out.restDim, true, 'a resting row in textDim');
	assert.equal(out.check, true, "Polestar's own check");
	assert.doesNotMatch(out.sep, /Options_HorizontalDivider/, 'separators are plain lines');
	assert.doesNotMatch(out.barLit, /Options_List_Active/, "the bar's checked toggles lit in the accent");
});

test('Forever flight timer: progress bar sits inside the chamfered corners with 45-degree beveled ends', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local M = Polestar.Maps
local f = _G.PolestarFlightTimer
assert(f and f.Progress, "expected flight timer with progress bar")

local function snap(bar)
	local p1 = bar:GetPoint(1)
	local _, _, _, x1, y1 = bar:GetPoint(1)
	local _, _, _, x2, y2 = bar:GetPoint(2)
	local tv = bar.Track.vertexOffset or {}
	local fv = bar.Fill.vertexOffset or {}
	return {
		inset = bar.psInset,
		bevel = bar.psBevel,
		p1 = p1, x1 = x1, y1 = y1, x2 = x2, y2 = y2,
		t2 = tv[3] and { tv[3], tv[4] } or nil,
		t4 = tv[7] and { tv[7], tv[8] } or nil,
		f2 = fv[3] and { fv[3], fv[4] } or nil,
		f4 = fv[7] and { fv[7], fv[8] } or nil,
	}
end

M.FillFlightTimer(f, "Brackenwall Village", 82, 0.62)
local mid = snap(f.Progress)

M.FillFlightTimer(f, "Brackenwall Village", 0, 1.0)
local full = snap(f.Progress)

Polestar.Set("trackers.flight.barHeight", 4)
stub.advance(0.1)
local tall = snap(f.Progress)

Polestar.Set("ui.skin", "classic")
stub.advance(0.5)
local classic = snap(f.Progress)

emit({ mid = mid, full = full, tall = tall, classic = classic })`,
	}).emitted;

	assert.equal(out.mid.inset, 5, 'default 2px bar has topInset 5 (bottom sits 7px in at the chamfer)');
	assert.equal(out.mid.bevel, 2, 'default 2px bar has 2px 45-degree bevel');
	assert.equal(out.mid.x1, 5);
	assert.equal(out.mid.y1, 2);
	assert.equal(out.mid.x2, -5);
	assert.equal(out.mid.y2, 2);
	assert.deepEqual(out.mid.t2, [2, 0], 'track lower-left beveled inward');
	assert.deepEqual(out.mid.t4, [-2, 0], 'track lower-right beveled inward');
	assert.deepEqual(out.mid.f2, [2, 0], 'fill lower-left beveled inward at 62%');
	assert.deepEqual(out.mid.f4, [0, 0], 'fill lower-right stays vertical at 62%');

	assert.deepEqual(out.full.f2, [2, 0], 'fill lower-left beveled at 100%');
	assert.deepEqual(out.full.f4, [-2, 0], 'fill lower-right beveled to match corner at 100%');

	assert.equal(out.tall.inset, 3, '4px bar top reaches the 3px inner vertical border');
	assert.equal(out.tall.bevel, 4, '4px bar has 4px bevel');
	assert.deepEqual(out.tall.t2, [4, 0]);
	assert.deepEqual(out.tall.t4, [-4, 0]);

	assert.equal(out.classic.inset, 1, 'non-Forever skin restores 1px inset');
	assert.equal(out.classic.bevel, 0, 'non-Forever skin clears bevel');
	assert.equal(out.classic.x1, 1);
	assert.equal(out.classic.y1, 1);
	assert.equal(out.classic.x2, -1);
	assert.deepEqual(out.classic.t2, [0, 0], 'non-Forever skin resets track vertices');
	assert.deepEqual(out.classic.f2, [0, 0], 'non-Forever skin resets fill vertices');
});

test('Forever alert toasts: transport arrival and rare alert progress bars sit inside chamfered corners with beveled ends', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local function snap(bar)
	local _, _, _, x1, y1 = bar:GetPoint(1)
	local _, _, _, x2, y2 = bar:GetPoint(2)
	local tv = bar.Track.vertexOffset or {}
	local fv = bar.Fill.vertexOffset or {}
	return {
		inset = bar.psInset,
		bevel = bar.psBevel,
		x1 = x1, y1 = y1, x2 = x2, y2 = y2,
		t2 = tv[3] and { tv[3], tv[4] } or nil,
		t4 = tv[7] and { tv[7], tv[8] } or nil,
		f2 = fv[3] and { fv[3], fv[4] } or nil,
		f4 = fv[7] and { fv[7], fv[8] } or nil,
	}
end

local A = Polestar.Nav.alerts
local banner = A.NewBanner(UIParent)
A.FillBanner(banner, false, "Arriving at Undercity", "Docks in 0:15", 0.75, "zeppelin")
local arrivalMid = snap(banner.Timer)
A.FillBanner(banner, false, "Arriving at Undercity", "Docks in 0:20", 1.0, "zeppelin")
local arrivalFull = snap(banner.Timer)

local RT = Polestar.Rares and Polestar.Rares.Toast
local rare = RT.NewCard(UIParent)
rare.psTotal, rare.psLeft = 20, 12
RT.FillCard(rare, { kind = "rare", name = "Hogger", map = 1429, x = 25, y = 75 })
local rareMid = snap(rare.Timer)
rare.psTotal, rare.psLeft = 20, 20
RT.FillCard(rare, { kind = "rare", name = "Hogger", map = 1429, x = 25, y = 75 })
local rareFull = snap(rare.Timer)

Polestar.Set("ui.skin", "classic")
stub.advance(0.5)
local arrivalClassic = snap(banner.Timer)
local rareClassic = snap(rare.Timer)

emit({
	arrivalMid = arrivalMid,
	arrivalFull = arrivalFull,
	rareMid = rareMid,
	rareFull = rareFull,
	arrivalClassic = arrivalClassic,
	rareClassic = rareClassic,
})`,
	}).emitted;

	for (const [label, mid, full, classic] of [
		['transport arrival toast', out.arrivalMid, out.arrivalFull, out.arrivalClassic],
		['rare alert toast', out.rareMid, out.rareFull, out.rareClassic],
	]) {
		assert.equal(mid.inset, 5, `${label}: 2px bar has topInset 5`);
		assert.equal(mid.bevel, 2, `${label}: 2px bar has 2px 45-degree bevel`);
		assert.equal(mid.x1, 5, `${label}: left inset 5`);
		assert.equal(mid.y1, 2, `${label}: bottom inset 2`);
		assert.equal(mid.x2, -5, `${label}: right inset -5`);
		assert.equal(mid.y2, 2, `${label}: bottom-right inset 2`);
		assert.deepEqual(mid.t2, [2, 0], `${label}: track lower-left beveled`);
		assert.deepEqual(mid.t4, [-2, 0], `${label}: track lower-right beveled`);
		assert.deepEqual(mid.f2, [2, 0], `${label}: fill lower-left beveled mid-countdown`);
		assert.deepEqual(mid.f4, [0, 0], `${label}: fill lower-right vertical mid-countdown`);

		assert.deepEqual(full.f2, [2, 0], `${label}: fill lower-left beveled at 100%`);
		assert.deepEqual(full.f4, [-2, 0], `${label}: fill lower-right beveled at 100%`);

		assert.equal(classic.inset, 1, `${label}: Classic restores 1px inset`);
		assert.equal(classic.bevel, 0, `${label}: Classic clears bevel`);
		assert.equal(classic.x1, 1, `${label}: Classic left inset 1`);
		assert.equal(classic.y1, 1, `${label}: Classic bottom inset 1`);
		assert.equal(classic.x2, -1, `${label}: Classic right inset -1`);
		assert.deepEqual(classic.t2, [0, 0], `${label}: Classic resets track vertices`);
		assert.deepEqual(classic.f2, [0, 0], `${label}: Classic resets fill vertices`);
	}
});
