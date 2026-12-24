'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { navParts } = require('../tools/lib/nav/parts');

test('Swamp of Sorrows: reach the Pool of Tears when the temple cannot connect to a portal (#7197)', () => {
	const parts = navParts(path.join(ADDONS, 'Polestar_Nav'));
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: parts.map(n => `stub.packs[${JSON.stringify(n)}]={${tocFiles(n).map(p => JSON.stringify(p)).join(',')}}`).join('\n'),
		addons: ['Polestar', 'Polestar_Nav'], login: true,
		script: `
			local p = Polestar_NavEngine
			-- Map 1435: 24.77,43.57 live to quest 1448's goto 70.2,45.2 (Era).
			local a = {x=-10287.091, y=-2791.079, z=21}
			local b = {x=-10312.016, y=-3833.130}
			local opts = {profile="Alliance", walkLevel=42, style="fastest", priceTerrain=true}
			local line,why,_,job = p.FindSync(0,a,b,opts)
			assert(line,why)
			local last = line[#line]
			emit({job.yards,last.x,last.y,job.expansions})
			-- An explicit caller limit still wins.
			opts.maxExp = 32000
			local limited,reason = p.FindSync(0,a,b,opts)
			emit({limited ~= nil,reason})`,
	});
	const [[yards, x, y, expansions], limited] = emitted;
	assert.ok(yards >= 1042 && yards < 1300, String(yards));
	assert.ok(Math.hypot(x + 10312.016, y + 3833.130) < 2);
	assert.ok(expansions <= 12000 + 6000 * 2 + 24000 + 32000, String(expansions));
	assert.deepEqual(limited, [false, 'budget']);
});
