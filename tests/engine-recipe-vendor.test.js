'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide } = require('./helpers/play-guide');

test('a later recipe borrows the vendor only while missing the item and only without its own pin', () => {
	const views = playGuide([
		'category Professions',
		'step Supplies', '  buy 6454 nearest optional', '  task "Finish shopping"',
		'step Learn', '  learn 7934',
		'step At the trainer', '  learn 7934 npc 5150',
	], `
		local function pins()
			stub.advance(0.5)
			local buy = E.GetStepView(1).goals[1]
			local learn = E.GetStepView(2).goals[1]
			local trainer = E.GetStepView(3).goals[1]
			emit({ buy.map, learn.map or false, trainer.map })
		end
		pins()
		w.addItem(6454)
		pins()
		w.removeItem(6454)
		pins()`);
	assert.deepEqual(views, [[1453, 1453, 1455], [1453, false, 1455], [1453, 1453, 1455]]);
});

test('opening recipe rows with and without a vendor does not scan the steps again', () => {
	const [scans] = playGuide([
		'category Professions',
		'step Supplies', '  buy 6454 nearest', '  task "Finish shopping"',
		'step Recipes', '  learn 7934', '  learn 3276 item 2589',
	], `
		stub.watched = E.GetGuide().steps
		E.GetStepView(2)
		emit(stub.scans)`, `
		local each = ipairs
		stub.scans = 0
		function ipairs(list)
			if list == stub.watched then stub.scans = stub.scans + 1 end
			return each(list)
		end`);
	assert.equal(scans, 0);
});
