'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('switching binding rows cancels the previous confirmation', () => {
	const [first, sameOwner, second, saved, retry, renewed, expired] = runAddon({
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
local rows = UI.Options.Controls("gamepad", "Key bindings")
local target, nextStep = rows["Target quest mob"], rows["Next step"]
target:Click()
stub.press("PADDLEFT")
stub.advance(0.3)
emit(target.Value:GetText())
nextStep:Click()
stub.press("PADDLEFT")
stub.advance(2)
target:Click()
stub.press("PADDLEFT")
stub.advance(3)
emit(target.Value:GetText())
nextStep:Click()
stub.press("PADDLEFT")
stub.advance(0.3)
emit(nextStep.Value:GetText())
stub.press("PAD1")
emit({ binding = stub.pad.saved.PADDLEFT, text = target.Value:GetText() })
stub.advance(2)
target:Click()
emit({ binding = stub.pad.saved.PADDLEFT, capturing = G.IsCapturing() })
stub.press("PADDLEFT")
stub.advance(3)
emit(target.Value:GetText())
stub.advance(2.5)
emit(target.Value:GetText())
`,
	}).emitted;
	assert.match(first, /JUMP.*A again/);
	assert.match(sameOwner, /JUMP.*A again/);
	assert.match(second, /JUMP.*A again/);
	assert.equal(saved.binding, 'POLESTAR_NEXT');
	assert.doesNotMatch(saved.text, /A again/);
	assert.deepEqual(retry, { binding: 'POLESTAR_NEXT', capturing: true });
	// The original five-second timeout must not clear a fresh prompt for the same key.
	assert.match(renewed, /A again/);
	assert.doesNotMatch(expired, /A again/);
});
