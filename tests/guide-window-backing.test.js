'use strict';
// Transparent guide window backings (UI/GuideFrameLook.lua, Theme/Theme.lua):
// - "soft": 3-slice radial glow halo behind each shown string, scaled by guideWindow.shade
// - "cloud": single radial glow cloud behind the whole window, sharing guideWindow.shade
// - "dark": feathered dark scrim (GF.veil / band.Veil), scaled by guideWindow.veil
// - "none": no backing

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const near = (a, b) => Math.abs(a - b) < 0.01;

test('Transparent guide window backings: Soft (3-slice glow halo), Cloud (unified glow), Dark, and Off', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/backing", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.style", "transparent")
Polestar.Set("guideWindow.shade", 0.25)

local GF = Polestar.UI.GuideFrame
local function shownShades()
	local n, parts, tex, alpha = 0, 0, "", 0
	for _, s in pairs(GF.shades) do
		if s.shown then
			n = n + 1
			parts = #s.parts
			tex = s.parts[1]:GetTexture() or ""
			local _, _, _, a = s.parts[1]:GetVertexColor()
			alpha = a or 0
		end
	end
	return n, parts, tex, alpha
end

local function cloudAlpha()
	if not (GF.cloud and GF.cloud.parts and GF.cloud.parts[1]) then return 0 end
	local _, _, _, a = GF.cloud.parts[1]:GetVertexColor()
	return a or 0
end

-- 1. Soft (3-slice glow halo)
Polestar.Set("ui.backing", "soft")
stub.advance(0.1)
local sCount, sParts, sTex, sAlpha = shownShades()
local soft = {
	shades = sCount, parts = sParts, tex = sTex, alpha = sAlpha,
	cloud = GF.cloud:IsShown(), veil = GF.veil:IsShown(),
}

-- 2. Cloud (unified radial glow, sharing guideWindow.shade)
Polestar.Set("ui.backing", "cloud")
stub.advance(0.1)
local cShades = shownShades()
local cloud25 = {
	shades = cShades,
	cloud = GF.cloud:IsShown(),
	cloudTex = GF.cloud.parts[1]:GetTexture() or "",
	cloudAlpha = cloudAlpha(),
	veil = GF.veil:IsShown(),
}

Polestar.Set("guideWindow.shade", 0.4)
stub.advance(0.1)
local cloud40Alpha = cloudAlpha()

-- 3. Dark
Polestar.Set("ui.backing", "dark")
stub.advance(0.1)
local dShades = shownShades()
local dark = { shades = dShades, cloud = GF.cloud:IsShown(), veil = GF.veil:IsShown() }

-- 4. Off
Polestar.Set("ui.backing", "none")
stub.advance(0.1)
local nShades = shownShades()
local none = { shades = nShades, cloud = GF.cloud:IsShown(), veil = GF.veil:IsShown() }

-- 5. Standard style hides cloud even when ui.backing == "cloud"
Polestar.Set("ui.backing", "cloud")
Polestar.Set("ui.style", "standard")
stub.advance(0.1)
local standard = { cloud = GF.cloud:IsShown(), veil = GF.veil:IsShown() }

emit({ soft = soft, cloud25 = cloud25, cloud40Alpha = cloud40Alpha, dark = dark, none = none, standard = standard })`,
	}).emitted;

	assert.ok(out.soft.shades > 0, 'Soft backing shades visible strings');
	assert.equal(out.soft.parts, 3, 'Soft halo uses 3-slice glow instead of 9-slice shadow');
	assert.match(out.soft.tex, /glow/, 'Soft halo uses glow texture');
	assert.ok(near(out.soft.alpha, 0.25 * 1.15), `Soft halo alpha scales with shade (got ${out.soft.alpha})`);
	assert.equal(out.soft.cloud, false, 'Soft hides Cloud scrim');
	assert.equal(out.soft.veil, false, 'Soft hides Dark veil');

	assert.equal(out.cloud25.shades, 0, 'Cloud hides per-line shades');
	assert.equal(out.cloud25.cloud, true, 'Cloud shows unified cloud scrim');
	assert.match(out.cloud25.cloudTex, /glow/, 'Cloud scrim uses radial glow texture');
	assert.ok(near(out.cloud25.cloudAlpha, 0.25 * 1.5), `Cloud alpha scales with shade (got ${out.cloud25.cloudAlpha})`);
	assert.equal(out.cloud25.veil, false, 'Cloud hides Dark veil');
	assert.ok(near(out.cloud40Alpha, 0.4 * 1.5), `Cloud updates live with shade slider (got ${out.cloud40Alpha})`);

	assert.equal(out.dark.shades, 0);
	assert.equal(out.dark.cloud, false);
	assert.equal(out.dark.veil, true);

	assert.equal(out.none.shades, 0);
	assert.equal(out.none.cloud, false);
	assert.equal(out.none.veil, false);

	assert.equal(out.standard.cloud, false, 'Standard style hides Cloud scrim');
	assert.equal(out.standard.veil, false, 'Standard style hides Dark veil');
});

test('Options UI: Backing dropdown exposes Cloud and shares Soft strength slider', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.UI.LoadOptions()
stub.login()
stub.advance(0.2)

local rows = {}
for _, c in ipairs(Polestar.UI.Options.AllControls()) do
	if c.key then rows[c.key] = c end
end

local backing = rows["ui.backing"]
local veil = rows["guideWindow.veil"]
local shade = rows["guideWindow.shade"]
assert(backing and veil and shade, "expected ui.backing, guideWindow.veil, and guideWindow.shade options")

local choices = {}
for _, c in ipairs(backing.choices) do choices[#choices + 1] = c.value .. ":" .. c.label end

local function disabledState(style, bk)
	Polestar.Set("ui.style", style)
	Polestar.Set("ui.backing", bk)
	return {
		backing = backing.disabled and backing.disabled() or false,
		veil = veil.disabled and veil.disabled() or false,
		shade = shade.disabled and shade.disabled() or false,
	}
end

emit({
	choices = choices,
	stdSoft = disabledState("standard", "soft"),
	trSoft = disabledState("transparent", "soft"),
	trCloud = disabledState("transparent", "cloud"),
	trDark = disabledState("transparent", "dark"),
	trNone = disabledState("transparent", "none"),
})`,
	}).emitted;

	assert.deepEqual(out.choices, ['soft:Soft', 'cloud:Cloud', 'dark:Dark', 'none:Off']);

	assert.equal(out.stdSoft.backing, true, 'Standard style disables Backing dropdown');
	assert.equal(out.stdSoft.shade, true, 'Standard style disables Soft strength');
	assert.equal(out.stdSoft.veil, true, 'Standard style disables Dark strength');

	assert.equal(out.trSoft.backing, false);
	assert.equal(out.trSoft.shade, false, 'Soft enables Soft strength');
	assert.equal(out.trSoft.veil, true, 'Soft disables Dark strength');

	assert.equal(out.trCloud.backing, false);
	assert.equal(out.trCloud.shade, false, 'Cloud enables Soft strength');
	assert.equal(out.trCloud.veil, true, 'Cloud disables Dark strength');

	assert.equal(out.trDark.shade, true, 'Dark disables Soft strength');
	assert.equal(out.trDark.veil, false, 'Dark enables Dark strength');

	assert.equal(out.trNone.shade, true, 'Off disables Soft strength');
	assert.equal(out.trNone.veil, true, 'Off disables Dark strength');
});
