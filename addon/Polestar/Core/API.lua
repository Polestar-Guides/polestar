-- Polestar.API: what other addons may build on (docs/API.md). Every call that
-- doc lists keeps its arguments, returns and messages while API.version stays
-- the same; a release that changes one in a way that breaks a caller raises
-- the version by one. The calls it lists outside this table keep their places
-- (Polestar.Lookup.RegisterPlanner, Polestar.RegisterGuide, ...), and the
-- test that pins them all is forge-addontest's api.rs.
--
--   API.version -> 1
--   API.ReplaceSteps(guideId, steps) -> true | false, reason
--       a registered guide takes `steps` in place and for the session: same
--       id, same tab, the player's place, done steps and skips kept
--       (Engine.ReplaceSteps). Refused from inside a Polestar message
--       handler ("busy"): the GUIDE_CHANGED it fires would call it again.
--   API.IsItemNeeded(itemID) -> true | false
--       a quest in the log, or one ahead in the running guide, still asks
--       for the item (QuestDB.IsItemNeeded, Quests/BagMarks.lua: what
--       Polestar's own bag marks and item guards go by). For a bag, vendor
--       or auction addon to ask before the player parts with the item.
--       false also while the quest database is not there to say.
--   API.PaintBagButton(button, bag, slot, link)
--       Polestar's marks for the item in a bag slot, on another addon's
--       item button (Core/BagSlots.lua, Slots.Paint): called by a bag
--       window Polestar has no hook or extension point for, each time it
--       fills or empties the button.
--   Polestar.RegisterMenuItem(spec) -> true | false, reason
--       adds a row from another addon to the bottom section (under a divider)
--       of both the minimap button's menu and the guide window's menu (#4271).
--       At most 2 rows per addon; optional shown() checked on each menu open;
--       onClick and shown run under pcall with once-only error reporting.

local ADDON, ns = ...

local API = { version = 1 }
ns.API = API

local MAX_MENU_ITEMS_PER_ADDON = 2
local menuItems, menuCounts

local function addonFromPath(path)
	if type(path) ~= "string" then return nil end
	local name = path:match("[Aa][Dd][Dd][Oo][Nn][Ss][\\/]([^\\/:]+)")
	if name and name ~= "" and name:lower() ~= ADDON:lower() then return name end
	return nil
end

local function menuOwner(spec)
	if type(spec.addon) == "string" and spec.addon ~= "" then return spec.addon:lower() end
	local fromIcon = addonFromPath(spec.icon)
	if fromIcon then return fromIcon:lower() end
	if type(debugstack) == "function" then
		local stack = debugstack(2, 8, 0) or ""
		for line in stack:gmatch("[^\n]+") do
			local name = addonFromPath(line)
			if name then return name:lower() end
		end
	elseif debug and debug.getinfo then
		for level = 2, 10 do
			local ok, info = pcall(debug.getinfo, level, "S")
			if not ok or not info then break end
			local name = addonFromPath(info.source)
			if name then return name:lower() end
		end
	end
	return "_"
end

local function reportOnce(entry, key, err)
	if entry[key] then return end
	entry[key] = true
	if ns.NoteError then ns.NoteError(err) end
	if geterrorhandler then geterrorhandler()(err) end
end

function ns.RegisterMenuItem(spec)
	if type(spec) ~= "table" then return false, "spec must be a table" end
	if type(spec.text) ~= "string" or spec.text == "" then return false, "missing text" end
	if type(spec.onClick) ~= "function" then return false, "missing onClick" end
	if spec.icon ~= nil and (type(spec.icon) ~= "string" or spec.icon == "") then return false, "icon must be a string" end
	if spec.shown ~= nil and type(spec.shown) ~= "function" then return false, "shown must be a function" end
	if spec.addon ~= nil and (type(spec.addon) ~= "string" or spec.addon == "") then return false, "addon must be a string" end
	local owner = menuOwner(spec)
	if not menuItems then menuItems, menuCounts = {}, {} end
	local count = menuCounts[owner] or 0
	if count >= MAX_MENU_ITEMS_PER_ADDON then return false, "at most 2 menu items per addon" end
	menuCounts[owner] = count + 1
	local entry = {
		owner = owner,
		text = spec.text,
		icon = spec.icon,
		onClick = spec.onClick,
		shown = spec.shown,
	}
	entry.click = function()
		local ok, err = pcall(entry.onClick)
		if not ok then reportOnce(entry, "clickErrored", err) end
	end
	menuItems[#menuItems + 1] = entry
	return true
end

function ns.MenuItems()
	if not menuItems or #menuItems == 0 then return nil end
	local out
	for i = 1, #menuItems do
		local entry = menuItems[i]
		local visible = true
		if entry.shown then
			local ok, res = pcall(entry.shown)
			if not ok then
				reportOnce(entry, "shownErrored", res)
				visible = false
			else
				visible = res and true or false
			end
		end
		if visible then
			if not out then out = {} end
			out[#out + 1] = { text = entry.text, icon = entry.icon, onClick = entry.click }
		end
	end
	return out
end

function API.ReplaceSteps(guideId, steps)
	if ns.Dispatching() then return false, "busy" end
	return ns.Engine.ReplaceSteps(guideId, steps)
end

function API.IsItemNeeded(itemID)
	local Q = ns.QuestDB
	if type(itemID) ~= "number" or not (Q and Q.IsItemNeeded) then return false end
	return Q.IsItemNeeded(itemID) and true or false
end

function API.PaintBagButton(button, bag, slot, link)
	local Slots = ns.BagSlots
	if type(button) ~= "table" or not (Slots and Slots.Paint) then return end
	Slots.Paint(button, bag, slot, link)
end
