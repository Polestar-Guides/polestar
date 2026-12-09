'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { ADDONS, runAddon } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');

test('a rejoin keeps working in the frame after a nested yield', () => {
	const files = navFiles(path.join(ADDONS, 'Polestar_Nav'));
	files.push(path.join(__dirname, 'lua/rejoin_ground.lua'));
	const { emitted: [progress] } = runAddon({
		stubs: ['stub_nav.lua', 'stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files }, { name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		before: 'require("rejoin_walk").setup("surface")',
		login: true,
		script: `
local P = Polestar_NavEngine
local clock, resume = P.clock, coroutine.resume
local active, interrupted, after
-- Inject the frame boundary independently of the rejoin's own slice timer.
P.clock = function()
	if not interrupted and active and (active.rejoinWork or 0) >= 100 then
		interrupted = active
		coroutine.yield("next-frame")
	end
	return clock()
end
coroutine.resume = function(co, job, ...)
	local measure = interrupted and interrupted == job and after == nil
	local before = measure and job.rejoinWork
	active = job.rejoin and job
	local ok, points, cost = resume(co, job, ...)
	active = nil
	if measure then after = job.rejoinWork - before end
	return ok, points, cost
end
require("rejoin_walk").run("surface")
assert(after ~= nil, "recovery did not resume")
emit(after)`,
	});
	assert.ok(progress > 1, `fresh frame only advanced ${progress} operations`);
});
