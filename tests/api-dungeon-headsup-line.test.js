'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('addons can add and remove a dungeon heads-up line without breaking other providers (#4740)', () => {
 const [r] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: `
local API, DT = Polestar.API, Polestar.UI.DungeonToast
local c = { key = "ashen_crypt", name = "Ashen Crypt", level = 20, minLevel = 18, maxLevel = 26, take = 1 }
local base = DT.Model(c).giver
local a = API.HeadsUpLine("guild", function(key) if key == "ashen_crypt" then return "3 guildmates online" end end)
local b = API.HeadsUpLine("broken", function() error("provider failure") end)
API.HeadsUpLine("other", function(key) if key == "ashen_crypt" then return "Other guild\\nsecond line" end end)
local text = DT.Model(c).giver
local elsewhere = DT.Model({ key = "other", name = "Elsewhere", level = 20, minLevel = 18, maxLevel = 26, take = 1 }).giver
API.HeadsUpLine("other", nil)
API.HeadsUpLine("guild", function() return "1 guildmate online" end)
local replaced = DT.Model(c).giver
API.HeadsUpLine("guild", nil)
local removed = DT.Model(c).giver
local bad = API.HeadsUpLine("", function() end)
emit({ base = base, a = a, b = b, text = text, elsewhere = elsewhere, replaced = replaced, removed = removed, bad = bad })` }).emitted;
 assert.equal(r.a, true);
 assert.equal(r.b, true);
 assert.match(r.text, /3 guildmates online/);
 assert.match(r.text, /Other guild/);
 assert.doesNotMatch(r.text, /second line/);
 assert.doesNotMatch(r.elsewhere, /guildmates online|Other guild/);
 assert.match(r.replaced, /1 guildmate online/);
 assert.doesNotMatch(r.replaced, /3 guildmates online/);
 assert.equal(r.removed, r.base);
 assert.equal(r.bad, false);
});

test('a dungeon heads-up shows only the first two valid provider lines in owner order', () => {
 const [r] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: `
local API, DT = Polestar.API, Polestar.UI.DungeonToast
local c = { key = "ashen_crypt", name = "Ashen Crypt", level = 20, minLevel = 18, maxLevel = 26, take = 1 }
local base = DT.Model(c).giver
API.HeadsUpLine("e-third", function() return "Third line" end)
API.HeadsUpLine("d-second", function() return "Second line" end)
API.HeadsUpLine("c-empty", function() return "\\r\\nIgnored" end)
API.HeadsUpLine("b-first", function() return "First line" end)
API.HeadsUpLine("a-number", function() return 7 end)
emit({ base = base, text = DT.Model(c).giver })` }).emitted;
 assert.equal(r.text, `${r.base}\nFirst line\nSecond line`);
});

test('provider lines fit 80 UTF-8 characters including the truncation dots', () => {
 const [r] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: `
local API, DT = Polestar.API, Polestar.UI.DungeonToast
local c = { key = "ashen_crypt", name = "Ashen Crypt", level = 20, minLevel = 18, maxLevel = 26, take = 1 }
local base = DT.Model(c).giver
local function display(line)
 API.HeadsUpLine("guild", function() return line end)
 return DT.Model(c).giver
end
emit({ base = base, ascii = display(string.rep("a", 81)),
 exact = display(string.rep("界", 80) .. "\\nIgnored"),
 unicode = display(string.rep("é", 76) .. "🧭界xyz") })` }).emitted;
 assert.equal(r.ascii, `${r.base}\n${'a'.repeat(77)}...`);
 assert.equal(r.exact, `${r.base}\n${'界'.repeat(80)}`);
 assert.equal(r.unicode, `${r.base}\n${'é'.repeat(76)}🧭...`);
});
