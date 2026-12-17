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
-- The ordinary recipient fixtures acknowledge from the leader. Separate
-- tests below exercise the leader receiver and an unacknowledged request.
p.autoCatchUp=true
local transport=C_ChatInfo.SendAddonMessage
C_ChatInfo.SendAddonMessage=function(prefix,message,...)
 local result=transport(prefix,message,...)
 local token=message:match("^2J|E|([%d%-]+)|")
 if token and result==0 and p.autoCatchUp then p.receive("Ana-TestRealm","2J|Y|"..token) end
 return result
end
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


test('accept waits for the inviting leader; unrelated acknowledgements and timeout do not open a tab',()=>{
	assert.deepEqual(run(`
p.autoCatchUp=false
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
emit(type(id)=="string" and E.GetGuide()==before and #E.GetTabs()==1)
local token
for _,m in ipairs(p.sent) do token=token or m.text:match("^2J|A|([%d%-]+)|") end
p.receive("Bob-TestRealm","2J|Y|"..token)
emit(E.GetGuide()==before)
stub.advance(11)
p.receive("Ana-TestRealm","2J|Y|"..token)
emit(E.GetGuide()==before and #E.GetTabs()==1)
`),[true,true,true]);
});

test('the leader helper uses recipient progress even when the leader already finished every quest',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
stub.world.complete({783})
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.5)
assert(U.Command("send"))
local at=P.MyPos()
local token="12345-1-111"
local a="2J|A|"..token.."|"..at.key.."|"..at.guide
p.receive("Ana-TestRealm",a)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1,783:2,783:3")
p.receive("Ana-TestRealm","2J|E|"..token.."|3")
local id=E.GetGuide().id
emit(id:find("lookup/catchup/help-",1,true)==1 and #E.GetTabs()==2)
emit(E.GetLiveStep()==1 and E.GetGuide().steps[1].goals[1].t=="accept")
p.receive("Bob-TestRealm","2J|P|"..token.."|1|111")
emit(E.GetLiveStep()==1)
p.receive("Ana-TestRealm","2J|P|"..token.."|1|100")
stub.advance(0.5)
emit(E.GetLiveStep()==2)
p.receive("Ana-TestRealm","2J|P|"..token.."|1|111")
emit(E.GetLiveStep()==2)
p.receive("Ana-TestRealm","2J|P|"..token.."|2|111")
stub.advance(0.5)
emit(E.GetTabs()[2].complete)
p.receive("Ana-TestRealm","2J|X|"..token)
emit(E.GetGuide()==before and #E.GetTabs()==1)
p.receive("Ana-TestRealm",a)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==1)
`),[true,true,true,true,true,true,true,true]);
});

test('unsolicited, incomplete, and unrelated quest manifests cannot open a leader tab',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
local token="12345-1-222"
local function offer()
 p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(before,3).."|"..before.id)
end
offer()
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==1)
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
offer()
p.receive("Ana-TestRealm","2J|R|"..token.."|2|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==1)
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
offer()
p.receive("Ana-TestRealm","2J|R|"..token.."|1|999999:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==1 and E.GetGuide()==before)
`),[true,true,true]);
});

test('real recipient packets open the leader helper and its acknowledgement opens the recipient tab',()=>{
	const emitted=run(`
p.autoCatchUp=false
p.receive("Ana-TestRealm",text)
U.Command("accept")
local out={}
for _,m in ipairs(p.sent) do if m.text:sub(1,3)=="2J|" then out[#out+1]=m.text end end
emit(out)
emit(E.GetGuide()==before)
`);
	assert.equal(emitted[1],true);
	const deliver=emitted[0].map(message=>`p.receive("Ana-TestRealm",${JSON.stringify(message)})`).join('\n');
	const leader=run(`
function UnitIsGroupLeader(unit) return unit=="player" end
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
${deliver}
local ack
for _,m in ipairs(p.sent) do if m.text:match("^2J|Y|") then ack=m.text end end
emit(ack)
emit(E.GetGuide().id:find("lookup/catchup/help-",1,true)==1)
`);
	assert.equal(leader[1],true);
	assert.match(leader[0],/^2J\|Y\|/);
	assert.deepEqual(run(`
p.autoCatchUp=false
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
p.receive("Ana-TestRealm",${JSON.stringify(leader[0])})
emit(E.GetGuide().id==id and #E.GetTabs()==2)
`),[true]);
});


test('catch-up manifests stay bounded and within party message limits for 180 actions',()=>{
	assert.deepEqual(run(`
p.autoCatchUp=false
local plan={actions={}}
for q=1,60 do for stage=1,3 do plan.actions[#plan.actions+1]={id=q,stage=stage} end end
local steps=U.Materialize(plan,{},Q)
U.StartTogether(plan,steps,"Large route","ana-testrealm",{guide=before.id,key=P.StepKey(before,3)})
local n,valid=0,true
for _,m in ipairs(p.sent) do
 if m.text:sub(1,3)=="2J|" then n=n+1; valid=valid and #m.text<=P.MAX_BYTES end
end
emit(n>2 and n<=16 and valid)
emit(E.GetGuide()==before)
`),[true,true]);
});

test('the recipient reports earned stage progress and cancelling returns both sides to their main tabs',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
local token=id:match("lookup/catchup/(.+)")
local function latest()
 local bits
 for _,m in ipairs(p.sent) do local t,b=m.text:match("^2J|P|([%d%-]+)|%d+|([01]+)$"); if t==token then bits=b end end
 return bits
end
emit(latest()=="000")
stub.world.accept(783,{1},"Quest 783")
stub.advance(0.5)
emit(latest()=="100")
stub.world.finish(783)
stub.advance(0.5)
emit(latest()=="110")
stub.world.turnIn(783)
stub.advance(0.5)
emit(latest()=="111")
p.receive("Ana-TestRealm","2J|X|"..token)
emit(E.GetGuide()==before and #E.GetTabs()==1)
`),[true,true,true,true,true]);
});


test('a leader unable to open a helper tab rejects the run without replacing the main guide',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
local token="12345-1-333"
E.OpenTab=function() return false end
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(before,3).."|"..before.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
local rejected=false
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then rejected=true end end
emit(rejected and E.GetGuide()==before and #E.GetTabs()==1)
`),[true]);
});

test('a catch-up helper closes if the recipient leaves while another party member remains',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
local token="12345-1-444"
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(before,3).."|"..before.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==2)
p.leave("Ana")
stub.advance(0.5)
emit(#E.GetTabs()==1 and E.GetGuide()==before)
`),[true,true]);
});


test('leader progress follows the actual planned objective even before the whole quest is ready',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/objective",pack="test",title="One objective",steps={
 {goals={{t="kill",quest=783,npc=1,target="Fixture",count=1,oi=1}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.accept(783,{1,1},"Quest 783")
stub.advance(0.5)
local g=Polestar.Guides.Get("test/objective")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,2).."|"..g.id)
local id=U.Command("accept")
emit(#E.GetGuide().steps==1)
stub.world.progress(783,1,1)
stub.advance(0.5)
emit(not Polestar.Compat.IsQuestReadyForTurnIn(783))
local done=false
for _,m in ipairs(p.sent) do if m.text:match("^2J|P|[%d%-]+|%d+|1$") then done=true end end
emit(done)
`),[true,true,true]);
});

test('a throttled progress packet is retried without losing earned progress',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
U.Command("accept")
p.result=3
stub.world.accept(783,{1},"Quest 783")
stub.advance(0.2)
p.result=0
stub.advance(1)
local attempts=0
for _,m in ipairs(p.sent) do if m.text:match("^2J|P|[%d%-]+|%d+|100$") then attempts=attempts+1 end end
emit(attempts>=2)
`),[true]);
});


test('leader helper keeps the recipient objective target in its instructions',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/help",pack="test",title="Helper detail",steps={
 {goals={{t="kill",quest=783,npc=1,target="Fixture",count=1,oi=1}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
function UnitIsGroupLeader(unit) return unit=="player" end
local g=Polestar.Guides.Get("test/help")
U.InviteSent({guide=g.id,key=P.StepKey(g,2)})
local token="12345-1-555"
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(g,2).."|"..g.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:2")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
local goal=E.GetGuide().steps[1].goals[1]
emit(goal.t=="kill" and goal.text:find("Kill Fixture",1,true)~=nil)
`),[true]);
});


test('other party members ignore a catch-up transfer intended for the leader',()=>{
	assert.deepEqual(run(`
local token="12345-1-666"
p.receive("Bob-TestRealm","2J|A|"..token.."|"..P.StepKey(before,3).."|"..before.id)
p.receive("Bob-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Bob-TestRealm","2J|E|"..token.."|1")
local responded=false
for _,m in ipairs(p.sent) do if m.text:sub(1,3)=="2J|" then responded=true end end
emit(not responded and E.GetGuide()==before and #E.GetTabs()==1)
`),[true]);
});


test('review: materialized work keeps interactions, locations, indices and partial-objective caps',()=>{
	assert.deepEqual(run(`
local steps=U.Materialize({actions={{id=783,stage=2}}},{[783]={
 {t="kill",quest=783,target="Fixture",npc=1,count=10,oi=1,upto=4},
 {t="interact",quest=783,object=2,oi=2,map=1429,x=40,y=45},
}},Q)
emit(#steps[1].goals)
emit(steps[1].goals[1].upto==4)
local g=steps[1].goals[2]
emit(g and g.t=="interact" and g.object==2 and g.oi==2 and g.map==1429 and g.x==40 and g.y==45 or false)
`),[2,true,true]);
});

test('review: direct hand-ins remain direct through preview, opening and the hand-in event',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/direct",pack="test",title="Direct fixture",steps={
 {goals={{t="turnin",quest=783,title="Quest 783",direct=true}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
local g=Polestar.Guides.Get("test/direct")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,2).."|"..g.id)
local plan=U.Command("preview")
emit(#plan.actions==1 and plan.actions[1].stage==3)
local id=U.Command("accept")
emit(E.GetGuide().steps[1].goals[1].direct==true)
stub.world.repeatable[783]=true
stub.world.turnIn(783)
stub.advance(0.5)
emit(not Polestar.Compat.IsQuestCompleted(783) and E.GetTabs()[2].complete)
`),[true,true,true]);
});

test('review: recipient scopes rebuilt guides from their base and reports a missing prerequisite blocker',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/rebuilt",pack="test",title="Rebuilt fixture",steps={
 {goals={{t="accept",quest=783,title="Quest 783"}}},
 {goals={{t="turnin",quest=783,title="Quest 783"}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
local base=Polestar.Guides.Get("test/rebuilt")
local rebuilt={}
for k,v in pairs(base) do rebuilt[k]=v end
rebuilt.steps,rebuilt.base,rebuilt.fromBase={base.steps[3]},base,{[3]=1}
Polestar.Guides.Replace(base.id,rebuilt)
function Q.GetQuest(q) return {id=q,title="Quest "..q,pre={},preAll=q==783 and {784} or {},excl={},start={},finish={}} end
function Q.CheckAvailable(q) return q~=784,"level" end
p.receive("Ana-TestRealm","2C|"..P.StepKey(base,3).."|"..base.id)
local plan=U.Command("preview")
emit(plan and #plan.blocked==1 and plan.blocked[1].at==784 or false)
local model=U.CurrentPreview()
emit(model and model.blocks==1 and model.count==0 or false)
emit(E.GetGuide()==before and E.GetStepIndex()==step)
`),[true,true,true]);
});

test('review: the leader validates a recipient quest against the base of a rebuilt guide',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/help-rebuilt",pack="test",title="Rebuilt helper fixture",steps={
 {goals={{t="accept",quest=783,title="Quest 783"}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
local base=Polestar.Guides.Get("test/help-rebuilt")
local rebuilt={}
for k,v in pairs(base) do rebuilt[k]=v end
rebuilt.steps,rebuilt.base,rebuilt.fromBase={base.steps[2]},base,{[2]=1}
Polestar.Guides.Replace(base.id,rebuilt)
function UnitIsGroupLeader(unit) return unit=="player" end
U.InviteSent({guide=base.id,key=P.StepKey(base,2)})
local token="12345-1-777"
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(base,2).."|"..base.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
emit(#E.GetTabs()==2 and E.GetGuide().id:find("lookup/catchup/help-",1,true)==1)
`),[true]);
});

test('review: closing the recipient tab retries a throttled cancellation after clearing local state',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
local token=id:match("lookup/catchup/(.+)")
p.result=3
E.CloseTab(2)
stub.advance(0.2)
p.result=0
stub.advance(2)
local attempts=0
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then attempts=attempts+1 end end
emit(attempts>=2)
emit(E.GetGuide()==before and #E.GetTabs()==1)
`),[true,true]);
});

test('review: closing the leader helper retries a throttled cancellation',()=>{
	assert.deepEqual(run(`
function UnitIsGroupLeader(unit) return unit=="player" end
U.InviteSent({guide=before.id,key=P.StepKey(before,3)})
local token="12345-1-888"
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(before,3).."|"..before.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1")
p.receive("Ana-TestRealm","2J|E|"..token.."|1")
p.result=3
E.CloseTab(2)
p.result=0
stub.advance(2)
local attempts=0
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then attempts=attempts+1 end end
emit(attempts>=2)
emit(E.GetGuide()==before and #E.GetTabs()==1)
`),[true,true]);
});

test('review: a partial objective completed on the main tab advances helper progress without switching tabs',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/background",pack="test",title="Background fixture",steps={
 {goals={{t="kill",quest=783,npc=1,target="Fixture",count=1,oi=1}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.accept(783,{1,1},"Quest 783")
stub.advance(0.5)
local g=Polestar.Guides.Get("test/background")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,2).."|"..g.id)
local id=U.Command("accept")
E.SelectTab(1)
local mainStep=E.GetStepIndex()
local wrongFocus=false
Polestar.On("TABS_CHANGED",function() if E.GetGuide().id~=before.id then wrongFocus=true end end)
stub.world.progress(783,1,1)
stub.advance(0.5)
local done=false
for _,m in ipairs(p.sent) do if m.text:match("^2J|P|[%d%-]+|%d+|1$") then done=true end end
emit(done)
emit(not Polestar.Compat.IsQuestReadyForTurnIn(783))
emit(E.GetGuide().id==before.id and E.GetStepIndex()==mainStep and not wrongFocus)
`),[true,true,true]);
});


test('review: an omitted leader anchor maps to its exact base step, not the next kept step',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/anchor-base",pack="test",title="Anchor fixture",steps={
 {goals={{t="accept",quest=783,title="Quest 783"}}},
 {goals={{t="turnin",quest=783,title="Quest 783"}}},
 {title="Later",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
local base=Polestar.Guides.Get("test/anchor-base")
local rebuilt={}
for k,v in pairs(base) do rebuilt[k]=v end
rebuilt.steps,rebuilt.base,rebuilt.fromBase={base.steps[3]},base,{[3]=1}
Polestar.Guides.Replace(base.id,rebuilt)
p.receive("Ana-TestRealm","2C|"..P.StepKey(base,2).."|"..base.id)
local plan=U.Command("preview")
emit(plan and #plan.actions==1 and plan.actions[1].stage==1 or false)
`),[true]);
});


test('review: an upto objective finishes at its planned cap while the catch-up tab is in the background',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/cap",pack="test",title="Partial cap fixture",steps={
 {goals={{t="kill",quest=783,npc=1,target="Fixture",count=10,oi=1,upto=4}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.accept(783,{10},"Quest 783")
stub.advance(0.5)
local g=Polestar.Guides.Get("test/cap")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,2).."|"..g.id)
local id=U.Command("accept")
E.SelectTab(1)
stub.world.progress(783,1,4)
stub.advance(0.5)
emit(not Polestar.Compat.IsQuestReadyForTurnIn(783))
emit(E.TabStepDone(id)[1])
emit(E.GetGuide().id==before.id)
`),[true,true,true]);
});

test('review: mixed kill and interaction work cannot complete until both objectives finish',()=>{
	assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/interact",pack="test",title="Interaction fixture",steps={
 {goals={{t="kill",quest=783,npc=1,target="Fixture",count=1,oi=1},
         {t="interact",quest=783,object=2,objName="Fixture object",oi=2,map=1429,x=40,y=45}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
stub.world.accept(783,{1,1},"Quest 783")
stub.advance(0.5)
local g=Polestar.Guides.Get("test/interact")
p.receive("Ana-TestRealm","2C|"..P.StepKey(g,2).."|"..g.id)
local id=U.Command("accept")
stub.world.progress(783,1,1)
stub.advance(0.5)
emit(not E.TabStepDone(id)[1])
stub.world.progress(783,2,1)
stub.advance(0.5)
emit(E.TabStepDone(id)[1])
`),[true,true]);
});

test('review: cancellation keeps retrying through a prolonged throttle and stops after success',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
local token=id:match("lookup/catchup/(.+)")
p.result=3
E.CloseTab(2)
for i=1,5 do stub.advance(6) end
p.result=0
stub.advance(6)
local attempts=0
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then attempts=attempts+1 end end
emit(attempts>=6)
local sent=#p.sent
stub.advance(12)
local after=0
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then after=after+1 end end
emit(after==attempts)
`),[true,true]);
});

test('review: cancellation retries stop when the target leaves the party',()=>{
	assert.deepEqual(run(`
p.receive("Ana-TestRealm",text)
local id=U.Command("accept")
local token=id:match("lookup/catchup/(.+)")
p.result=3
E.CloseTab(2)
stub.advance(0.2)
p.leave("Ana")
p.result=0
stub.advance(6)
local attempts=0
for _,m in ipairs(p.sent) do if m.text=="2J|X|"..token then attempts=attempts+1 end end
emit(attempts==1)
`),[true]);
});


test('leader catch-up exposes native target actions while completion follows the recipient',()=>{
 assert.deepEqual(run(`
assert(Polestar.RegisterGuide({id="test/targets",pack="test",title="Helper targets",steps={
 {goals={{t="accept",quest=783,title="Quest 783",npc=500001,npcName="Fixture Giver"}}},
 {goals={{t="kill",quest=783,title="Quest 783",npc=500002,target="Fixture Enemy",count=3,oi=1}}},
 {goals={{t="turnin",quest=783,title="Quest 783",npc=500003,npcName="Fixture Receiver"}}},
 {title="Rejoin",goals={{t="goto",map=1429,x=51,y=51}}},
}}))
function UnitIsGroupLeader(unit) return unit=="player" end
stub.world.complete({783})
stub.fire("QUEST_LOG_UPDATE")
local g=Polestar.Guides.Get("test/targets")
U.InviteSent({guide=g.id,key=P.StepKey(g,4)})
local token="12345-1-990"
p.receive("Ana-TestRealm","2J|A|"..token.."|"..P.StepKey(g,4).."|"..g.id)
p.receive("Ana-TestRealm","2J|R|"..token.."|1|783:1,783:2,783:3")
p.receive("Ana-TestRealm","2J|E|"..token.."|3")
local B=Polestar.QoL.Buttons
local expected={"Fixture Giver","Fixture Enemy","Fixture Receiver"}
for i,name in ipairs(expected) do
 assert(E.GetLiveStep()==i,"leader history skipped recipient work")
 local names,verbs=B.TargetNames(nil,nil,true,false)
 assert(names[1]==name,"missing target action: "..name)
 assert(verbs[1]==({"accept","kill","turnin"})[i],"native target verb lost")
 if i<3 then
  p.receive("Ana-TestRealm","2J|P|"..token.."|"..i.."|"..(i==1 and "100" or "110"))
  stub.advance(0.5)
 end
end
emit(E.GetGuide().id:find("lookup/catchup/help-",1,true)==1 and #E.GetTabs()==2)
`),[true]);
});
