'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const run=(script, gamepad=false)=>runAddon({
	stubs:gamepad?['stub_world.lua','stub_party.lua','stub_gamepad.lua']:['stub_world.lua','stub_party.lua'],
	before:gamepad?'Enum.InputDeviceInterfaceType={Mkb=0,Gamepad=1}; C_InputInterfaceStyle={GetCurrentStyle=function() return 1 end}':'',addons:['Polestar'],
	script:`
local E,P,U=Polestar.Engine,Polestar.Party,Polestar.PartyCatchUp
local Q=Polestar.QuestDB
function Q.IsLoaded() return true end
function Q.GetQuest(q) return {id=q,title="Quest "..q,pre={},preAll={},excl={},start={},finish={}} end
function Q.CheckAvailable() return true end
Polestar.RegisterPack({addon="Polestar_Test",id="test",format=1,title="Test",author="Test",version="1",license="MIT"})
assert(Polestar.RegisterGuide({id="test/catch",pack="test",title="Catch-up fixture",minLevel=1,maxLevel=10,steps={
	{title="Get it",goals={{t="accept",quest=783,title="Quest 783"}}},
	{title="Finish it",goals={{t="turnin",quest=783,title="Quest 783"}}},
	{title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.addMap(1429,{name="Elwynn Forest",c=1415,left=1535,top=1584,right=-1941,bottom=-732})
stub.world.moveTo(1429,48,42)
stub.login()
stub.advance(0.5)
E.SetGuide("test/catch")
stub.advance(0.5)
local p=stub.party
p.join("Ana","TestRealm")
p.join("Bob","TestRealm")
function UnitIsGroupLeader(unit) return unit=="party1" end
p.receive("Ana-TestRealm",P.EncodeHello(true))
p.receive("Bob-TestRealm",P.EncodeHello(true))
local before=E.GetGuide()
local step=E.GetStepIndex()
local text="2C|"..P.StepKey(before,3).."|"..before.id
${script}
`}).emitted;

test('invite is leader-only, preview is nonmutating, and accept opens a fresh guide tab',()=>{
	assert.deepEqual(run(`
p.receive("Bob-TestRealm",text)
emit(U.Command("preview")==nil)
p.receive("Ana-TestRealm",text)
local plan=U.Command("preview")
emit(#plan.actions)
emit(E.GetGuide()==before and E.GetStepIndex()==step)
local id=U.Command("accept")
local route=Polestar.Guides.Get(id)
emit(route.steps[1].goals[1].t)
emit(route.steps[2].goals[1].t)
emit(route.steps[3].goals[1].t)
emit(E.GetGuide().id==id and #E.GetTabs()==2)
emit(Polestar.Compat.IsQuestCompleted(783)==false)
`),[true,3,true,'accept','complete','turnin',true,true]);
});

test('disbanding invalidates an unaccepted invitation',()=>{
	assert.deepEqual(run(`p.receive("Ana-TestRealm",text); p.disband(); emit(U.Command("accept")==nil); emit(E.GetGuide()==before)`),[true,true]);
});

test('the catch-up preview lists work, hand-in-only, locations, and blocking requirements',()=>{
	assert.deepEqual(run(`
local rows=U.PreviewRows({actions={{id=7,stage=2,title="Kobolds"},{id=7,stage=3},{id=8,stage=3,title="Supply run"}},blocked={{id=9,at=10,reason="level"}}},{
 {goals={{map=1429}}},{goals={{map=1429}}},{goals={{map=1436}}}
},function(id)return "Quest "..id end,function(map)return map==1429 and "Elwynn Forest" or "Westfall" end)
emit(rows[1]:find("Do objectives",1,true)~=nil and rows[1]:find("Elwynn Forest",1,true)~=nil)
emit(rows[2]:find("Hand in only",1,true)~=nil and rows[2]:find("Westfall",1,true)~=nil)
emit(rows[3]:find("Blocked: Quest 9",1,true)~=nil and rows[3]:find("Quest 10",1,true)~=nil)
p.receive("Ana-TestRealm",text)
Polestar.Set("party.panel",true)
Polestar.Set("ui.shown",true)
Polestar.UI.PartyPanel.Sync()
local f=Polestar.UI.PartyPanel.Frame()
emit(f.CatchUpAction.Label:GetText())
f.CatchUpAction:Click()
local preview=f.CatchUpView
emit(preview:IsShown() and f:IsShown() and preview.Accept.psGhost and not preview.Accept.psPrimary and not f.Sync:IsShown())
emit(E.GetGuide()==before and E.GetStepIndex()==step)
preview.Accept:Click()
emit(not preview:IsShown() and f:IsShown() and f.Sync:IsShown())
emit(E.GetGuide().id~=before.id)
`),[true,true,true,'Preview catch-up',true,true,true,true]);
});


test('back returns to the same Party panel and an expired preview closes without opening a tab',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
Polestar.Set("party.panel",true)
Polestar.Set("ui.shown",true)
Polestar.UI.PartyPanel.Sync()
local f=Polestar.UI.PartyPanel.Frame()
f.CatchUpAction:Click()
local v=f.CatchUpView
emit(v:IsShown() and v:GetParent()==f and not f.rows[1]:IsShown())
v.Back:Click()
emit(not v:IsShown() and f.rows[1]:IsShown() and f.CatchUpAction:IsShown())
f.CatchUpAction:Click()
stub.advance(91)
Polestar.UI.PartyPanel.Refresh()
emit(not v:IsShown() and E.GetGuide()==before and E.GetStepIndex()==step)
`),[true,true,true]);
});

test('catch-up shares the native sync sender cooldown without emitting a jump request',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
p.sent={}
emit(U.Command("send"))
local catch,jump=0,0
for _,m in ipairs(p.sent) do
 if m.text:match("^2C|") then catch=catch+1 elseif m.text:match("^2G|") then jump=jump+1 end
end
emit(catch); emit(jump); emit(P.RequestSync())
`),[true,1,0,false]);
});

test('catch-up reuses the quest hint resolver when versions have different step keys',()=>{
	assert.deepEqual(run(`
local hint=P.EncodeHint(before,2)
emit(hint~=nil)
p.receive("Ana-TestRealm",hint)
p.receive("Ana-TestRealm","2C|deadbeef|"..before.id)
local plan=U.Command("preview")
emit(plan~=nil and #plan.actions>0)
local model=U.CurrentPreview()
emit(model~=nil and model.byHint==true and model.label=="Finish it")
emit(E.GetGuide()==before and E.GetStepIndex()==step)
`),[true,true,true,true]);
});

test('the catch-up page uses native gamepad focus and B goes back without accepting',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
Polestar.Set("party.panel",true)
Polestar.Set("ui.shown",true)
Polestar.UI.PartyPanel.Sync()
local f=Polestar.UI.PartyPanel.Frame()
f.CatchUpAction:Click()
local v=f.CatchUpView
local G=Polestar.Gamepad
stub.advance(0.1)
emit(G.Focused(v)~=nil)
stub.press("PAD2")
emit(not v:IsShown() and f:IsShown() and E.GetGuide()==before and E.GetStepIndex()==step)
`,true),[true,true]);
});


test('summary distinguishes a full route, partial work, and a blocked route',()=>{
	assert.deepEqual(run(`
local full={actions={{id=7,stage=2},{id=7,stage=3},{id=8,stage=3}},blocked={}}
local summary,label=U.PreviewSummary(full)
emit(summary:find("Ready to catch up",1,true)~=nil and summary:find("2 quests available",1,true)~=nil)
emit(summary:find("Required work",1,true)==nil and summary:find("Objectives:",1,true)==nil)
emit(label)
local partial={actions={{id=7,stage=3}},blocked={}}
for id=10,38 do partial.blocked[#partial.blocked+1]={id=id,at=id,reason="level"} end
summary,label=U.PreviewSummary(partial)
emit(summary:find("Can't fully catch up yet",1,true)~=nil and summary:find("29 quests: higher level required",1,true)~=nil)
emit(label)
summary=U.PreviewSummary(partial,function(id) return {minLevel=id==38 and 20 or 15} end)
emit(summary:find("29 quests: level 20 required",1,true)~=nil)
partial.actions={}
summary=U.PreviewSummary(partial)
emit(summary:find("Can't catch up yet",1,true)~=nil)
`),[true,true,'Start catch-up',true,'Start partial catch-up',true,true]);
});

test('preview opens on a compact summary with optional quest details and explicit partial consent',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/partial",pack="test",title="Partial",steps={
 {goals={{t="turnin",quest=783,title="Quest 783"}}},
 {goals={{t="turnin",quest=784,title="Quest 784"}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
function Q.CheckAvailable(q) return q~=784,"level" end
local g=Polestar.Guides.Get("test/partial")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,3).."|"..g.id)
Polestar.Set("party.panel",true)
Polestar.Set("ui.shown",true)
U.Command("preview")
Polestar.UI.PartyPanel.Sync()
local v=Polestar.UI.PartyPanel.Frame().CatchUpView
emit(v.Status:GetText():find("Can't fully catch up yet",1,true)~=nil)
emit(not v.Rows[1]:IsShown() and not v.Prev:IsShown() and not v.Next:IsShown())
emit(v.Accept.Label:GetText())
emit(v.Accept.psGhost and not v.Accept.psPrimary and v.Back.Label:GetText()=="Back")
v.Details:Click()
emit(v.Rows[1]:IsShown() and v.Rows[2]:IsShown())
v.Details:Click()
emit(not v.Rows[1]:IsShown() and E.GetGuide()==before and E.GetStepIndex()==step)
v.Accept:Click()
emit(E.GetGuide().id~=before.id and #E.GetTabs()==2)
`),[true,true,'Start partial catch-up',true,true,true,true]);
});


test('a ready hand-in advances the temporary route while the original tab stays separate',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/handin",pack="test",title="Hand-in fixture",steps={
 {goals={{t="turnin",quest=783,title="Quest 783"}}},
 {goals={{t="turnin",quest=784,title="Quest 784"}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.accept(783,{1},"Quest 783")
stub.world.finish(783)
stub.advance(0.5)
local originalStep=E.GetStepIndex()
local g=Polestar.Guides.Get("test/handin")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,3).."|"..g.id)
U.Command("preview")
emit(E.GetGuide()==before and E.GetStepIndex()==originalStep)
local id=U.Command("accept")
local route=E.GetGuide()
emit(route.id==id and route.steps[1].goals[1].t=="turnin")
local tabs=E.GetTabs()
emit(#tabs==2 and tabs[1].guideId==before.id and tabs[1].stepIndex==originalStep)
stub.world.turnIn(783)
stub.advance(0.5)
local live=route.steps[E.GetLiveStep()]
emit(E.GetGuide().id==id and live and live.goals[1].quest==784 and live.goals[1].t=="accept")
E.SelectTab(1)
emit(E.GetGuide()==before)
E.SelectTab(2)
emit(E.GetGuide().id==id)
`),[true,true,true,true,true,true]);
});
