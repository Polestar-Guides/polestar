'use strict';
// A quest is done once a later quest of its chain is in the log (Own.chainPast). Which later
// quests count depends on the character's faction (QuestDB.IsEligible), so a faction chosen
// after login (a neutral start's NEUTRAL_FACTION_SELECT_RESULT) must drop what chainPast read
// with the old faction, not only the list of later quests (Own.laterOf).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide, statuses } = require('./helpers/play-guide');

test('a faction chosen after login lets a follow-up of the new faction prove its lead-in done', () => {
	const [before, after] = playGuide(
		['step Lead-in', '  accept 783', 'step Then', '  task "Go on"'],
		`local F = { PRE = 1, PRE_ALL = 2, DONE_BY = 3 }
		local Q = { F = F }
		Polestar.QuestDB = Q
		Q.Each = function(v) return ipairs(v or {}) end
		Q.PlayerContext = function(_, ctx) return ctx or {} end
		local elig = { [783] = true, [33] = false }
		local recs = { [783] = {}, [33] = { [Q.F.PRE_ALL] = { 783 } } }
		local ids = { 783, 33 }
		Q.IsLoaded = function() return true end
		Q.QuestIds = function() return ids end
		Q.QuestRecord = function(id) return recs[id] end
		Q.IsEligible = function(r) return elig[r == recs[33] and 33 or 783] end
		Q.FollowUps = function(id) if id == 783 then return { 33 } end end
		w.accept(33, {})
		snap()
		elig[33] = true
		Polestar.Fire("PLAYER_FACTION_CHANGED")
		snap()`,
	);
	assert.notEqual(statuses(before, 1)[0], 'done', 'the follow-up is not for this faction yet: it proves nothing');
	assert.equal(statuses(after, 1)[0], 'done', 'the follow-up of the chosen faction in the log proves the lead-in done');
	assert.equal(after.live, 2);
});

test('a faction chosen after login makes another race\'s starting zone of that side read as one', () => {
	// Guides.OtherStart needs the guide's side to be the character's: a neutral character's answer
	// (no) must not stay cached by race and class once they pick the guide's side.
	const [neutral, picked] = playGuide(
		['race Dwarf', 'step Start', '  task "Go on"'],
		`local id = E.GetGuide and E.GetGuide() and E.GetGuide().id or "forever/test/main"
		emit({ away = E.AwayStart(id) ~= nil })
		w.faction = "Alliance"
		Polestar.Fire("PLAYER_FACTION_CHANGED")
		stub.advance(0.5)
		emit({ away = E.AwayStart(id) ~= nil })`,
		'w.faction = "Neutral"',
	);
	assert.equal(neutral.away, false, 'no side yet: no starting zone of a side is another race\'s');
	assert.equal(picked.away, true, 'on the Alliance side, the Dwarf starting zone is another race\'s, not reached yet');
});
