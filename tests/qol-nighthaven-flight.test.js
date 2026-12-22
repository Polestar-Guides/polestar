'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Nighthaven druid flights wait for a click even with single-option gossip enabled (#6765)', () => {
	const [out] = runAddon({
		stubs: ['stub_qol.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: `
local q = stub.qol
local function visit(npc, icon)
	q.calls = {}
	q.openGossip(npc, { options = { { gossipOptionID = 77, orderIndex = 0, icon = icon } } })
	stub.fire("GOSSIP_CLOSED")
	for _, call in ipairs(q.calls) do
		if call[1] == "SelectOption" or call[1] == "SelectOptionByIndex" then return call[1] end
	end
	return false
end
local out = { silva = visit(11800), bunthen = visit(11798, 132057), sindrayl = visit(10897) }
Polestar.Set("qol.flightAutoOpen", false)
out.skipSilva = visit(11800)
out.skipBunthen = visit(11798)
out.ordinary = visit(5)
emit(out)`,
	}).emitted;
	assert.deepEqual(out, {
		silva: false, bunthen: false, sindrayl: 'SelectOption',
		skipSilva: false, skipBunthen: false, ordinary: 'SelectOptionByIndex',
	});
});
