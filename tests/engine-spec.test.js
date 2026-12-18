'use strict';
// The `spec` goal and when predicate (pack format 12; docs/GUIDE_FORMAT.md, "Specialisations") in the real
// Engine: the player's pick on the choice step forks the route, the pick can be taken back or changed until a
// specialisation is learned, and a character who knows one goes straight to its steps. Each guide is compiled
// from the fixture data and played against the stub world (tests/helpers/play-guide.js). The compiler side:
// tests/dsl-spec.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide } = require('./helpers/play-guide');

const GUIDE = [
	'step Choose your specialisation',
	'  when !knows 9788',
	'  when !knows 9787',
	'  spec 9788 npc 197 either',
	'  spec 9787 npc 197 either',
	'  task "Not now" either',
	'step The armorsmith quest',
	'  when spec 9788',
	'  task "Armorsmith work"',
	'step The weaponsmith quest',
	'  when spec 9787',
	'  task "Weaponsmith work"',
	'step Everyone',
	'  task "Go on"',
];

test('picking a specialisation forks the route: its steps apply, the other\'s do not', () => {
	const [open, picked] = playGuide(GUIDE, `snap()
		E.ToggleGoal(1, 1)
		snap()`);
	assert.equal(open.live, 1, 'the choice waits for a pick');
	assert.notEqual(open.steps[0].goals[0].status, 'done');
	assert.equal(picked.live, 2, 'Armorsmith picked: its quest is next');
	assert.equal(picked.steps[0].goals[0].status, 'done');
	assert.equal(picked.steps[0].goals[1].status, 'done', 'one of the set: the step is done');
	assert.equal(picked.steps[2].applies, false, 'the weaponsmith\'s step is not for an armorsmith');
});

test('a pick is changed or taken back until a specialisation is learned; then the learned one decides', () => {
	const [changed, back, learned] = playGuide(GUIDE, `E.ToggleGoal(1, 1)
		E.ToggleGoal(1, 2)
		snap()
		E.ToggleGoal(1, 2)
		emit({ step = E.GetStepView(1).goals[1].specState or "none", toggled = E.ToggleGoal(1, 2) and "yes" or "no" })
		stub.world.learnSpell(9788)
		stub.advance(0.5)
		emit({ armor = E.GetStepView(1).goals[1].specState or "none", weapon = E.GetStepView(1).goals[2].specState or "none", again = E.ToggleGoal(1, 2) and "yes" or "no" })`);
	assert.equal(changed.live, 3, 'Weaponsmith picked after Armorsmith: its quest is next');
	assert.equal(changed.steps[1].applies, false);
	assert.deepEqual(back, { step: 'none', toggled: 'yes' }, 'clicked again, the pick is taken back; clicked once more, picked');
	assert.deepEqual(learned, { armor: 'known', weapon: 'other', again: 'no' }, 'learned: the game decides, no pick changes it');
});

test('a character who already knows a specialisation never sees the choice and goes straight to its steps', () => {
	const [snap] = playGuide(GUIDE, 'snap()', 'w.learnSpell(9787)');
	assert.equal(snap.steps[0].applies, false);
	assert.equal(snap.steps[1].applies, false);
	assert.equal(snap.live, 3, 'the weaponsmith\'s step first');
});

test('"Not now" passes the choice with no pick: no specialisation\'s steps apply', () => {
	const [snap] = playGuide(GUIDE, `E.ToggleGoal(1, 3)
		snap()`);
	assert.equal(snap.live, 4);
	assert.equal(snap.steps[1].applies, false);
	assert.equal(snap.steps[2].applies, false);
});

const READY_HAND_IN = [
	...GUIDE.slice(0, 6),
	'step Accept the specialization quest',
	'  when spec 9788',
	'  when !knows 9788',
	'  accept 7',
	'step Hand in the specialization quest',
	'  when spec 9788',
	'  when !knows 9788',
	'  when complete 7',
	'  turnin 7',
	'step Prepare the quest items',
	'  when spec 9788',
	'  when !knows 9788',
	'  task "Prepare items"',
	'step Hand in after preparing the items',
	'  when spec 9788',
	'  when !knows 9788',
	'  turnin 7',
	...GUIDE.slice(-2),
];

test('a ready specialization quest goes straight to hand-in and a partial set goes to preparation', () => {
	const [ready, learned] = playGuide(READY_HAND_IN, `E.ToggleGoal(1, 1)
		w.accept(7, { 10 })
		w.finish(7)
		snap()
		w.turnIn(7)
		w.learnSpell(9788)
		snap()`);
	const [partial] = playGuide(READY_HAND_IN, `E.ToggleGoal(1, 1)
		w.accept(7, { 10 })
		w.progress(7, 1, 9)
		snap()`);
	assert.equal(ready.live, 3);
	assert.equal(learned.live, 6);
	assert.equal(partial.live, 4);
});


test('a smith with no specialization past its section opens at their skill\'s range; a picked one\'s quest work still waits', () => {
	const [opened, selected] = playGuide(['section Blacksmithing 195-210', ...GUIDE,
		'section Blacksmithing 210-225', 'step The next range', '  task "Next range"'], `snap()
		E.ToggleGoal(1, 1)
		snap()`, 'w.learnSkill(164, "Blacksmithing", 210, 225)');
	assert.equal(opened.live, 5, 'not held at the choice: the range the skill is in');
	assert.equal(opened.steps[0].status, 'done');
	assert.equal(selected.live, 2, 'Armorsmith picked later: its quest work is next');
});

test('a specialization picked once the route passed its steps brings the guide back to them; a step skipped by hand stays skipped', () => {
	const SECTIONED = ['section Blacksmithing 195-210', ...GUIDE, 'section Blacksmithing 210-225', 'step The next range', '  task "Next range"'];
	const [passed, picked, worked] = playGuide(SECTIONED, `stub.fire("QUEST_LOG_UPDATE")
		snap()
		E.ToggleGoal(1, 1)
		snap()
		E.ToggleGoal(2, 1)
		snap()`, 'w.learnSkill(164, "Blacksmithing", 210, 225)');
	assert.equal(passed.live, 5);
	assert.equal(passed.steps[1].status, 'skipped', 'passed by the route with no specialization');
	assert.equal(picked.live, 2, 'Armorsmith picked late: back to its quest work');
	assert.notEqual(picked.steps[1].status, 'skipped');
	assert.equal(worked.live, 5, 'the weaponsmith\'s step stays passed');
	const [kept] = playGuide(SECTIONED, `stub.fire("QUEST_LOG_UPDATE")
		E.ToggleGoal(1, 1)
		stub.advance(0.5)
		E.Skip()
		E.ToggleGoal(1, 1)
		stub.advance(0.5)
		E.ToggleGoal(1, 1)
		snap()`, 'w.learnSkill(164, "Blacksmithing", 210, 225)');
	assert.equal(kept.live, 5, 'skipped by hand, the step is not brought back by picking again');
	assert.equal(kept.steps[1].status, 'skipped');
});

test('a learned specialization does not hold the route at a later choice its section passed; a picked one\'s quest work still waits', () => {
	const MASTERY = ['section Blacksmithing 245-270',
		'step Choose your weapon mastery',
		'  when !knows 17041',
		'  when !knows 17040',
		'  when spec 9787',
		'  spec 17041 npc 197 either',
		'  spec 17040 npc 197 either',
		'  task "Not now" either',
		'step The axe quest',
		'  when spec 17041',
		'  when !knows 17041',
		'  when spec 9787',
		'  task "Axe work"',
		'section Blacksmithing 270-290', 'step The next range', '  task "Next range"'];
	const [opened, picked] = playGuide(MASTERY, `snap()
		E.ToggleGoal(1, 1)
		snap()`, 'w.learnSkill(164, "Blacksmithing", 280, 300); w.learnSpell(9787)');
	assert.equal(opened.live, 3, 'a Weaponsmith past 270 with no mastery opens at the range the skill is in');
	assert.equal(picked.live, 2, 'Axesmith picked later: its quest work is next');
});
