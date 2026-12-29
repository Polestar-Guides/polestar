'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon, tocFiles } = require('./helpers/lua');
const { cellOf, TILE_CELLS } = require('../tools/lib/nav/grid/format');
const { navParts } = require('../tools/lib/nav/parts');

test('#6046: the climb from Ordil’Aran to Thistlefur Village skirts both steep cells', () => {
	// Load the pack generator's boundaries until the next navigation pack ships.
	const cuts = require('../rust/crates/forge-nav/src/pack/joins.json').cuts
		.filter(c => c.issue === 6046)
		.map(c => `{ ${[...c.a, ...c.b, ...c.z, !!c.wall].join(', ')} }`);
	const parts = navParts(path.join(ADDONS, 'Polestar_Nav'));
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: parts.map(n => `stub.packs[${JSON.stringify(n)}]={${tocFiles(n).map(f => JSON.stringify(f)).join(',')}}`).join('\n'),
		addons: ['Polestar', 'Polestar_Nav'],
		login: true,
		script: `
local boundaries = PolestarPathData[1].cuts
for _, cut in ipairs({ ${cuts.join(', ')} }) do
	local present = false
	for _, existing in ipairs(boundaries) do
		if existing[1] == cut[1] and existing[2] == cut[2] then present = true end
	end
	if not present then table.insert(boundaries, cut) end
end
local function point(x, y, z)
	local _, wx, wy = Polestar.Compat.MapToWorld(1440, x, y, "e")
	return { x = wx, y = wy, z = z }
end
local ruins, village = point(30.71, 31.53, 6), point(35.70, 32.30, 135.1)
local function walk(a, b, style)
	local line, _, _, job = Polestar_NavEngine.FindSync(1, a, b, { profile = "Horde", walkLevel = 26, style = style, priceTerrain = true })
	assert(line and job.walkChecked and not job.reached, style .. " needs a complete route")
	local pts = {}
	for i, p in ipairs(line) do pts[i] = { p.x, p.y, p.z } end
	emit(pts)
end
walk(ruins, village, "balanced")
walk(ruins, village, "roads")
walk(point(25.57, 37.66), village, "balanced")
walk(village, ruins, "balanced")
`,
	});
	// Build 71346 terrain grid. These two cells on the uphill line are 66 and 61 degrees.
	assert.equal(emitted.length, 4);
	for (const pts of emitted.slice(0, -1)) {
		for (let i = 1; i < pts.length; i++) {
			const [x, y] = pts[i - 1], dx = pts[i][0] - x, dy = pts[i][1] - y;
			const steps = Math.max(1, Math.ceil(Math.hypot(dx, dy) * 10));
			for (let j = 0; j <= steps; j++) {
				const cell = cellOf(x + dx * j / steps, y + dy * j / steps);
				const col = cell.col * TILE_CELLS + cell.i, row = cell.row * TILE_CELLS + cell.j;
				assert.ok(!(col === 8215 && row === 6617 || col === 8217 && row === 6619), `crosses climb cell ${col},${row}`);
			}
		}
	}
});
