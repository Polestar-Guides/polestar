'use strict';
// The ground trail costs nothing while it is off (#705): its painter and introduction are a folder of their own,
// Polestar_GroundTrail, loaded on demand by Nav/WorldTrail.lua. Off at login, nothing of it is loaded and none of
// its frames or events exist; turned on it loads and starts; turned off again its painter lets go of every event
// and message it heard and paints nothing.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// The arrow shares the camera event and the dungeon tracker shares the loading event.
// Count only deliveries to the painter, not registrations on shared frames.

test('off, the ground trail loads nothing and hears nothing; on, it loads and starts; off again, it lets go', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local watched = { LOADING_SCREEN_ENABLED = true, PLAYER_STARTED_LOOKING = true }
local deliveries, proxies = {}, {}
local register, unregister = Polestar.RegisterEvent, Polestar.UnregisterEvent
local function fromRender() return debug.getinfo(3, "S").source:find("Render.lua", 1, true) ~= nil end
Polestar.RegisterEvent = function(ev, fn, ...)
 if watched[ev] and fromRender() then
  local own = fn
  local proxy = function(...) deliveries[ev] = (deliveries[ev] or 0) + 1 return own(...) end
  proxies[own] = proxy
  fn = proxy
 end
 return register(ev, fn, ...)
end
Polestar.UnregisterEvent = function(ev, fn, ...)
 if watched[ev] and proxies[fn] then fn = proxies[fn] end
 return unregister(ev, fn, ...)
end
local function heard()
 local counts = {}
 for _, ev in ipairs({ "LOADING_SCREEN_ENABLED", "PLAYER_STARTED_LOOKING" }) do
  local n = deliveries[ev] or 0
  stub.fire(ev)
  counts[#counts + 1] = (deliveries[ev] or 0) - n
 end
 return counts
end
local function painting()
 local R = Polestar.WorldTrail.Render
 local g = R and R.GroundFrame()
 return g ~= nil and g:GetScript("OnUpdate") ~= nil
end
stub.advance(3)
local out = { offLoaded = C_AddOns.IsAddOnLoaded("Polestar_GroundTrail") and true or false,
 offRender = Polestar.WorldTrail.Render ~= nil, offHeard = heard() }
Polestar.Set("nav.worldTrail", true); stub.advance(1)
out.onLoaded = C_AddOns.IsAddOnLoaded("Polestar_GroundTrail") and true or false
out.onHeard = heard()
Polestar.Set("nav.worldTrail", false); stub.advance(1)
out.againHeard, out.againPainting = heard(), painting()
out.errors = #Polestar.Errors()
emit(out)`,
	}).emitted;
	assert.deepEqual(out, {
		offLoaded: false, offRender: false, offHeard: [0, 0],
		onLoaded: true, onHeard: [1, 1],
		againHeard: [0, 0], againPainting: false, errors: 0,
	});
});
