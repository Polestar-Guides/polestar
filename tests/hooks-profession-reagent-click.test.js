'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a click on a profession window reagent reaches the item click handlers (#7466)', () => {
	const [clicks] = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		login: true,
		script: `
local clicks = {}
Polestar.Hooks.ItemClick("test", function(_, id) clicks[#clicks + 1] = id end)
local button, reagent = CreateFrame("Button"), { itemID = 1475 }
function button:GetReagent() return reagent end
local form = CreateFrame("Frame")
form.reagentSlotPool = { EnumerateActive = function()
	local done = false
	return function() if not done then done = true return { Button = button } end end
end }
-- As the client's form does for each recipe; its SetScript drops hooks on that script.
function form:Init()
	button.hooks.OnClick = nil
	button:SetScript("OnClick", function() end)
end
ProfessionsFrame = { CraftingPage = { SchematicForm = form } }
stub.fire("ADDON_LOADED", "Blizzard_Professions")
form:Init()
button:Click()
form:Init()
button:Click()
reagent = { currencyID = 5 }
button:Click()
emit(clicks)`,
	}).emitted;
	assert.deepEqual(clicks, [1475, 1475]);
});
