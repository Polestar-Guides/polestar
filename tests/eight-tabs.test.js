'use strict';
// Up to eight guides open in tabs (Engine.MAX_TABS; six before): the ninth is refused and says so, all eight come
// back after a reload, every tab style draws them inside a narrow window, and the last tab gets its turn while
// updates keep coming (Own.backgroundNext), so the other-tab card can name its step.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 80, 50)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
for i = 1, 9 do
	Polestar.RegisterGuide({ id = "test/g" .. i, pack = "test", title = "Guide number " .. i, minLevel = 1, maxLevel = 20,
		steps = { { goals = { { t = "goto", map = 1429, x = 10, y = 90, r = 5 } } } } })
end
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
E, GF = Polestar.Engine, Polestar.UI.GuideFrame
function ids()
	local out, list, active = {}, E.GetTabs()
	for i, t in ipairs(list) do out[i] = t.guideId end
	return { tabs = out, active = active }
end
function draw() GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1.1); GF.Layout() end
function openAll() for i = 1, 8 do E.OpenTab("test/g" .. i, false) end stub.advance(0.6) end
`;
const run = (script, { before = '', addons = ['Polestar', 'Polestar_Skins'] } = {}) =>
	runAddon({ stubs: ['stub_world.lua'], addons, before, script: `${SCRIPT}\n${script}` }).emitted[0];
const ALL = [1, 2, 3, 4, 5, 6, 7, 8].map((i) => `test/g${i}`);

test('eight tabs open, the ninth is refused with a message, and closing one makes room', () => {
	const out = run(`
openAll()
local r = { max = E.MAX_TABS, full = ids(), ninth = E.OpenTab("test/g9", true) or false }
E.CloseTab(8); stub.advance(0.6)
r.then9 = E.OpenTab("test/g9", true) or false
stub.messages = {}
SlashCmdList.POLESTAR("reopen")
r.said = table.concat(stub.messages, " ")
emit(r)`);
	assert.equal(out.max, 8);
	assert.deepEqual(out.full.tabs, ALL);
	assert.equal(out.ninth, false, 'no ninth tab');
	assert.equal(out.then9, 8, 'room again after a close');
	assert.match(out.said, /Eight tabs is the limit/);
});

test('all eight come back after a reload, in order, with the one in view', () => {
	const out = run('emit(ids())', {
		before: `PolestarCharDB = { tabs = { ${ALL.map((t) => `"${t}"`).join(', ')} }, activeTab = 7 }`,
	});
	assert.deepEqual(out, { tabs: ALL, active: 7 });
});

test('a save with six tabs from before opens as it was, with room for two more', () => {
	const out = run('local was = ids() local seven = E.OpenTab("test/g7", false) emit({ was = was, seven = seven or false })', {
		before: `PolestarCharDB = { tabs = { ${ALL.slice(0, 6).map((t) => `"${t}"`).join(', ')} }, activeTab = 2 }`,
	});
	assert.deepEqual(out.was, { tabs: ALL.slice(0, 6), active: 2 });
	assert.equal(out.seven, 7);
});

// Every width the setting allows (260 to 560), the default 340 among them, and compact mode's slim strip.
for (const compact of [false, true]) {
	test(`every tab style draws eight tabs and the + inside the window${compact ? ' (compact)' : ''}`, () => {
		const out = run(`
openAll()
Polestar.Set("ui.compact", ${compact})
local r = {}
for _, width in ipairs({ 260, 340, 430, 560 }) do
	Polestar.Set("ui.width", width)
	for _, style in ipairs({ "underline", "edge", "strip", "stripRight", "switcher" }) do
		Polestar.Set("guideWindow.tabStyle", style); draw(); draw()
		-- Compact mode stands a side strip's tabs on the top edge (GF.TabStyle).
		if style ~= "underline" then style = GF.TabStyle() end
		local fr = GF.TabStyleFrames()
		local list, add
		if style == "underline" then
			list, add = {}, GF.parts.strip.Add
			for _, b in ipairs(GF.tabs) do if b:IsShown() then list[#list + 1] = b end end
		elseif style == "edge" then list, add = fr.edge.tabs, fr.edge.Add
		elseif style ~= "switcher" then list, add = fr.side.tabs, fr.side.Add end
		local e = { at = width .. " " .. style, n = 8 }
		if list then
			local side = style == "strip" or style == "stripRight"
			e.n, e.off, e.tip, e.bad = 0, not add:IsEnabled(), add.psTip, {}
			-- The stub gives sizes and anchors, no screen places: each tab's offset from the holder's own edge.
			local function at(b) local _, _, _, x, y = b:GetPoint(1) return side and -(y or 0) or x or 0 end
			local last, inset = 0, style == "edge" and 8 or 0
			for i, b in ipairs(list) do
				if b:IsShown() then
					e.n = e.n + 1
					if at(b) < last then e.bad[#e.bad + 1] = "over " .. i end
					last = at(b) + (side and b:GetHeight() or b:GetWidth())
					if not side then
						local _, to, _, x = b.Icon:GetPoint(1)
						local w = b.Icon:GetWidth()
						local left = b.Icon:GetPoint(1) == "CENTER" and (b:GetWidth() - w) / 2 or x
						if left < 0 or left + w > b:GetWidth() then e.bad[#e.bad + 1] = "glyph " .. i end
						local close = rawget(b, "Close")
						if close and close:IsShown() and left + w > b:GetWidth() - 3 - close:GetWidth() + 6 then e.bad[#e.bad + 1] = "close " .. i end
					end
				end
			end
			local point = add:GetPoint(1)
			if point == "RIGHT" then -- the slim strip's right end
				if last > width - 3 - add:GetWidth() then e.bad[#e.bad + 1] = "under +" end
			elseif at(add) < last or at(add) + (side and add:GetHeight() or add:GetWidth()) > (side and fr.side:GetHeight() or width - 2 * inset) then e.bad[#e.bad + 1] = "+ out" end
			e.bad = table.concat(e.bad, ", ")
		end
		r[#r + 1] = e
	end
end
emit(r)`);
		assert.equal(out.length, 20);
		for (const e of out) {
			assert.equal(e.n, 8, `${e.at}: all eight drawn`);
			if (e.at.endsWith('switcher')) continue;
			assert.equal(e.bad, '', `${e.at}: ${e.bad}`);
			assert.equal(e.off, true, `${e.at}: + is off`);
			assert.equal(e.tip, 'Eight tabs is the limit', e.at);
		}
	});
}

test('a tab too narrow for its close gets it back once there is room', () => {
	const out = run(`
openAll()
Polestar.Set("ui.width", 260); Polestar.Set("guideWindow.tabStyle", "underline"); draw()
local b = GF.tabs[3]
local r = { narrow = b.Close:IsShown() and true or false }
for i = 8, 3, -1 do if i ~= 3 then E.CloseTab(i) end end
draw(); draw()
r.wide = b:IsShown() and b.Close:IsShown() and true or false
emit(r)`);
	assert.deepEqual(out, { narrow: false, wide: true });
});

test('the last tab is evaluated while updates keep coming, and the card names its step', () => {
	const out = run(`
for i = 1, 7 do E.OpenTab("test/g" .. i, false) end
Polestar.RegisterGuide({ id = "test/late", pack = "test", title = "Late guide", minLevel = 1, maxLevel = 20, steps = {
	{ goals = { { t = "kill", quest = 3002, oi = 1, target = "Wolf", map = 1429, x = 70, y = 50 } } },
	{ goals = { { t = "turnin", quest = 3002, title = "Wolf quest", npc = 502, map = 1429, x = 50, y = 50 } } },
} })
w.accept(3002, { { 1 } })
local index = E.OpenTab("test/late", false)
draw()
stub.inCombat = true; stub.fire("PLAYER_REGEN_DISABLED")
w.progress(3002, 1, 1); stub.advance(0.5)
stub.inCombat = false; stub.fire("PLAYER_REGEN_ENABLED")
w.moveTo(1429, 50.5, 50)
for _ = 1, 40 do E.RequestUpdate(); stub.advance(0.05) end
Polestar.UI.OtherTabCard.Check()
local shown = Polestar.UI.OtherTabCard.Shown()
local _, active = E.GetTabs()
emit({ index = index, live = E.TabLiveSteps()[index].live, card = shown and shown.index or false, active = active })`);
	assert.deepEqual(out, { index: 8, live: 2, card: 8, active: 1 });
});

test('the glyph stands on the middle of its tab\'s art in every game look, also centred in a tab too narrow for its close', () => {
	const out = run(`
for i = 1, 2 do E.OpenTab("test/g" .. i, false) end
Polestar.Set("guideWindow.tabStyle", "underline")
local r = {}
for _, look in ipairs({ "forever", "blizzard", "classic", "polestar" }) do
	Polestar.Set("ui.skin", look); draw()
	local function at(i) local p, _, _, _, y = GF.tabs[i].Icon:GetPoint(1) return { p, y, GF.tabs[i].Icon:GetNumPoints() } end
	local _, active = E.GetTabs()
	r[look] = { at(active), at(active == 1 and 2 or 1) }
end
openAll()
Polestar.Set("ui.width", 260); Polestar.Set("ui.skin", "forever"); draw()
local p, _, _, x, y = GF.tabs[3].Icon:GetPoint(1)
r.bare = { p, x, y, GF.tabs[3].Icon:GetNumPoints() }
emit(r)`, {
		before: `C_Texture = { GetAtlasInfo = function(name)
	return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 18, height = 19 }
end }`,
	});
	assert.deepEqual(out, {
		forever: [['LEFT', -2, 1], ['LEFT', -3.5, 1]],
		blizzard: [['LEFT', -1, 1], ['LEFT', -2.5, 1]],
		classic: [['LEFT', -2, 1], ['LEFT', -3.5, 1]],
		polestar: [['LEFT', 0, 1], ['LEFT', 0, 1]],
		bare: ['CENTER', 0, -3.5, 1],
	});
});
