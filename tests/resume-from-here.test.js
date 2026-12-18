'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
test('open slash preview, decline stale jump and return after explicitly rejoining',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua','stub_ui.lua'],script:`
uistub.install(); stub.login()
local ns=Polestar; local C=ns.Compat; local E=ns.Engine
local step, level=1, 20
local guide={id="resume-test",steps={{},{},{},{},{}}}
local views={
 {title="Old task",goals={{quest=81,t="accept",status="active"}}},
 {title="Already complete",goals={{quest=82,t="turnin",status="done"}}},
 {title="Unmet",goals={{quest=83,t="accept",status="pending",unavailable="pre"}}},
 {title="In your log",goals={{quest=84,t="collect",status="active"},{quest=85,t="turnin",status="active"}}},
 {title="Too high",goals={{quest=86,t="accept",status="active",waitsLevel=25}}},
}
C.GetPlayerLevel=function() return level end
C.IsQuestCompleted=function(q) return q==82 end
C.IsQuestFailed=function() return false end
C.IsOnQuest=function(q) return q==84 or q==85 end
ns.QuestDB.IsAvailable=function(q) return q==81 end
E.GetGuide=function() return guide end
E.GetStepIndex=function() return step end
E.GetStepView=function(i) return views[i] end
E.StepNumber=function(i) return i end
E.StepGate=function() return nil end
E.LookAt=function(i) step=i end
SlashCmdList.POLESTAR("resumefromhere")
local ui=ns.UI.ResumeFromHere
assert(ns.UI.Picker.Section()=="ResumeFromHere")
assert(step==1 and ui.Preview.target==4 and ui.Preview.open==1 and ui.Preview.unconfirmed==1 and ui.Preview.done==1)
level=21
ui.Go:Click()
assert(step==1)
ui.Go:Click()
assert(step==4 and ui.Return:IsShown())
ui.Return:Click()
emit({step=step,preview=ui.Preview.target,rollback=ui.Return:IsShown()})
`}).emitted;
 assert.deepEqual(r,{step:1,preview:4,rollback:false});
});
