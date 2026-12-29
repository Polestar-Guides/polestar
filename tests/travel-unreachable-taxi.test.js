'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('an unreachable taxi entry cannot put a missing flight back into the route', () => {
	const { emitted } = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `
			local N, nav = Polestar.Nav, stub.nav
			nav.faction = "Alliance"
			nav.useTravelWorld()
			nav.place(0, 600)
			function NumTaxiNodes() return 2 end
			function TaxiNodeName(i) return i == 1 and "West Hold, Testshire" or "East Hold, Testshire" end
			local kind
			function TaxiNodeGetType(i) return i == 1 and "CURRENT" or kind end
			local function visit(state, legacy)
				kind = legacy
				nav.taxiMap = state and { mapID = 1415, nodes = { { 1, 0 }, { 2, state } } } or nil
				stub.fire("TAXIMAP_OPENED", 1)
				stub.fire("TAXIMAP_CLOSED")
				local m, x, y = nav.mapPoint(0, -780)
				N.SetTarget(m, x, y, "East")
				local legs, ci = N.GetRoute()
				local flies = false
				for i = ci, #legs do if legs[i].kind == "fly" then flies = true end end
				local known = N.GetKnownTaxiNodes()
				emit({ known[1] == true, known[2] == true, flies })
				N.ClearTarget()
			end
			visit(nil, "UNREACHABLE")
			visit(nil, "REACHABLE")
			visit(2, "UNREACHABLE")
			visit(1, "DISTANT")
		`,
	});
	assert.deepEqual(emitted, [
		[true, false, false],
		[true, true, true],
		[true, false, false],
		[true, true, true],
	]);
});
