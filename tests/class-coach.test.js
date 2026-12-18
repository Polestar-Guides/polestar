'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const base={addons:['Polestar'],stubs:['stub_world.lua','stub_ui.lua','stub_gear.lua']};
const first=`
uistub.install()
local ns=Polestar
local C=ns.Compat
`;
test('class coach opens from slash, reads verified Warlock spell ranks, and refreshes shard count',()=>{
 const [r]=runAddon({...base,script:first+`
uistub.player.class,uistub.player.level="WARLOCK",20
stub.world.class="WARLOCK";stub.world.setLevel(20);stub.login()
local known={[172]=true,[1454]=true,[1120]=true}
C.IsSpellKnown=function(id) return known[id] end
C.KnowsSpellNamed=function() return false end
C.SpellName=function() return nil end
local shards=1
C.GetItemCount=function(id, bank) if id==6265 then assert(bank==false);return shards end return 0 end
SlashCmdList.POLESTAR("coach");stub.advance(.5)
local ui=ns.UI.ClassCoach
assert(ns.UI.Picker.Section()=="ClassCoach")
local before=table.concat(ui.Current.lines,";")
assert(before:find("Soul Shards in bags: 1",1,true) and before:find("Low on shards",1,true))
assert(before:find("Corruption: rank 2 (Check trainer)",1,true))
shards=4;stub.fire("BAG_UPDATE_DELAYED");stub.advance(.5)
local after=table.concat(ui.Current.lines,";")
assert(after:find("Soul Shards in bags: 4",1,true) and not after:find("Low on shards",1,true))
emit({ok=true})
`}).emitted;
 assert.deepEqual(r,{ok:true});
});
test('Hunter tab counts matching ammo and gives a pet training reminder',()=>{
 const [r]=runAddon({...base,script:first+`
uistub.player.class,uistub.player.level="HUNTER",25
stub.world.class="HUNTER";stub.world.setLevel(25);stub.login()
local Q=ns.QoL;local X=Q.Client
X.WornID=function(slot) assert(slot==X.RANGED_SLOT);return 71 end
X.ItemKind=function(id)
 if id==71 then return 2,3 end
 return X.CLASS_PROJECTILE,id==73 and 2 or 3
end
X.NumBags=function()return 0 end
X.NumSlots=function()return 2 end
X.SlotInfo=function(_,slot)return {itemID=slot==1 and 72 or 73,stackCount=60} end
SlashCmdList.POLESTAR("coach");stub.advance(.5)
local ui=ns.UI.ClassCoach
local before=table.concat(ui.Current.lines,";")
assert(before:find("Compatible ammo in bags: 60",1,true) and before:find("Low ammo.",1,true))
assert(before:find("Check Beast Training",1,true))
emit({ok=true})
`}).emitted;
 assert.deepEqual(r,{ok:true});
});
