'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('A confirms the binding row clicked with the mouse even before any gamepad navigation (#6743)', () => {
	const [prompt, result] = runAddon({
		stubs: ['stub_ui.lua', 'stub_gamepad.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `
uistub.install()
stub.login()
Polestar.Set("gamepad.withMouse", true)
local G, UI = Polestar.Gamepad, Polestar.UI
stub.pad.saved.PADDLEFT = "JUMP"
UI.ShowOptions("gamepad")
UI.Options.Select("gamepad", "Key bindings")
stub.advance(0.3)
local row = UI.Options.Controls("gamepad", "Key bindings")["Target quest mob"]
row:Click()
stub.press("PADDLEFT")
stub.advance(0.3)
emit({ text = row.Value:GetText(), saved = stub.pad.saved.PADDLEFT })
stub.press("PAD1")
emit({ saved = stub.pad.saved.PADDLEFT, capturing = G.IsCapturing(), focused = G.Focused(PolestarOptions) == row })
`,
	}).emitted;
	assert.match(prompt.text, /A again/);
	assert.equal(prompt.saved, 'JUMP');
	assert.deepEqual(result, { saved: 'CLICK PolestarTargetButton:LeftButton', capturing: false, focused: true });
});
