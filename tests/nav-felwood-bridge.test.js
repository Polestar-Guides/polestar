'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('the Jaedenar moonwell walk stays on the Felwood bridge instead of doubling back below it (#7139)', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua'],
		before: "stub.clientBuild = '71542'",
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Nav/Nav.xml'] }, 'Polestar_Nav', 'Polestar_Nav_Kalimdor'],
		script: `
			local P = Polestar_NavEngine
			P.budget = math.huge
			-- Map 1448. Start on the approach, before the reported 43.33,72.16.
			local function pos(x, y)
				return {x = 7133.333 - 38.33333 * y, y = 1641.667 - 57.5 * x}
			end
			local opts = {profile = "Horde", walkLevel = 53, style = "balanced", priceTerrain = true}
			for _, start in ipairs({pos(44, 75), pos(43.8, 75.5)}) do
				local points, reason = P.FindSync(1, start, pos(35.2, 59.8), opts)
				assert(points, reason)
				local low, near = math.huge, math.huge
				local player = pos(43.33, 72.16)
				for _, p in ipairs(points) do
					if p.x >= pos(0, 70).x then break end
					low = math.min(low, p.z)
					near = math.min(near, math.sqrt((p.x-player.x)^2 + (p.y-player.y)^2))
				end
				emit({low, near})
			end
		`,
	});
	assert.equal(emitted.length, 2);
	for (const [low, near] of emitted) {
		assert.ok(low > 280, `dropped below the bridge to height ${low}`);
		assert.ok(near < 35, `missed the north approach by ${near} yards`);
	}
});
