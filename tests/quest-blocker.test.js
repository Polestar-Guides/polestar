'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const {TEST_PACK}=require('./helpers/packs');

test('actual slash opens Quest Blocker; missing objective points to earlier guide step without changing tabs, quest log, or skip state',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua','stub_packs.lua'],script:`
${TEST_PACK}
local ns=Polestar
local E=ns.Engine
local w=stub.world
w.setLevel(24)
w.addMap(1429,{name="Elwynn Forest",c=0,left=1500,right=-1500,top=500,bottom=-1500})
w.moveTo(1429,48,42)
assert(ns.RegisterGuide({id="test/blocker",pack="test",title="Blocker example",category="Leveling",faction="Alliance",minLevel=20,maxLevel=30,steps={
 {title="Wolf hunt",goals={{t="kill",quest=9802,oi=1,count=3,target="Wolf"}}},
 {title="Report back",goals={{t="turnin",quest=9802,title="Held quest"}}},
}}))
w.accept(9802,{3},"Held quest")
stub.login();stub.advance(.5)
assert(E.SetGuide("test/blocker"))
E.LookAt(2)
assert(E.GetStepIndex()==2)
local before=#w.calls
local tabs=#E.GetTabs()
SlashCmdList.POLESTAR("blocker")
stub.advance(.4)
local B=ns.UI.QuestBlocker
assert(ns.UI.Picker.Section()=="QuestBlocker")
local row=assert(B.Result.rows[1])
assert(row.kind=="objectives",row.kind)
assert(row.nextStep:find("step 1",1,true),row.nextStep)
B.Refresh:Click()
assert(E.GetStepIndex()==2 and #E.GetTabs()==tabs and E.GetGuide().id=="test/blocker")
assert(not E.GetStepView(1,true).skipped and not E.GetStepView(2,true).skipped)
assert(#w.calls==before and ns.Compat.IsOnQuest(9802))
local menu
local show=ns.Widgets.ShowMenu
ns.Widgets.ShowMenu=function(_,items) menu=items end
ns.UI.GuideFrame.OpenMenu(CreateFrame("Button",nil,UIParent))
ns.Widgets.ShowMenu=show
local found=0
for _, item in ipairs(menu or {}) do
 if item.text=="Quest Blocker" then
  found=found+1
  item.onClick()
  assert(ns.UI.Picker.Section()=="QuestBlocker")
 end
end
assert(found==1,"Quest Blocker should appear once in the guide menu")
emit({kind=row.kind,menu=found,step=E.GetStepIndex()})
`}).emitted;
 assert.deepEqual(r,{kind:'objectives',menu:1,step:2});
});

test('availability reasons preserve all/any semantics, ready prerequisite lookup and unknown states',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua'],login:true,script:`
local ns=Polestar
local E,C,Q=ns.Engine,ns.Compat,ns.QuestDB
local B=ns.UI.QuestBlocker
local done,on,ready,failed={},{},{},{}
local level=19
C.GetPlayerInfo=function() return {level=level,faction="Alliance",class="WARLOCK",race="Human"} end
C.IsQuestCompleted=function(i) return done[i]==true end
C.IsOnQuest=function(i) return on[i]==true end
C.IsQuestReadyForTurnIn=function(i) return ready[i]==true end
C.IsQuestFailed=function(i) return failed[i]==true end
C.GetQuestTitle=function() end
Q.IsLoaded=function() return true end
Q.GetQuestTitle=function(i) return ({[10]="Wanted quest",[11]="First chain",[12]="Alternate A",[13]="Alternate B",[14]="Rival chain"})[i] end
Q.GetQuest=function(i) if i==10 then return {minLevel=20,preAll={11},pre={12,13},excl={14}} end end
Q.CheckAvailable=function(i,ctx,isDone,isOn,opts)
 assert(opts.lowLevel and i==10 and ctx.level>=20)
 if not isDone(11) or not (isDone(12) or isDone(13)) then return false,"prerequisite" end
 if isDone(14) or isOn(14) then return false,"exclusive" end
 return true
end
local g={t="accept",quest=10,status="active"}
local v={title="Read the log",goals={g}}
local current={title="Route",steps={{goals={g}}}}
E.GetGuide=function() return current end
E.GetStepIndex=function() return 1 end
E.StepNumber=function() return 1 end
E.StepGate=function() end
E.GetStepView=function() return v end
local function row(k)
 local p=B.Inspect()
 assert(#p.rows==1 and p.rows[1].kind==k,k..":"..tostring(p.rows[1] and p.rows[1].kind))
 return p.rows[1]
end
assert(row("level").why:find("20",1,true))
level=20; on[13]=true; ready[13]=true
local b=row("prerequisite")
assert(b.quest==13 and b.nextStep:find("Finish all of: First chain",1,true) and b.nextStep:find("Finish any one of: Alternate A, Alternate B",1,true),b.nextStep)
SlashCmdList.POLESTAR("blocker")
assert(B.DetailQuest==13)
local UI=ns.UI
local lookup
UI.ShowLookup=function(opts) lookup=opts end
B.Lookup:Click()
assert(lookup and lookup.kind=="quest" and lookup.id==13)
done[12]=true
local only=row("prerequisite")
assert(only.quest==11 and not only.nextStep:find("Alternate",1,true))
done[11]=true; on[14]=true
assert(row("exclusive").nextStep:find("Rival chain",1,true))
on[14]=false; row("giver")
done[10]=true; row("done")
done[10]=false; on[10]=true; row("active")
ready[10]=true; row("ready")
failed[10]=true; row("failed")
failed[10]=false; on[10]=false; ready[10]=false
g.quest=99; assert(not row("unknown").quest)
g.t="turnin"; row("missing")
g.optional=true; assert(#B.Inspect().rows==0);g.optional=false
E.StepGate=function() return 1 end
v.why="Missing key item"
assert(row("condition").why=="Missing key item")
E.StepGate=function() end
v.skipped=true; row("skipped")
v.skipped=false
C.InCombat=function() return true end
assert(B.Inspect().message:find("combat",1,true))
emit(true)
`}).emitted;
 assert.equal(r,true);
});

test('closed hub does not rerender; visible panel refreshes on quest log updates and respects unavailable quest data',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua'],login:true,script:`
local ns=Polestar
local E,Q,C,B=ns.Engine,ns.QuestDB,ns.Compat,ns.UI.QuestBlocker
local g={t="accept",quest=98,status="active"}
local guide={steps={{goals={g}}}}
E.GetGuide=function() return guide end
E.GetStepIndex=function() return 1 end
E.StepNumber=function() return 1 end
E.StepGate=function() end
E.GetStepView=function() return {title="Wait here",goals={g}} end
Q.IsLoaded=function() return false end
Q.Load=function() return nil,"off" end
Q.GetQuest=function() end
C.IsQuestCompleted=function() return false end
SlashCmdList.POLESTAR("blocker")
assert(B.Result.note:find("is off",1,true))
assert(B.Result.rows[1].kind=="unknown")
C.IsQuestCompleted=function() return true end
stub.fire("QUEST_LOG_UPDATE");stub.advance(.5)
assert(B.Result.rows[1].kind=="done")
ns.UI.ShowLookup()
C.IsQuestCompleted=function() return false end
stub.fire("QUEST_LOG_UPDATE");stub.advance(.5)
assert(B.Result.rows[1].kind=="done")
emit(true)
`}).emitted;
 assert.equal(r,true);
});

test('packaged Forever QuestDB supplies a real unlock and updates to no known blocker after its prerequisite is turned in',{skip: !require('node:fs').existsSync(require('node:path').join(process.env.POLESTAR_ADDON_DIR || require('node:path').resolve(__dirname,'../addon'), 'Polestar_QuestDB/Quests.lua'))},()=>{
 const [r]=runAddon({addons:['Polestar','Polestar_QuestDB'],stubs:['stub_world.lua'],login:true,script:`
local ns=Polestar
local E,Q=ns.Engine,ns.QuestDB
stub.world.setLevel(8)
stub.advance(.4)
local goals={{t="accept",quest=76,status="active"}}
local guide={title="Elwynn",steps={{goals=goals}}}
E.GetGuide=function() return guide end
E.GetStepIndex=function() return 1 end
E.StepNumber=function() return 1 end
E.GetStepView=function() return {title="Jasperlode",goals=goals} end
E.StepGate=function() end
local B=ns.UI.QuestBlocker
SlashCmdList.POLESTAR("blocker")
local row=B.Result.rows[1]
assert(Q.IsLoaded() and row.label=="The Jasperlode Mine")
assert(row.kind=="prerequisite" and row.quest==62 and row.nextStep:find("The Fargodeep Mine",1,true),row.why)
stub.world.complete({62})
stub.fire("QUEST_LOG_UPDATE")
stub.advance(.4)
local new=B.Result.rows[1]
assert(new.kind=="giver" and new.quest==76,new.kind)
emit(true)
`}).emitted;
 assert.equal(r,true);
});
