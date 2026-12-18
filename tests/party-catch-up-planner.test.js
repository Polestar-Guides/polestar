'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const run=script=>runAddon({addons:[{name:'Polestar',files:['Core/Init.lua','Quests/CatchUp.lua']}],script:`
local C=Polestar.PartyCatchUp
local quests,states={},{}
local function q(id,record,state) quests[id]=record or {}; states[id]=state or "unstarted" end
local env={record=function(id)return quests[id] end,state=function(id)return states[id] end,
	allowed=function(_,r)return not r.blocked,r.blocked end}
local function plan(rows)
	local p=C.Plan(rows,env)
	local a={}
	for i,v in ipairs(p.actions) do a[i]=v.id..":"..v.stage end
	emit(table.concat(a,","))
	local b={}
	for i,v in ipairs(p.blocked) do b[i]=v.id..":"..v.reason..":"..v.at end
	emit(table.concat(b,","))
	emit(p.ready)
end
${script}
`}).emitted;

test('a buddy gets missing prerequisites in order and keeps progress already earned',()=>{
	assert.deepEqual(run(`
q(1,{}, "done")
q(2,{}, "ready")
q(3,{preAll={1,2}}, "active")
q(4,{preAll={2,3}})
plan({{id=1,stage=3},{id=4,stage=3}})
`),['2:3,3:2,3:3,4:1,4:2,4:3','',false]);
});

test('an accept-only step does not force a later turn-in',()=>{
	assert.deepEqual(run(`
q(1)
local g={steps={{goals={{t="accept",quest=1}}},{goals={{t="turnin",quest=1}}}}}
plan(C.Scope(g,2))
`),['1:1','',false]);
});

test('OR prerequisites select the shorter eligible chain; rejected roots leave no work behind',()=>{
	assert.deepEqual(run(`
q(1,{blocked="class"})
q(2,{preAll={5}})
q(3,{}, "ready")
q(4,{pre={1,2,3}})
q(5)
q(6,{preAll={5,1}})
plan({{id=6,stage=3},{id=4,stage=2}})
`),['3:3,4:1,4:2','6:class:1',false]);
});

test('cycles, unknown quests, and mutually exclusive choices block instead of being skipped',()=>{
	assert.deepEqual(run(`
q(1,{preAll={2}})
q(2,{preAll={1}})
q(3,{excl={4}})
q(4,{}, "done")
plan({{id=1,stage=3},{id=3,stage=3},{id=9,stage=3}})
`),['','1:prerequisite cycle:1,3:exclusive quest:4,9:unknown quest state:9',false]);
});

test('already caught up produces no work or blockers',()=>{
	assert.deepEqual(run(`q(1,{},"done"); plan({{id=1,stage=3}})`),['','',true]);
});


test('a long guide budgets only unfinished quests before the shared step',()=>{
	assert.deepEqual(run(`
local g={steps={}}
for i=1,70 do
 q(i,{}, "done")
 g.steps[i]={goals={{t="turnin",quest=i}}}
end
q(71,{}, "active")
q(72,{}, "ready")
g.steps[71]={goals={{t="accept",quest=71},{t="complete",quest=72}}}
g.steps[72]={goals={{t="turnin",quest=72}}}
g.steps[73]={goals={}}
local rows,err=C.Scope(g,73,nil,env.state)
assert(rows,err)
emit(#rows)
plan(rows)
`),[1,'72:3','',false]);
});


test('review: an active quest interaction before the anchor remains required work',()=>{
	assert.deepEqual(run(`
q(1,{},"active")
local g={steps={{goals={{t="accept",quest=1}}},{goals={{t="interact",quest=1,oi=1}}},{goals={}}}}
plan(C.Scope(g,3,nil,env.state))
`),['1:2','',false]);
});

test('review: a direct hand-in needs its prerequisites but no pickup or objectives of its own',()=>{
	assert.deepEqual(run(`
q(1,{preAll={2}})
q(2)
local g={steps={{goals={{t="turnin",quest=1,direct=true}}},{goals={}}}}
local scope=C.Scope(g,2,nil,env.state)
emit(scope[1].direct==true)
plan(scope)
`),[true,'2:1,2:2,2:3,1:3','',false]);
});
