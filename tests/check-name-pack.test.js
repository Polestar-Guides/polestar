'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { check, readPack } = require('../tools/check-name-pack');

const block = 'R("quest", 2, 5, [[\n\n2\t沙普塔隆的爪子\n5\tA%25%3BB\n]])\n';
const pack = readPack(block.replaceAll('\n', '\r\n'));
const input = { names: [
	{ token: 'quest:2', name: '沙普塔隆的爪子', ref: 1 },
	{ token: 'npc:2', name: 'Test', ref: 2 },
	{ token: 'quest:5', name: 'A', ref: 2 },
] };

test('selects observations by reference and compares by kind and id', () => {
	assert.equal(pack.get('quest:5'), 'A%;B');
	assert.deepEqual(check(pack, input, ['1']), { checked: 1, matched: 1, missing: [], different: [] });
	assert.deepEqual(check(pack, input).missing, [{ token: 'npc:2', expected: 'Test' }]);
	assert.deepEqual(check(pack, input).different, [{ token: 'quest:5', actual: 'A%;B', expected: 'A' }]);
});
test('rejects partial, duplicate and empty inputs', () => {
	for (const bad of ['', block + block, block.slice(0, -4), block.replace('2, 5', '2, 6'), block.replace('%25', '%X')]) {
		assert.throws(() => readPack(bad));
	}
	assert.throws(() => check(pack, input, ['1', '3']));
	assert.throws(() => check(pack, { names: [] }));
	assert.throws(() => check(pack, { names: [...input.names, ...input.names] }));
});
