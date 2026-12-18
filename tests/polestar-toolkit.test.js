'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const {TEST_PACK}=require('./helpers/packs');
test('all three panels register and native guide remains unskipped after Resume and Return',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua','stub_packs.lua'],script:`
${TEST_PACK}
local ns=Polestar
local w=stub.world
w.setLevel(20)
w.addMap(1429, {name="Elwynn Forest",c=0,left=1500,right=-1500,top=500,bottom=-1500})
w.moveTo(1429,48,42)
ns.Set("behavior.suggestFrom","test")
assert(ns.RegisterGuide({id="test/rejoin",pack="test",title="Rejoin fixture",minLevel=1,maxLevel=60,steps={
 {title="Earlier open quest",goals={{t="accept",quest=9801,title="Earlier quest"}}},
 {title="Review the route",goals={{t="note",text="Later"}}},
 {title="Held quest",goals={{t="turnin",quest=9802,title="Held quest"}}},
}}))
w.accept(9802,{1})
stub.login()
stub.advance(.5)
local E=ns.Engine
assert(E.SetGuide("test/rejoin"),"set the guide")
stub.advance(.5)
assert(E.GetStepIndex()==1, "starting step "..tostring(E.GetStepIndex()))
local registered={}
for _,section in ipairs(ns.UI.Picker.Sections()) do registered[section.key]=true end
assert(registered.ResumeFromHere and registered.ClassCoach and registered.SessionPlanner, "panels registered")
local before=#w.calls
SlashCmdList.POLESTAR("resumefromhere")
local ui=ns.UI.ResumeFromHere
assert(ui.Preview and ui.Preview.target==3, "preview target "..tostring(ui.Preview and ui.Preview.target).." (held "..tostring(ns.Compat.IsOnQuest(9802))..")")
assert(E.GetStepIndex()==1 and not E.GetStepView(1,true).skipped,"pre or undo "..tostring(E.GetStepIndex()))
ui.Go:Click()
assert(E.GetStepIndex()==3 and not E.GetStepView(1,true).skipped,"target after click "..tostring(E.GetStepIndex()))
ui.Return:Click()
assert(E.GetStepIndex()==1 and not E.GetStepView(1,true).skipped,"pre or undo "..tostring(E.GetStepIndex()))
assert(#w.calls==before,"no player actions")
emit({step=E.GetStepIndex(),panels=registered.ResumeFromHere and registered.ClassCoach and registered.SessionPlanner})
`}).emitted;
 assert.deepEqual(r,{step:1,panels:true});
});
