'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const opts={addons:['Polestar'],stubs:['stub_world.lua','stub_ui.lua','stub_gear.lua']};
const setup=`
uistub.install();stub.login()
local ns=Polestar
local C,Q,E,N=ns.Compat,ns.QuestDB,ns.Engine,ns.Nav
local links, trips, finished={},0,{}
C.GetPlayerMapPosition=function() return 1436,50,50 end
C.GetUnitZone=function() return 1436 end
C.GetPlayerWorldPosition=function() return 0,5000,5000 end
C.MapToWorld=function(map,x,y) return map == 1436 and 0 or 1,x*100,y*100 end
C.GetQuestTitle=function(id) return "Quest "..id end
C.IsOnQuest=function(id) return id<=20 end
C.IsQuestCompleted=function(id) return finished[id] or id==4 end
C.IsQuestFailed=function(id) return id==5 end
C.IsQuestReadyForTurnIn=function(id) return id<=5 end
C.GetQuestObjectives=function() return {{finished=false},{finished=false}} end
Q.IsAvailable=function(id) return id==23 or id==24 end
local function at(x,q,layer,map)
 return {map=map or 1436,x=x,y=50,kind=layer,refs=type(q)=="table" and q or {{q=q}}}
end
Q.GetMarkers=function(map,kind)
 if map~=1436 then return {} end
 if kind=="turnin" then return {at(60,1,kind),at(53,2,kind),at(69,3,kind),at(51,4,kind),at(51,5,kind),at(51,6,kind,1438)} end
 if kind=="objectives" then return {at(68,7,kind),at(72,7,kind),at(58,8,kind),at(69,9,kind),at(72,10,kind),at(95,11,kind)} end
 if kind=="available" then return {at(69,{22,23},kind),at(71,{24},kind)} end
 return {}
end
ns.QoL.Spells.TrainerPlan=function() return {buy={{id=1}},shortNow=0} end
E.IsClassTrainer=function(id) return id==839 end
E.NearestClassTrainer=function() return {npc=839,npcName="Class NPC",map=1436,x=67,y=50} end
N.SetTarget=function(map,x,y,name) links[#links+1]={map,x,y,name}; return {} end
N.StartTrip=function() trips=trips+1 end
local S=ns.UI.SessionPlanner
local function ids(p)
 local out={}
 for _, s in ipairs(p.steps) do out[#out+1]=s.quest or s.kind end
 return out
end
`;
test('actual slash opens planner, 20-minute turns-in-first route extends at 45/90, directions stay opt-in',()=>{
 const [r]=runAddon({...opts,script:setup+`
 SlashCmdList.POLESTAR("session 20")
 assert(ns.UI.Picker.Section()=="SessionPlanner")
 assert(S.plan.minutes==20 and S.plan.used<=20 and #S.plan.steps==4)
 assert(S.plan.steps[1].quest==2)
 local short=ids(S.plan)
 assert(#links==0 and trips==0)
 S.Rows[1].go:Click()
 assert(#links==1 and links[1][4]=="Quest 2")
 S.Rows[4].go:Click()
 assert(#links==2 and trips==1)
 S.Controls[45]:Click()
 assert(S.plan.minutes==45 and S.plan.used<=45 and #S.plan.steps>4)
 local medium=ids(S.plan)
 S.Controls[90]:Click()
 assert(S.plan.minutes==90 and S.plan.used<=90 and #S.plan.steps>#medium)
 assert(#links==2 and trips==1)
 emit({short=short,medium=medium,long=ids(S.plan),links=#links,trips=trips})
 `}).emitted;
 assert.deepEqual(r.short,[2,1,3,'trainer']);
 assert.ok(r.medium.length>r.short.length);
 assert.ok(r.long.length>r.medium.length);
 assert.ok(r.long.includes(23));
 for(const rejected of [4,5,6,22]) assert.ok(!r.long.includes(rejected));
 assert.equal(new Set(r.long).size,r.long.length);
 assert.equal(r.links,2);assert.equal(r.trips,1);
});
test('route revalidates a completed quest and reports combat and unknown position safely',()=>{
 const [r]=runAddon({...opts,script:setup+`
 SlashCmdList.POLESTAR("session")
 local held=S.plan.steps[1]
 finished[held.quest]=true
 assert(not S.Directions(held) and #links==0)
 stub.fire("QUEST_LOG_UPDATE");stub.advance(0.4)
 assert(S.plan.steps[1].quest~=held.quest)
 local nextQuest=S.plan.steps[1].quest
 C.InCombat=function() return true end
 assert(not S.Directions(S.plan.steps[1]))
 local combat=S.Make(20)
 C.InCombat=function() return false end
 C.GetPlayerWorldPosition=function() return nil end
 emit({nextQuest=nextQuest,combat=combat.reason,where=S.Make(20).reason,routes=#links})
 `}).emitted;
 assert.deepEqual(r,{nextQuest:1,combat:'combat',where:'location',routes:0});
});
