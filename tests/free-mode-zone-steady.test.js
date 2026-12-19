'use strict';
// Free mode's "This zone first" order (Polestar_FreeMode/Free.lua, Order.lua): the quests in the log and the quests
// the player could pick up from a giver in the zone they stand in, from `free.zoneBelow` levels below them up to 4
// above; the stops in that zone first, Balanced's score within them; and the first stop locked, a steady arrow, until
// its quest is done, the player changes zone or levels up, or the quest is skipped or left out. A pinned quest goes
// first over the lock.
// The Codex is the fixture's zones and frames with quests of its own (below): a level 20 Human Warrior in Hale's Reach,
// 20 yards to a map unit.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const base = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
const proto = { quest: base.quests['7001'], npc: base.npcs['5011'] };
const MAPS = Object.entries(base.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(base.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

function mob(id, name, map, x, y) {
	return { ...proto.npc, id, name, level: 20, levelMax: 20, spawns: [{ map, x, y, f: 'e' }] };
}

// A quest: `giver` the NPC (or `item`: handed out by an item, so no pickup), `end` its hand-in NPC, `kill` the mob it
// asks for.
function quest(id, title, level, { giver = 5001, item, end = 5001, kill, xp = 1500, pre = [], zone = 9001 } = {}) {
	return {
		...proto.quest, id, title, level, minLevel: 15, xp, pre, zone,
		start: { npc: item ? [] : [giver], object: [], item: item ? [item] : [] },
		end: { npc: [end], object: [] },
		objectives: kill ? [{ type: 'kill', id: kill, count: 4, text: `Mob ${kill}` }] : [],
	};
}

// The quests in the player's log, all level 20 at the start and 1500 XP unless said. Each has a mob of its own.
//   7001 Gnoll Trouble: 6 units (120 yards) from the player, handed in at Ilse's far corner
//   7002 Boar Hunt: 30 units west            7003 Lurkers: 35 units north
//   7201 Wolf Cull: in Merrow Fields (9002), for a lot of XP
//   7004 Rat Problem: next to the player, a lot of XP, from an item: accepted during a test
const MOBS = [
	mob(6001, 'Camp Gnoll', 9001, 56, 50), mob(6002, 'Hill Boar', 9001, 20, 50), mob(6003, 'Marsh Lurker', 9001, 50, 15),
	mob(6201, 'Merrow Wolf', 9002, 70, 60), mob(6004, 'Field Rat', 9001, 51, 40),
	// Mobs of the level window's quests: a corner of the map each.
	mob(6101, 'Corner Mob', 9001, 5, 5), mob(6102, 'Corner Mob', 9001, 5, 95), mob(6103, 'Corner Mob', 9001, 95, 5), mob(6104, 'Corner Mob', 9001, 95, 95),
];
const LOG = [
	quest(7001, 'Gnoll Trouble', 20, { kill: 6001, end: 5002 }),
	quest(7002, 'Boar Hunt', 20, { kill: 6002 }),
	quest(7003, 'Lurkers in the Marsh', 20, { kill: 6003 }),
	quest(7201, 'Wolf Cull', 20, { kill: 6201, xp: 30000, zone: 9002, item: 8003, end: 5101 }),
	quest(7004, 'Rat Problem', 20, { kill: 6004, xp: 30000, item: 8003 }),
];
const WINDOW = [
	quest(7014, 'Level 14', 14, { kill: 6101, item: 8003 }),
	quest(7015, 'Level 15', 15, { kill: 6102, item: 8003 }),
	quest(7024, 'Level 24', 24, { kill: 6103, item: 8003 }),
	quest(7025, 'Level 25', 25, { kill: 6104, item: 8003 }),
	quest(7021, 'Level 21', 21, { kill: 6003, item: 8003, xp: 60000 }),
	quest(7023, 'Level 23', 23, { kill: 6004, item: 8003, xp: 60000 }),
];
// What Hale gives (5001, 2 map units from the player), and Merrow in the next zone (5101).
const GIVEN = [
	quest(7005, 'Gnoll Ears', 20, {}),
	quest(7310, 'Hale Level 15', 15, {}),
	quest(7314, 'Hale Level 14', 14, {}),
	quest(7324, 'Hale Level 24', 24, {}),
	quest(7325, 'Hale Level 25', 25, {}),
	quest(7330, 'Hale Follow-up', 20, { pre: [7001] }),
	quest(7101, "Merrow's Errand", 20, { giver: 5101, end: 5101, zone: 9002 }),
];

const packs = new Map();
after(() => { for (const p of packs.values()) p.cleanup(); });

// The pack for the quests of the lists named (`log`, `window`, `given`).
function pack(lists) {
	const key = lists.join('+');
	if (!packs.has(key)) {
		const all = { log: LOG, window: WINDOW, given: GIVEN };
		const codex = JSON.parse(JSON.stringify(base));
		codex.quests = {};
		for (const q of lists.flatMap((l) => all[l])) codex.quests[q.id] = q;
		for (const m of MOBS) codex.npcs[m.id] = m;
		packs.set(key, writeCodexPack(codex));
	}
	return packs.get(key);
}

const QUEST_LINES = {
	7001: 5, 7002: 4, 7003: 4, 7201: 4, 7004: 4, 7014: 4, 7015: 4, 7024: 4, 7025: 4, 7021: 4, 7023: 4,
};
const TITLES = {
	7001: 'Gnoll Trouble', 7002: 'Boar Hunt', 7003: 'Lurkers in the Marsh', 7201: 'Wolf Cull', 7004: 'Rat Problem',
	7014: 'Level 14', 7015: 'Level 15', 7024: 'Level 24', 7025: 'Level 25', 7021: 'Level 21', 7023: 'Level 23',
	7005: 'Gnoll Ears',
};

// A run: the Codex of `lists`, the log with the quests `log` (ids), the order `rule`, Free mode on, then `script`.
// `level`, `at`: the character.
function run(script, { lists = ['log'], log = [7001, 7002, 7003, 7201], rule = 'zone', level = 20, at = '9001, 50, 50' } = {}) {
	const p = pack(lists);
	const accepts = log.map((q) => `w.accept(${q}, { { text = "Mob: 0/${QUEST_LINES[q] || 4}", required = ${QUEST_LINES[q] || 4} } }, ${JSON.stringify(TITLES[q])})`).join('\n');
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${p.stubLua}
local w = stub.world
${MAPS}
w.level, w.race, w.raceName, w.faction = ${level}, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(${at})
${accepts}`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
Polestar.Set("free.pick", "${rule}")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)
assert(F.Start())
stub.advance(2)
-- The steps in the guide's order, each { title, skipped }.
local function steps()
	local out = {}
	for i = 1, E.GetStepCount() do
		local v = E.GetStepView(i)
		out[i] = { title = v.title, skipped = v.skipped and true or false, accept = E.GetGuide().steps[i].goals[1].t == "accept" }
	end
	return out
end
local function titles()
	local out = {}
	for i, s in ipairs(steps()) do out[i] = s.title end
	return out
end
local function live()
	local i = E.GetStepIndex()
	return i and E.GetStepView(i).title or nil
end
local function lock() local f = PolestarCharDB.free return f and f.lock end
-- A plan from where the player stands now.
local function replan()
	F.Plan(true)
	stub.advance(1)
end
${script}`,
	}).emitted;
}

// The steps the arrow may lead to (not skipped), in order.
const guided = (steps) => steps.filter((s) => !s.skipped).map((s) => s.title);
const lastOnes = (steps, n) => steps.slice(-n).map((s) => s.title);

// The rows of the plan: Free.Route, { quest, pickup }.
const ROWS = `local function rows()
	local out = {}
	for i, r in ipairs((F.Route())) do out[i] = { quest = r.quest, title = r.title, pickup = r.pickup or false } end
	return out
end`;

test('the level window: 15 to 24 at level 20, the rest listed last and never the arrow; they come back with the level', () => {
	const [at20, low, none, up] = run(`
Polestar.Free.Command("zone")
local function snap() return { steps = steps(), live = live(), skip = PolestarCharDB.free.skip or false } end
emit(snap())
-- Lowest quest level 6: the level 14 quest is in.
Polestar.Set("free.zoneBelow", 6)
stub.advance(1)
emit(snap())
-- 0: your level and up only.
Polestar.Set("free.zoneBelow", 0)
stub.advance(1)
emit(snap())
-- Level 21: the level 25 quest is in reach.
Polestar.Set("free.zoneBelow", 5)
w.setLevel(21)
stub.advance(1)
emit(snap())`, { lists: ['window'], log: [7014, 7015, 7024, 7025] });
	assert.deepEqual(guided(at20.steps).sort(), ['Level 15', 'Level 24'], 'both ends of the window are in');
	assert.deepEqual(lastOnes(at20.steps, 2).sort(), ['Level 14', 'Level 25'], 'the ones outside are last');
	assert.ok(at20.steps.slice(-2).every((s) => s.skipped), 'and are not the arrow');
	assert.ok(['Level 15', 'Level 24'].includes(at20.live), at20.live);
	assert.equal(at20.skip, false, 'a quest listed last for its level is not a skip the player made: it is not kept');
	assert.deepEqual(guided(low.steps).sort(), ['Level 14', 'Level 15', 'Level 24'], 'the setting: 6 levels below takes in level 14');
	assert.deepEqual(guided(none.steps), ['Level 24'], '0: nothing below the player; level 15 is out, level 24 still in');
	assert.deepEqual(guided(up.steps).sort(), ['Level 24', 'Level 25'], 'a level up: level 25 is in reach, level 15 is below 21 - 5, with no skip to undo');
	assert.equal(up.skip, false);
});

test('0 to 10 are the settings, and a quest 3 or 4 levels above is not ranked after the rest', () => {
	const [zone, balanced, ten] = [
		run('emit(titles())', { lists: ['window'], log: [7021, 7023] })[0],
		run('emit(titles())', { lists: ['window'], log: [7021, 7023], rule: 'balanced' })[0],
		run(`Polestar.Set("free.zoneBelow", 10)
stub.advance(1)
emit({ titles = titles() })`, { lists: ['window'], log: [7014, 7015], level: 24 })[0],
	];
	// Level 23, 3 above, is the same pay and much nearer: first here. Balanced puts a quest 3 levels above after the rest.
	assert.deepEqual(zone, ['Level 23', 'Level 21']);
	assert.deepEqual(balanced, ['Level 21', 'Level 23']);
	assert.deepEqual(ten.titles.slice().sort(), ['Level 14', 'Level 15'], 'with 10 levels below, level 14 and 15 at level 24 are both in');
});

test('the stops of the player\'s zone come first, Balanced ranks within each part', () => {
	const [here, inZone, balanced, other] = [
		...run(`${ROWS}
emit(titles())
-- Wolf Cull pays 20 times a quest here, so Balanced does not rank it last. The player in its zone, it is first
-- and the rest follow.
w.moveTo(9002, 70, 59)
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(1)
emit(titles())`),
		run('emit(titles())', { rule: 'balanced' })[0],
		run('emit(titles())', { log: [7001, 7002, 7003] })[0],
	];
	assert.equal(here.at(-1), 'Wolf Cull', `the other zone's quest last: ${here}`);
	assert.deepEqual(here.slice(0, 3), other, 'the quests here in Balanced\'s order');
	assert.equal(inZone[0], 'Wolf Cull', 'in its own zone it is first');
	assert.equal(inZone.length, 4);
	assert.notEqual(balanced.at(-1), 'Wolf Cull', `Balanced alone does not leave it last: ${balanced}`);
});

test('a quest the player could pick up here is a stop at its giver; none above or below the window, none for later or elsewhere', () => {
	const [out, theirs] = run(`${ROWS}
local function offered() local o = {} for _, r in ipairs(rows()) do if r.pickup then o[#o + 1] = r.title end end table.sort(o) return o end
emit({ offered = offered(), rows = rows(), guided = steps() })
-- Merrow Fields: its own giver's quest, not Hale's.
w.moveTo(9002, 60, 41)
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(1)
emit({ offered = offered() })`, { lists: ['log', 'given'], log: [7001, 7002, 7003] });
	assert.deepEqual(out.offered, ['Gnoll Ears', 'Hale Level 15', 'Hale Level 24'],
		'level 14 below the window, level 25 above, the follow-up of a quest not done, and the other zone\'s quest are not offered');
	assert.deepEqual(theirs.offered, ["Merrow's Errand"]);
});

test('a pickup waits for its prerequisite, is a log quest once accepted, and an accepted quest is not offered again', () => {
	const [before, handed, taken] = run(`${ROWS}
local function offered() local o = {} for _, r in ipairs(rows()) do if r.pickup then o[#o + 1] = r.title end end table.sort(o) return o end
emit(offered())
w.finish(7001)
w.turnIn(7001)
stub.advance(1)
emit(offered())
w.accept(7330, { { text = "Mob: 0/4", required = 4 } }, "Hale Follow-up")
stub.advance(1)
local o = offered()
local inLog
for _, r in ipairs(rows()) do if r.quest == 7330 then inLog = not r.pickup end end
emit({ offered = o, inLog = inLog })`, { lists: ['log', 'given'], log: [7001, 7002, 7003] });
	assert.ok(!before.includes('Hale Follow-up'));
	assert.ok(handed.includes('Hale Follow-up'), `its prerequisite handed in: ${handed}`);
	assert.ok(!taken.offered.includes('Hale Follow-up'));
	assert.equal(taken.inLog, true, 'a log quest like any other');
});

test('the first stop stays through walking, other quests\' progress and a quest accepted, where Balanced moves on', () => {
	const script = `
emit({ first = steps()[1].title, live = live(), lock = lock() and lock().quest })
-- To the boars, the far side of the zone from the gnolls.
w.moveTo(9001, 20, 50)
replan()
emit({ first = steps()[1].title, live = live() })
-- Progress on another quest: some, then all of it, ready to hand in.
w.progress(7002, 1, 2)
replan()
w.finish(7002)
replan()
emit({ first = steps()[1].title, live = live() })
-- A quest that pays a lot, accepted at the player's feet.
w.accept(7004, { { text = "Rat: 0/4", required = 4 } }, "Rat Problem")
stub.advance(1)
replan()
emit({ first = steps()[1].title, live = live(), has = titles() })`;
	const [start, walked, progress, accepted] = run(script, { lists: ['log'] });
	assert.equal(start.first, 'Gnoll Trouble');
	assert.equal(start.lock, 7001);
	assert.equal(walked.first, 'Gnoll Trouble', 'walked away from it');
	assert.equal(walked.live, 'Gnoll Trouble');
	assert.equal(progress.first, 'Gnoll Trouble');
	assert.equal(accepted.first, 'Gnoll Trouble');
	assert.equal(accepted.live, 'Gnoll Trouble');
	assert.ok(accepted.has.includes('Rat Problem'));
	const [, moved] = run(script, { lists: ['log'], rule: 'balanced' });
	assert.notEqual(moved.first, 'Gnoll Trouble', 'the lock is what holds it: Balanced alone moves on at the boars');
});

// The first quest is Gnoll Trouble, the player is at the boars (Boar Hunt the best by far, were the first not locked).
const AT_BOARS = `w.moveTo(9001, 20, 50)
replan()
local was = steps()
assert(was[1].title == "Gnoll Trouble")`;

test('the lock lets go when the quest\'s objectives are done', () => {
	const [o] = run(`${AT_BOARS}
w.finish(7001)
replan()
emit({ first = steps()[1].title, lock = lock() })`);
	assert.equal(o.first, 'Boar Hunt');
	assert.deepEqual([o.lock.quest, o.lock.state], [7002, 'w']);
});

test('the lock lets go when the player changes zone', () => {
	const [o] = run(`${AT_BOARS}
w.moveTo(9002, 60, 60)
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(1)
emit({ first = steps()[1].title, lock = lock() })`);
	assert.equal(o.first, 'Wolf Cull');
	assert.deepEqual([o.lock.quest, o.lock.zone], [7201, 9002]);
});

test('the lock lets go when the player levels up', () => {
	const [o] = run(`${AT_BOARS}
w.setLevel(21)
stub.advance(1)
emit({ first = steps()[1].title, lock = lock() })`);
	assert.equal(o.first, 'Boar Hunt');
	assert.equal(o.lock.level, 21);
});

test('a skip or a leave-out moves the arrow to the next stop, and the undo gives it back', () => {
	const [o] = run(`${AT_BOARS}
local second = was[2].title
E.Skip()
stub.advance(1)
local afterSkip = live()
replan()
local skipped = { first = steps()[1].title, live = live(), steps = steps() }
-- The skip's Undo: Gnoll Trouble is the arrow again.
local at
for i, s in ipairs(steps()) do if s.title == "Gnoll Trouble" then at = i end end
E.Unskip(at)
replan()
local undone = { first = steps()[1].title, live = live() }
F.LeaveOut(7001, true)
stub.advance(1)
local left = { first = steps()[1].title, live = live(), titles = titles() }
F.LeaveOut(7001, false)
replan()
emit({ second = second, afterSkip = afterSkip, skipped = skipped, undone = undone, left = left, back = steps()[1].title })`);
	assert.equal(o.afterSkip, o.second, 'the Engine takes the arrow to the next stop');
	assert.equal(o.skipped.first, o.second, 'and the next plan keeps it there');
	assert.equal(o.skipped.live, o.second);
	assert.deepEqual(o.skipped.steps.at(-1), { title: 'Gnoll Trouble', skipped: true, accept: false });
	assert.equal(o.undone.first, 'Gnoll Trouble');
	assert.equal(o.undone.live, 'Gnoll Trouble');
	assert.equal(o.left.first, o.second, 'left out: the same next stop');
	assert.ok(!o.left.titles.includes('Gnoll Trouble'));
	assert.equal(o.back, 'Gnoll Trouble', 'brought back: first again');
});

test('a pinned quest goes first over the lock, which waits under it', () => {
	const [o] = run(`${AT_BOARS}
F.Pin(7003, true)
stub.advance(1)
local pinned = { first = steps()[1].title, live = live(), lock = lock().quest, second = steps()[2].title }
F.Pin(7003, false)
stub.advance(1)
emit({ pinned = pinned, first = steps()[1].title, lock = lock().quest })`);
	assert.equal(o.pinned.first, 'Lurkers in the Marsh');
	assert.equal(o.pinned.live, 'Lurkers in the Marsh');
	assert.equal(o.pinned.lock, 7001, 'the lock is the quest it was');
	assert.equal(o.pinned.second, 'Gnoll Trouble');
	assert.equal(o.first, 'Gnoll Trouble');
	assert.equal(o.lock, 7001);
});

test('a pickup stop is locked too, through a walk, until it is accepted', () => {
	const [o] = run(`${ROWS}
local first = lock()
local stopFirst = steps()[1]
w.moveTo(9001, 20, 50)
replan()
local walked = lock()
w.accept(first.quest, { { text = "Mob: 0/4", required = 4 } }, "Taken")
stub.advance(1)
replan()
emit({ first = first, walked = walked, after = lock(), accept = stopFirst.accept })`, { lists: ['log', 'given'], log: [7002, 7003] });
	assert.equal(o.first.state, 'p');
	assert.equal(o.walked.quest, o.first.quest, 'held at the boars');
	assert.equal(o.walked.state, 'p');
	assert.ok(o.after.quest !== o.first.quest || o.after.state !== 'p', 'taken: the lock is the stop it was no more');
});
