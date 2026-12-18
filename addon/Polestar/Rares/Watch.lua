-- The watch list's ways in and its alert (the list itself, rares.watch, and
-- what it does for the target list are in Rares.lua and QoL/Buttons.lua).
--
--   * Rares.ToggleWatch / Rares.WatchUnit: put a creature on the list or take
--     it off, by id and name, or as a unit ("target").
--   * The target's right-click menu: "Add to the target list" (rares.watchMenu).
--   * The offer: a creature killed WATCH_KILLS times inside WATCH_WINDOW
--     seconds that the target list does not already name asks, after the
--     fight, whether to keep it there (rares.watchOffer). "Never for this
--     one" keeps it from asking again (rares.watchNever).
--   * The alert: a watched creature coming into sight says so once (a line
--     on the screen and in chat, the rare sound when rares.watchSound is on),
--     then stays quiet for the rare alert cooldown (rares.watchAlert).
--
-- No combat log: the client gives addons none, so a kill is the player's
-- target dying while it was the player's (or the group's) to loot.

local ADDON, ns = ...
local Rares = ns.Rares
local L = ns.L
if not Rares then return end

local readable = ns.Compat.Readable
local format = string.format

local WATCH_KILLS = 3
local WATCH_WINDOW = 60
Rares.WATCH_KILLS, Rares.WATCH_WINDOW = WATCH_KILLS, WATCH_WINDOW

local function D() return Rares.Detect end
local function clock() return GetTime and GetTime() or 0 end

---------------------------------------------------------------------------
-- On and off
---------------------------------------------------------------------------

-- id and name of a creature unit: nil for a player, a pet, a guardian, an
-- object, or one the client has no name for yet.
function Rares.UnitCreature(unit)
	if not (UnitExists and readable(UnitExists(unit))) then return nil end
	if readable(UnitIsPlayer(unit)) or readable(UnitPlayerControlled and UnitPlayerControlled(unit)) then return nil end
	local kind, id = D().GuidId(readable(UnitGUID and UnitGUID(unit)))
	if kind ~= "Creature" and kind ~= "Vehicle" then return nil end
	local name = D().NameOf(UnitName(unit))
	if not name then return nil end
	return id, name
end

-- -> on (true: added, false: taken off; nil: nothing to add), the name shown.
function Rares.ToggleWatch(id, name)
	local had = Rares.WatchedKey(id, name)
	if had then
		local t = Rares.Get("watch")
		local shown = (type(t) == "table" and t[had]) or name or had
		Rares.Watch(had, nil)
		return false, shown
	end
	local key = Rares.WatchKey(id, name)
	if not key then return nil end
	Rares.Watch(key, name or key)
	return true, name or key
end

function Rares.SayWatch(on, name)
	if on == nil then return end
	if on then
		ns.Print(format(L["%s is on the watch list: it stays in the target list, and its row turns green when one is close."], tostring(name)))
	else
		ns.Print(format(L["%s is off the watch list."], tostring(name)))
	end
end

-- The unit on the list or off it, said in chat. -> on, or nil for a unit that
-- is no creature.
function Rares.WatchUnit(unit)
	local id, name = Rares.UnitCreature(unit)
	if not name then return nil end
	local on, shown = Rares.ToggleWatch(id, name)
	Rares.SayWatch(on, shown)
	-- In sight now: its row is green at once.
	if on and D().Unit then D().Unit(unit, "target") end
	return on
end

---------------------------------------------------------------------------
-- The alert
---------------------------------------------------------------------------

local alerted = {} -- watch key -> clock()

-- A watched creature newly in sight (Rares.Sighting). -> whether it said so.
function Rares.WatchAlert(s)
	if not Rares.Get("watchAlert") or s.dead or ns.Hidden() then return false end
	if ns.Compat.InCombat() and not Rares.Get("combatAlerts") then return false end
	local key = Rares.WatchedKey(s.id, s.name)
	if not key then return false end
	local now = clock()
	local quiet = (tonumber(Rares.Get("cooldown")) or 0) * 60
	if alerted[key] and now - alerted[key] < quiet then return false end
	alerted[key] = now
	local text = format(L["%s is close."], s.name)
	if UIErrorsFrame and UIErrorsFrame.AddMessage then UIErrorsFrame:AddMessage(text, 0.5, 1, 0.5, 1) end
	ns.Notice(format(L["Watch list: %s is close."], s.name))
	if Rares.Get("watchSound") then Rares.PlaySoundOf(Rares.Get("soundKit")) end
	return true
end

---------------------------------------------------------------------------
-- The offer
---------------------------------------------------------------------------

local kills = {} -- watch key -> { clock(), ... } inside the window
local counted, countedN = {}, 0 -- guid -> true: each death counts once
local asked = {} -- watch key -> true: asked this session
local pending -- { id, name, key } waiting for the fight to end

local function never(key)
	local t = Rares.Get("watchNever")
	return type(t) == "table" and t[key] == true
end

local function setNever(key)
	local cur = Rares.Get("watchNever")
	local t = {}
	if type(cur) == "table" then for k, v in pairs(cur) do t[k] = v end end
	t[key] = true
	ns.Set("rares.watchNever", t)
end

-- Whether the target list names it already (a step's mob, a watched one).
local function listed(name)
	local B = ns.QoL and ns.QoL.Buttons
	return B and B.InTargetList and B.InTargetList(name) or false
end

local offer
local function showOffer()
	local p = pending
	if not p then return false end
	local W = ns.Widgets
	if ns.Compat.InCombat() or ns.Hidden() or not (W and W.Modal) then return false end
	if W.ModalShown and W.ModalShown() then return false end
	pending = nil
	if Rares.Watched(p.id, p.name) then return false end
	W.Modal({
		title = L["Watch list"], icon = "qol-target",
		text = format(L["You killed %d of %s in the last minute. Keep it in the target list? Its row turns green when one is close."], WATCH_KILLS, p.name),
		action = L["Watch it"], cancel = L["Not now"], alt = L["Never for this one"],
		onAccept = function()
			local on, shown = Rares.ToggleWatch(p.id, p.name)
			Rares.SayWatch(on, shown)
		end,
		onAlt = function() setNever(p.key) end,
	})
	return true
end
offer = showOffer

-- One kill of a creature at `now` (clock seconds). -> true when it asks (or
-- will, once the fight ends).
function Rares.CountKill(id, name, now)
	if not (Rares.Get("enabled") and Rares.Get("watchOffer")) then return false end
	local key = Rares.WatchKey(id, name)
	if not key or asked[key] or never(key) or Rares.Watched(id, name) or listed(name) then return false end
	local t = kills[key]
	if not t then
		t = {}
		kills[key] = t
	end
	t[#t + 1] = now
	while t[1] and now - t[1] > WATCH_WINDOW do table.remove(t, 1) end
	if #t < WATCH_KILLS then return false end
	kills[key], asked[key] = nil, true
	pending = { id = id, name = name, key = key }
	offer()
	return true
end

-- The target died: a kill when it was the player's (not tapped by others).
local function onTarget()
	if not (UnitIsDead and readable(UnitIsDead("target"))) then return end
	local guid = readable(UnitGUID and UnitGUID("target"))
	if not guid or counted[guid] then return end
	local id, name = Rares.UnitCreature("target")
	if not name then return end
	counted[guid] = true
	countedN = countedN + 1
	if countedN > 500 then counted, countedN = { [guid] = true }, 1 end
	if UnitIsTapDenied and readable(UnitIsTapDenied("target")) then return end
	Rares.CountKill(id, name, clock())
end
Rares.WatchOnTarget = onTarget

ns.RegisterEvent("UNIT_HEALTH", function(_, unit) if unit == "target" then onTarget() end end)
ns.RegisterEvent("PLAYER_TARGET_CHANGED", onTarget)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() if pending then ns.After(1, showOffer) end end)

-- Tests: forget the session's counts and answers.
function Rares.WatchReset()
	wipe(kills)
	wipe(counted)
	wipe(asked)
	wipe(alerted)
	countedN, pending = 0, nil
end

---------------------------------------------------------------------------
-- The target's right-click menu
---------------------------------------------------------------------------

local function addUnitMenu(_, root, data)
	if ns.Hidden() or not (Rares.Get("enabled") and Rares.Get("watchMenu")) then return end
	local unit = type(data) == "table" and type(data.unit) == "string" and data.unit or "target"
	local id, name = Rares.UnitCreature(unit)
	if not name then return end
	root:CreateDivider()
	local text = Rares.Watched(id, name) and L["Take off the target list (Polestar)"] or L["Add to the target list (Polestar)"]
	root:CreateButton(text, function() Rares.WatchUnit(unit) end)
end
Rares.AddUnitMenu = addUnitMenu

ns.OnLogin(function()
	if ns.GamepadUI() or not (Menu and Menu.ModifyMenu) then return end
	Menu.ModifyMenu("MENU_UNIT_TARGET", addUnitMenu)
end)
