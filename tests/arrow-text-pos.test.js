'use strict';
// Arrow text wrapping (distText respects nav.arrowLabelWidth for long
// non-numeric captions while keeping default travel distances unbounded) and
// side positions (nav.arrowTextPos "left" / "right" vertically centred beside
// the dial, with matching backing plate, travel prompt button, and preview).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('below/above keeps distText unbounded, while left/right wraps instructions up to 600 px', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N = stub.world, Polestar.Nav
local A = N.arrow
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
Polestar.Set("nav.navRouting", false)
N.SetTarget(1429, 60, 60, "Goldshire")
stub.advance(0.1)

local travelBelow = {
	mode = A.GetMode(),
	pos = A.TextPos(),
	distW = A.distText:GetWidth(),
	distJ = A.distText:GetJustifyH(),
	labelW = A.labelText:GetWidth(),
}

-- Switch to an instruction state (e.g., long Zeppelin / Hearth instruction)
local origSample = N.Sample
N.Sample = function() return "instruction" end
N.travel = N.travel or {}
N.travel.Active = function() return true end
N.travel.CurrentLeg = function() return { kind = "zeppelin", label = "Take the zeppelin to Undercity (North platform - Squibby Overspeck)" } end
N.travel.CurrentLabel = function() return "Take the zeppelin to Undercity (North platform - Squibby Overspeck)" end
N.travel.LegWait = function() return 0 end
N.travel.Remaining = function() return 222 end
A:Refresh(true)

local instBelow = {
	mode = A.GetMode(),
	distW = A.distText:GetWidth(),
	distJ = A.distText:GetJustifyH(),
	labelW = A.labelText:GetWidth(),
}

Polestar.Set("nav.arrowTextPos", "left")
local instLeftDefault = {
	distW = A.distText:GetWidth(),
	labelW = A.labelText:GetWidth(),
}

Polestar.Set("nav.arrowLabelWidth", 550)
local instLeftWide = {
	distW = A.distText:GetWidth(),
	labelW = A.labelText:GetWidth(),
}

Polestar.Set("nav.arrowLabelWidth", 700)
local instLeftClamped = {
	distW = A.distText:GetWidth(),
	labelW = A.labelText:GetWidth(),
}

N.Sample = origSample
emit({
	travelBelow = travelBelow,
	instBelow = instBelow,
	instLeftDefault = instLeftDefault,
	instLeftWide = instLeftWide,
	instLeftClamped = instLeftClamped,
})`,
	}).emitted;

	assert.equal(out.travelBelow.mode, 'travel');
	assert.equal(out.travelBelow.pos, 'below');
	assert.equal(out.travelBelow.distW, 0);
	assert.equal(out.travelBelow.distJ, 'CENTER');
	assert.equal(out.travelBelow.labelW, 300);

	// Default below keeps distText unbounded even in instruction mode
	assert.equal(out.instBelow.mode, 'instruction');
	assert.equal(out.instBelow.distW, 0);
	assert.equal(out.instBelow.distJ, 'CENTER');
	assert.equal(out.instBelow.labelW, 300);

	// Left/right wraps instruction captions at nav.arrowLabelWidth, up to 600 px
	assert.equal(out.instLeftDefault.distW, 300);
	assert.equal(out.instLeftDefault.labelW, 300);
	assert.equal(out.instLeftWide.distW, 550);
	assert.equal(out.instLeftWide.labelW, 550);
	assert.equal(out.instLeftClamped.distW, 600);
	assert.equal(out.instLeftClamped.labelW, 600);
});

test('nav.arrowTextPos left and right vertically centre text beside the dial and align the backing plate', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N = stub.world, Polestar.Nav
local A = N.arrow
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
A.distText.GetStringWidth = function() return 160 end
A.distText.GetStringHeight = function() return 20 end
A.labelText.GetStringWidth = function() return 100 end
A.labelText.GetStringHeight = function() return 14 end
A.etaText.GetStringWidth = function() return 60 end
A.etaText.GetStringHeight = function() return 12 end
Polestar.Set("nav.navRouting", false)
Polestar.Set("nav.arrowBacking", true)
N.SetTarget(1429, 60, 60, "Orgrimmar")
stub.advance(0.1)

local function snap()
	local dialPt = A.dial:GetPoint(1)
	local dp, drel, drelp, dx, dy = A.distText:GetPoint(1)
	local lp, lrel, lrelp = A.labelText:GetPoint(1)
	local bp, brel, brelp, bx, by = A.backing:GetPoint(1)
	return {
		pos = A.TextPos(),
		dialPt = dialPt,
		distJ = A.distText:GetJustifyH(),
		labelJ = A.labelText:GetJustifyH(),
		etaJ = A.etaText:GetJustifyH(),
		distPt = dp, distRelPt = drelp, distOnDial = drel == A.dial, distX = dx, distY = dy,
		labelPt = lp, labelRelPt = lrelp,
		stackH = A.TextStackHeight(),
		platePt = bp, plateRelPt = brelp, plateX = bx, plateY = by,
		plateW = A.backing:GetWidth(), plateH = A.backing:GetHeight(),
	}
end

Polestar.Set("nav.arrowTextPos", "left")
local left = snap()
Polestar.Set("nav.arrowTextPos", "right")
local right = snap()
Polestar.Set("nav.arrowTextPos", "below")
local below = snap()
Polestar.Set("nav.arrowTextPos", "bogus")
local fallback = snap()

emit({ left = left, right = right, below = below, fallback = fallback })`,
	}).emitted;

	// Left of arrow: dial centred, text right-justified to dial's LEFT edge, vertically centred (dy = stackH / 2)
	assert.equal(out.left.pos, 'left');
	assert.equal(out.left.dialPt, 'CENTER');
	assert.equal(out.left.distJ, 'RIGHT');
	assert.equal(out.left.labelJ, 'RIGHT');
	assert.equal(out.left.etaJ, 'RIGHT');
	assert.equal(out.left.distPt, 'TOPRIGHT');
	assert.equal(out.left.distRelPt, 'LEFT');
	assert.equal(out.left.distOnDial, true);
	assert.equal(out.left.distX, -10);
	assert.equal(out.left.distY, out.left.stackH / 2);
	assert.equal(out.left.labelPt, 'TOPRIGHT');
	assert.equal(out.left.labelRelPt, 'BOTTOMRIGHT');
	assert.equal(out.left.platePt, 'RIGHT');
	assert.equal(out.left.plateRelPt, 'LEFT');
	assert.equal(out.left.plateW, 172); // 160 + 2*6

	// Right of arrow: mirror
	assert.equal(out.right.pos, 'right');
	assert.equal(out.right.dialPt, 'CENTER');
	assert.equal(out.right.distJ, 'LEFT');
	assert.equal(out.right.labelJ, 'LEFT');
	assert.equal(out.right.etaJ, 'LEFT');
	assert.equal(out.right.distPt, 'TOPLEFT');
	assert.equal(out.right.distRelPt, 'RIGHT');
	assert.equal(out.right.distX, 10);
	assert.equal(out.right.distY, out.right.stackH / 2);
	assert.equal(out.right.labelPt, 'TOPLEFT');
	assert.equal(out.right.labelRelPt, 'BOTTOMLEFT');
	assert.equal(out.right.platePt, 'LEFT');
	assert.equal(out.right.plateRelPt, 'RIGHT');

	// Back to default below
	assert.equal(out.below.pos, 'below');
	assert.equal(out.below.dialPt, 'TOP');
	assert.equal(out.below.distJ, 'CENTER');
	assert.equal(out.below.distPt, 'TOP');
	assert.equal(out.below.distRelPt, 'BOTTOM');

	// Invalid value falls back to below
	assert.equal(out.fallback.pos, 'below');
	assert.equal(out.fallback.distJ, 'CENTER');
});

test('travel prompt button aligns under the side text stack in left and right positions', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N = stub.world, Polestar.Nav
local A, P = N.arrow, N.prompts
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
w.addItem(6948, 1)
local fakeLeg = { kind = "hearth", item = 6948, label = "Hearth to Orgrimmar" }
N.GetRoute = function() return { fakeLeg }, 1 end
Polestar.GuideWindowOn = function() return true end
N.SetTarget(1429, 60, 60, "Orgrimmar")
A.frame:ClearAllPoints()
A.frame:SetPoint("TOP", UIParent, "TOP", 0, -140)
P.Update()

local function snap()
	local pt, _, relPt, x, y = P.button:GetPoint(1)
	return { pt = pt, relPt = relPt, x = x, y = y }
end

local below = snap()
Polestar.Set("nav.arrowTextPos", "left")
local left1 = snap()
Polestar.Set("nav.arrowScale", 1.5)
local leftScaled = snap()
Polestar.Set("nav.arrowScale", 1)
Polestar.Set("nav.arrowTextPos", "right")
local right1 = snap()

emit({ below = below, left1 = left1, leftScaled = leftScaled, right1 = right1 })`,
	}).emitted;

	assert.equal(out.below.pt, 'TOP');
	assert.equal(out.below.x, 0);

	// Left of arrow: TOPRIGHT at -(DIAL/2 + SIDE_GAP) = -(32 + 10) = -42
	assert.equal(out.left1.pt, 'TOPRIGHT');
	assert.equal(out.left1.x, -42);

	// Scaled 1.5x: -42 * 1.5 = -63
	assert.equal(out.leftScaled.pt, 'TOPRIGHT');
	assert.equal(out.leftScaled.x, -63);

	// Right of arrow: TOPLEFT at +(32 + 10) = +42
	assert.equal(out.right1.pt, 'TOPLEFT');
	assert.equal(out.right1.x, 42);
});

test('Arrow > Text Position dropdown includes Left/Right and updates the text preview dial', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
Polestar.UI.LoadOptions()
Polestar.UI.ShowOptions()
local O = Polestar.UI.Options
local values = {}
for _, g in ipairs(O.Search("text left")) do
	for _, c in ipairs(g.controls) do
		if c.key == "nav.arrowTextPos" then
			for _, ch in ipairs(c.choices) do values[#values + 1] = ch.value end
		end
	end
end
local band = Polestar.Nav.ArrowTextPreview(O.frame)
Polestar.Set("nav.arrowTextPos", "left")
band:Content()
local d = band.Dials[1].dial
local pt, _, relPt = d.distText:GetPoint(1)
emit({
	values = values,
	justifyH = d.distText:GetJustifyH(),
	pt = pt,
	relPt = relPt,
})`,
	}).emitted;

	assert.deepEqual(out.values, ['below', 'above', 'left', 'right']);
	assert.equal(out.justifyH, 'RIGHT');
	assert.equal(out.pt, 'TOPRIGHT');
	assert.equal(out.relPt, 'LEFT');
});
