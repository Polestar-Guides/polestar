'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const {TEST_PACK}=require('./helpers/packs');
test('Catch-up previews an installed guide against live quest progress and opens only after confirmation',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua','stub_packs.lua'],script:`
${TEST_PACK}
local ns=Polestar
local C,E,G=ns.Compat,ns.Engine,ns.Guides
local w=stub.world
w.setLevel(24)
w.addMap(1429, {name="Elwynn Forest",c=0,left=1500,right=-1500,top=500,bottom=-1500})
w.moveTo(1429,48,42)
ns.Set("behavior.suggestFrom","test")
local function route(id, faction, lo, hi, q)
 assert(ns.RegisterGuide({id="test/"..id,pack="test",title=id,category="Leveling",faction=faction,minLevel=lo,maxLevel=hi,steps={
  {title="Earlier quest",goals={{t="turnin",quest=9801,title="Earlier quest"}}},
  {title="Take quest",goals={{t="accept",quest=q,title="Take quest"}}},
  {title="Work on held quest",goals={{t="kill",quest=q,oi=1,count=3,target="Wolf"}}},
  {title="Report back",goals={{t="turnin",quest=q,title="Held quest"}}},
 }}))
end
route("first","Alliance",20,30,9850)
route("better","Alliance",20,27,9802)
route("wrong-side","Horde",20,27,9802)
route("too-young","Alliance",1,10,9802)
w.complete({9801})
w.accept(9802,{3})
stub.login(); stub.advance(.7)
while E.GetGuide() do E.CloseTab(1,true) end
local before = #w.calls
SlashCmdList.POLESTAR("catchup");stub.advance(.1)
assert(ns.UI.Picker.Section()=="ResumeFromHere")
local R=ns.UI.ResumeFromHere
local p=assert(R.StartPreview,"preview missing")
assert(p.id=="test/better" and p.level==24 and p.held==1 and p.completed==1 and p.step==3,p.id..":"..tostring(p.step))
assert(E.GetGuide()==nil)
local level=C.GetPlayerInfo
C.GetPlayerInfo=function() local p=level();p.level=25;return p end
R.StartGuide:Click()
assert(E.GetGuide()==nil,"stale preview opened a guide")
C.GetPlayerInfo=level
R.Refresh:Click()
R.StartGuide:Click()
stub.advance(.2)
assert(E.GetGuide().id=="test/better")
assert(E.GetStepIndex()==3,"opened at "..tostring(E.GetStepIndex()))
assert(not E.GetStepView(1,true).skipped and not E.GetStepView(2,true).skipped)
assert(#w.calls==before and C.IsOnQuest(9802) and C.IsQuestCompleted(9801))
local result={guide=E.GetGuide().id,step=E.GetStepIndex(),sameQuest=C.IsOnQuest(9802)}
w.turnIn(9802)
stub.advance(.4)
local fallback=assert(R.ProposeStart())
assert(fallback.id=="test/first" and fallback.step==nil, "completed guide must not be suggested again")
result.fallback=fallback.id
emit(result)
`}).emitted;
 assert.deepEqual(r,{guide:'test/better',step:3,sameQuest:true,fallback:'test/first'});
});
