'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');

test('stock resume still unpauses, while resumefromhere opens the preview without unpausing',()=>{
 const [r]=runAddon({addons:['Polestar'],stubs:['stub_world.lua'],login:true,script:`
 local ns=Polestar
 SlashCmdList.POLESTAR("pause on")
 assert(ns.Paused(),"pause did not engage")
 SlashCmdList.POLESTAR("resumefromhere")
 assert(ns.UI.Picker.Section()=="ResumeFromHere","custom preview command not registered")
 assert(ns.Paused(),"preview unpaused the route")
 SlashCmdList.POLESTAR("resume")
 assert(not ns.Paused(),"stock resume failed to unpause")
 emit(true)
 `}).emitted;
 assert.equal(r,true);
});
