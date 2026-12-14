-- The party panel: a small movable panel with one row per party member who
-- runs Polestar (Quests/Party.lua, Party.Roster: those who have spoken it):
-- the name in its class colour, level and XP, the step they are on (or
-- "Other guide"), their Polestar release when it is not yours, what they still need of your live step, and whether they
-- are dead, far away or offline. Nothing shows without such a member. A
-- click on a row points the arrow at the member where the client gives
-- their place on the map (Party.PointAt). Opens by itself once a member's
-- Polestar is heard while party sync listens in a party, unless the player
-- closed it (party.panel false); hidden with the guide, and in combat when
-- the guide hides there. Toggled from the guide window's party line and
-- /polestar party (which says why when nothing can show yet; "/polestar
-- party debug" prints Party.Debug); its place is kept in party.panelPos.
-- "Sync to my guide" in its header (and /polestar party sync) asks the
-- party to move to your step (Party.RequestSync). Its scale, width, opacity,
-- type, ground and what it does in a fight or an instance are the player's
-- (trackers.party.*, Options > Trackers; PP.NewPanel/FillRows draw a sandbox
-- one for its preview).

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L

local PP = {}
UI.PartyPanel = PP

local WIDTH = 260
-- Its padding and head; the house look's own (Theme.House "sidePad",
-- "sideHead": the 4-point rhythm, the guide window's strip) read as the rows
-- are laid out.
local PAD = 10
local HEAD_H = 26
local DOT = "  \194\183  "
local REFRESH = 2 -- seconds between repaints while shown (dead, far, offline)

local F, ticker
local inCombat = false

local function hexOf(r, g, b)
	return ("|cff%02x%02x%02x"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

local function trackers() return UI.Trackers end

-- Its own rules first (Options > Trackers): inside an instance, kept or
-- hidden; in a fight, shown, faded or hidden as the player set it for the
-- panel, or as the guide window ("As the guide window": ui.combat "hide"
-- hides it too). TR.Allowed has no say on a fight under the guide's rule.
local function rulesHide()
	local TR = trackers()
	if TR and not TR.Allowed("party") then return true end
	local rule = TR and TR.Get("party", "combat") or "guide"
	return rule == "guide" and inCombat and ns.Get("ui.combat") == "hide"
end

-- The rows to show (Party.Roster), or false when the panel should not show.
local function wanted()
	if ns.LiteMode and ns.LiteMode() then return false end
	local P = ns.Party
	if not (ns.Get("party.panel") and P and P.IsLive and P.IsLive()) then return false end
	if not ns.GuideShown() then return false end
	if rulesHide() then return false end
	local list = P.Roster()
	return #list > 0 and list
end

-- The panel's width: the player's (Options > Trackers), else WIDTH.
local function width(p)
	return p and p.psWidth or WIDTH
end

local function row(F, i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, F)
	r:SetPoint("LEFT", F, "LEFT", PAD, 0)
	r:SetPoint("RIGHT", F, "RIGHT", -PAD, 0)
	W.Hover(r, 0.5)
	r.Name = W.Text(r, "label", "text")
	r.Name:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -3)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)
	r.Level = W.Text(r, "small", "textDim")
	r.Level:SetPoint("TOPRIGHT", r, "TOPRIGHT", 0, -4)
	r.Level:SetJustifyH("RIGHT")
	r.Name:SetPoint("RIGHT", r.Level, "LEFT", -6, 0)
	r.Step = W.Text(r, "small", "textDim")
	r.Step:SetPoint("TOPLEFT", r.Name, "BOTTOMLEFT", 0, -2)
	r.Step:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Step:SetJustifyH("LEFT")
	r.Step:SetWordWrap(false)
	r.Needs = W.Text(r, "small", "textMuted")
	r.Needs:SetPoint("TOPLEFT", r.Step, "BOTTOMLEFT", 0, -2)
	r.Needs:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	r.Needs:SetJustifyH("LEFT")
	r.Needs:SetWordWrap(true)
	local TR = trackers()
	if TR then TR.AddText(F, { r.Name }, { r.Level, r.Step, r.Needs }) end
	if F.psSandbox then
		F.rows[i] = r
		return r
	end
	r:SetScript("OnClick", ns.Hook("click PartyPanel r", function(self)
		local P = ns.Party
		if self.psUnit and P and P.PointAt then P.PointAt(self.psUnit) end
	end))
	r:SetScript("OnEnter", function(self)
		local where = self.psUnit and ns.Compat.GetUnitMapPosition(self.psUnit)
		W.Tooltip(self, "ANCHOR_RIGHT", self.psName or "", {
			where and L["Click to point the arrow at them."] or L["The game doesn't say where they are (in an instance, or out of reach)."],
		})
	end)
	r:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	F.rows[i] = r
	return r
end

-- The panel's header on p: the live panel (a Maps.CompactFrame) or a sandbox
-- one for the options' preview (PP.NewPanel). Its size, type and ground are
-- the player's (Options > Trackers, UI/Looks/Trackers.lua).
local function dress(p, sandbox)
	local noop = function() end
	p.psSandbox = sandbox or nil
	p:SetWidth(WIDTH)
	p.Title = W.Text(p, "small", "textMuted")
	p.Title:SetPoint("TOPLEFT", p, "TOPLEFT", PAD, -8)
	p.Title:SetText(L["Party"])
	p.Close = W.IconButton(p, "close", 18, L["Close"], sandbox and noop or function() ns.Set("party.panel", false) end, 10)
	p.Close:SetPoint("TOPRIGHT", p, "TOPRIGHT", -4, -4)
	p.Sync = W.Button(p, "", sandbox and noop or function() ns.Party.RequestSync() end, { ghost = true, height = 18 })
	p.Sync.psTight = true
	W.SetButtonText(p.Sync, L["Sync to my guide"])
	p.Sync.psTip = L["Sync to my guide"]
	p.Sync.psTipLines = { L["Asks your party to move to your step. Each of them gets a prompt; nothing changes for anyone who declines."] }
	p.Sync:SetPoint("RIGHT", p.Close, "LEFT", -4, 0)
	p.CatchUpAction = W.Button(p, "", sandbox and noop or function()
		if ns.PartyCatchUp then ns.PartyCatchUp.PanelClick() end
	end, {ghost=true,height=18})
	p.CatchUpAction:Hide()
	p.rows = {}
	local TR = trackers()
	if TR then
		TR.Attach("party", p, { titles = { p.Title }, sandbox = sandbox,
			refresh = not sandbox and function() PP.Sync() end or nil,
			relayout = function(self)
				if self.psList then PP.FillRows(self, self.psList) elseif self == F then PP.Refresh() end
			end })
	end
	return p
end

local function build()
	if F then return end
	F = dress(ns.Maps.CompactFrame("PolestarPartyPanel", "party.panelPos", "TOPLEFT", 280, -220))
	-- The guide window's party line keeps only the wait while this shows
	-- (GF.UpdateParty), so it hears of each change.
	F:SetScript("OnShow", function() ns.Fire("PARTY_PANEL_TOGGLED") end)
	F:SetScript("OnHide", function()
		if ticker then
			ticker:Cancel()
			ticker = nil
		end
		ns.Fire("PARTY_PANEL_TOGGLED")
	end)
end

-- A sandbox panel for the options' preview, and its rows for a made-up roster.
function PP.NewPanel(parent)
	local p = CreateFrame("Frame", nil, parent)
	p.psLight = true
	Theme.Skin(p, "window")
	return dress(p, true)
end

-- The row texts of a Party.Roster entry: name (class colour), level line,
-- step line, needs line or nil.
function PP.RowText(e)
	local name = e.name
	local r, g, b
	if e.class then r, g, b = Theme.ClassColor(e.class) end
	if r then name = hexOf(r, g, b) .. name .. "|r" end
	local level = e.level and L["Level %d"]:format(e.level) or ""
	if e.xp then level = level .. DOT .. L["%d%% XP"]:format(e.xp) end
	-- Boosted Rest (their "2B|"), unless the player turned the status off.
	local Q = ns.QoL
	if e.rest and not (Q and Q.On and not Q.On("boostedRest")) then
		-- Minutes rounded up, to the millisecond first (a frame clock a hair past the minute adds none).
		local rest = e.rest == true and L["Boosted Rest"] or L["Boosted Rest %dm"]:format(math.ceil(math.floor(e.rest * 1000 + 0.5) / 60000))
		level = level ~= "" and (level .. DOT .. rest) or rest
	end
	local parts = {}
	if e.step then
		parts[#parts + 1] = e.step
	elseif e.otherGuide then
		parts[#parts + 1] = L["Other guide"]
	end
	-- Another Polestar release (Party.Roster's version): guides can differ.
	if e.version then parts[#parts + 1] = L["Polestar %s"]:format(e.version) end
	if e.offline then parts[#parts + 1] = L["Offline"] end
	if e.dead then parts[#parts + 1] = L["Dead"] end
	if e.far then parts[#parts + 1] = L["Far away"] end
	local needs = {}
	for i, n in ipairs(e.needs or {}) do needs[i] = n.what .. " " .. n.cur .. "/" .. n.max end
	return name, level, table.concat(parts, DOT), #needs > 0 and L["Still needs: %s"]:format(table.concat(needs, DOT)) or nil
end

-- Panel p's rows for roster `list` (Party.Roster's entries).
-- Catch-up is a tab-like view of the current Party panel, not a new window.
local CATCH_PAGE = 3
local function catchUpView(p)
	if rawget(p,"CatchUpView") then return p.CatchUpView end
	local v=CreateFrame("Frame",nil,p)
	p.CatchUpView=v
	v.Back=W.Button(v,L["Back"],function() ns.PartyCatchUp.ClosePreview() end,{ghost=true,height=18})
	v.Back.psTight=true
	W.SetButtonText(v.Back,L["Back"])
	v.Back:SetPoint("RIGHT",p.Close,"LEFT",-4,0)
	v.Target=W.Text(v,"label","text")
	v.Target:SetPoint("TOPLEFT",v,"TOPLEFT",0,0)
	v.Target:SetPoint("RIGHT",v,"RIGHT",0,0)
	v.Target:SetWordWrap(true)
	v.Status=W.Text(v,"small","textDim")
	v.Status:SetPoint("TOPLEFT",v.Target,"BOTTOMLEFT",0,-6)
	v.Status:SetPoint("RIGHT",v,"RIGHT",0,0)
	v.Status:SetWordWrap(true)
	v.Summary=W.Text(v,"small","textDim")
	v.Summary:SetPoint("TOPLEFT",v.Status,"BOTTOMLEFT",0,-4)
	v.Rows={}
	for i=1,CATCH_PAGE do
		local r=CreateFrame("Frame",nil,v)
		v.Rows[i]=r
		r.Title=W.Text(r,"label","text")
		r.Title:SetPoint("TOPLEFT",r,"TOPLEFT",0,0)
		r.Title:SetPoint("RIGHT",r,"RIGHT",0,0)
		r.Title:SetWordWrap(true)
		r.Detail=W.Text(r,"small","textDim")
		r.Detail:SetPoint("TOPLEFT",r.Title,"BOTTOMLEFT",0,-2)
		r.Detail:SetPoint("RIGHT",r,"RIGHT",0,0)
		r.Detail:SetWordWrap(true)
	end
	local function move(n)
		v.page=v.page+n
		PP.Refresh()
	end
	v.Prev=W.Button(v,L["Prev"],function() move(-1) end,{ghost=true,height=20})
	v.Next=W.Button(v,L["Next"],function() move(1) end,{ghost=true,height=20})
	v.Page=W.Text(v,"small","textDim")
	v.Details=W.Button(v,L["Quest details"],function()
		v.details=not v.details
		PP.Refresh()
	end,{ghost=true,height=18})
	v.Details.psTight=true
	v.Accept=W.Button(v,L["Start catch-up"],function() ns.PartyCatchUp.Command("accept") end,{ghost=true,height=18})
	v.Accept.psTight=true
	v.Accept.psTip=L["Open a temporary guide tab"]
	v.Accept.psTipLines={L["Both players open temporary tabs. The leader follows your quest progress."],L["Your main guide stays unchanged."]}
	v:Hide()
	local G=ns.Gamepad
	if G and G.Register then
		G.Register(v, {
			rows=function()
				local controls={v.Back,v.Details}
				if v.Prev:IsEnabled() then controls[#controls+1]=v.Prev end
				if v.Next:IsEnabled() then controls[#controls+1]=v.Next end
				if v.Accept:IsEnabled() then controls[#controls+1]=v.Accept end
				return controls
			end,
			back=function() ns.PartyCatchUp.ClosePreview() end,
			backLabel=L["Back to party"],
		})
	end
	local TR=trackers()
	if TR then
		TR.AddText(p,{v.Target},{v.Status,v.Summary,v.Page})
		for _,r in ipairs(v.Rows) do TR.AddText(p,{r.Title},{r.Detail}) end
	end
	return v
end

local function fillCatchUp(p, model, pad, y, w)
	local v=catchUpView(p)
	if v.model~=model then v.model,v.page,v.details=model,1,false end
	local pages=math.max(1,math.ceil(#model.rows/CATCH_PAGE))
	v.page=math.max(1,math.min(v.page,pages))
	v:ClearAllPoints()
	v:SetPoint("TOPLEFT",p,"TOPLEFT",pad,-y)
	v:SetPoint("RIGHT",p,"RIGHT",-pad,0)
	v.Target:SetText(model.label)
	local summary=model.summary or L["%d quests / %d blocked"]:format(model.count,model.blocks)
	local status,body=summary:match("^([^\n]+)\n(.*)$")
	v.Status:SetText(status or "")
	W.Color(v.Status,model.blocks>0 and "warning" or "text")
	summary=body or summary
	v.Summary:SetText(model.byHint and (summary.."\n"..L["Matched by quest in your copy."]) or summary)
	v.Summary:SetWidth(w-pad*2)
	v.Summary:SetWordWrap(true)
	local prev, gap=v.Summary,9
	local h=24+v.Target:GetStringHeight()+v.Status:GetStringHeight()+v.Summary:GetStringHeight()
	for i,r in ipairs(v.Rows) do
		local data=v.details and model.rows[(v.page-1)*CATCH_PAGE+i]
		if data then
			r:SetWidth(w-pad*2)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT",prev,"BOTTOMLEFT",0,-gap)
			r.Title:SetText(data.title)
			W.Color(r.Title,data.blocked and "warning" or "text")
			r.Detail:SetText(data.detail..(data.location and (" / "..data.location) or ""))
			local rh=r.Title:GetStringHeight()+r.Detail:GetStringHeight()+3
			r:SetHeight(rh)
			r:Show()
			h=h+rh+gap
			prev,gap=r,7
		else r:Hide() end
	end
	v.Details:SetPoint("TOPLEFT",prev,"BOTTOMLEFT",-8,-8)
	W.SetButtonText(v.Details,v.details and L["Hide quest details"] or L["Quest details"])
	v.Page:SetText(("%d / %d"):format(v.page,pages))
	v.Prev:SetPoint("TOPLEFT",v.Details,"BOTTOMLEFT",0,-4)
	v.Page:SetPoint("LEFT",v.Prev,"RIGHT",5,0)
	v.Next:SetPoint("LEFT",v.Page,"RIGHT",5,0)
	local paginate=v.details and pages>1
	v.Prev:SetShown(paginate)
	v.Next:SetShown(paginate)
	v.Page:SetShown(paginate)
	v.Prev:SetEnabled(paginate and v.page>1)
	v.Next:SetEnabled(paginate and v.page<pages)
	v.Accept:SetPoint("TOPLEFT",paginate and v.Prev or v.Details,"BOTTOMLEFT",0,-6)
	W.SetButtonText(v.Accept,model.actionLabel or L["Start catch-up"])
	v.Accept:SetEnabled(model.count>0)
	if paginate then h=h+24 end
	v:SetHeight(h+48)
	p:SetHeight(y+v:GetHeight()+pad)
	v:Show()
end

function PP.FillRows(F, list)
	if F.psSandbox then F.psList = list end
	local w = width(F)
	local pad = Theme.House("sidePad") or PAD
	local y = Theme.House("sideHead") or HEAD_H
	F.Title:SetPoint("TOPLEFT", F, "TOPLEFT", pad, -8)
	local model=not F.psSandbox and ns.PartyCatchUp and ns.PartyCatchUp.CurrentPreview()
	F.Sync:SetShown(not model)
	if model then
		F.Title:SetText(L["Catch Up"])
		if rawget(F,"Route") then F.Route:Hide() end
		if rawget(F,"RouteAction") then F.RouteAction:Hide() end
		F.CatchUpAction:Hide()
		for _,r in ipairs(F.rows) do r:Hide() end
		fillCatchUp(F,model,pad,y,w)
		return
	end
	F.Title:SetText(L["Party"])
	if rawget(F,"CatchUpView") then F.CatchUpView:Hide() end
	if F.CatchUpAction then
		local label = not F.psSandbox and ns.PartyCatchUp and ns.PartyCatchUp.PanelLabel()
		F.CatchUpAction:SetShown(label and true or false)
		if label then
			W.SetButtonText(F.CatchUpAction,label)
			F.CatchUpAction:SetPoint("TOPLEFT",F,"TOPLEFT",pad,-y)
			y=y+22
		end
	end
	for i, e in ipairs(list) do
		local r = row(F, i)
		local name, level, step, needs = PP.RowText(e)
		r.psUnit, r.psName = e.unit, e.name
		r.Name:SetText(name)
		r.Level:SetText(level)
		r.Step:SetText(step or "")
		local hasStep = step ~= nil and step ~= ""
		r.Step:SetShown(hasStep)
		UI.SetCounted(r.Needs, needs or "")
		r.Needs:SetShown(needs ~= nil)
		r.Needs:SetWidth(w - pad * 2)
		UI.FitCounts(r.Needs)
		-- The needs line hangs under the step line only while that shows: a
		-- hidden region still holds its place in an anchor chain, and an empty
		-- one may keep a line's height, which the row's height below leaves out.
		r.Needs:SetPoint("TOPLEFT", hasStep and r.Step or r.Name, "BOTTOMLEFT", 0, -2)
		local h = 6 + r.Name:GetStringHeight()
		if hasStep then h = h + 2 + r.Step:GetStringHeight() end
		if r.Needs:IsShown() then h = h + 2 + r.Needs:GetStringHeight() end
		h = math.floor(h + 4 + 0.5)
		r:SetHeight(h)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F, "TOPLEFT", pad, -y)
		r:SetPoint("RIGHT", F, "RIGHT", -pad, 0)
		r:Show()
		y = y + h + 2
	end
	for i = #list + 1, #F.rows do F.rows[i]:Hide() end
	F:SetHeight(math.floor(y + pad - 2 + 0.5))
end

-- Repaint the rows from Party.Roster (`list`: one just read); without a row,
-- the panel hides.
local function refresh(list)
	if not (F and F:IsShown()) then return end
	list = list or ns.Party.Roster()
	if #list == 0 then return F:Hide() end
	PP.FillRows(F, list)
end
-- The ticker and STEP_CHANGED pass arguments of their own: never a list.
function PP.Refresh() refresh(nil) end

-- Show or hide as the settings, the group, the guide and a fight say.
function PP.Sync()
	local list = wanted()
	if not list then
		if F then F:Hide() end
		return
	end
	build()
	F:Show()
	refresh(list)
	if not ticker and C_Timer and C_Timer.NewTicker then ticker = ns.NewTicker(REFRESH, PP.Refresh) end
end

-- Why the panel cannot show now, or nil when it can.
local function whyNot()
	local P = ns.Party
	if not (ns.Get("party.share") or ns.Get("party.show")) then
		return L["Party sync is off: turn it on in Settings > Questing > Quests > Group."]
	end
	if not (P and P.IsLive and P.IsLive()) then return L["The party panel shows in a party (not a raid)."] end
	if not ns.GuideShown() then return L["The party panel shows with the guide window."] end
	if #P.Roster() == 0 then
		return L["No one else in your party has been heard running Polestar yet. The panel opens by itself as soon as someone is."]
	end
	if rulesHide() then
		local TR, C = trackers(), ns.Compat
		if TR and TR.Get("party", "instance") == "hide" and C.IsInInstance and C.IsInInstance() then
			return L["The party panel is hidden inside instances: Settings > Trackers > Party panel."]
		end
		return L["The party panel comes back after combat."]
	end
	return nil
end

-- The guide window's party line and /polestar party: an open panel closes
-- (and stays closed: party.panel false), a closed one opens, or it says why
-- it cannot yet. "/polestar party debug": Party.Debug's lines; "/polestar
-- party sync": Party.RequestSync.
function PP.Toggle(arg)
	if type(arg) == "string" and arg:lower() == "debug" then
		for _, line in ipairs(ns.Party.Debug()) do ns.Print(line) end
		return
	end
	if type(arg) == "string" and arg:lower() == "sync" then return ns.Party.RequestSync() end
	if type(arg)=="string" and arg:lower():match("^catchup") and ns.PartyCatchUp then
		return ns.PartyCatchUp.Command(arg:lower():match("^catchup%s+(%a+)%s*$"))
	end
	if F and F:IsShown() then return ns.Set("party.panel", false) end
	ns.Set("party.panel", true)
	if not (F and F:IsShown()) then
		local why = whyNot()
		if why then ns.Print(why) end
	end
end

function PP.Frame() return F end

local function onCombat()
	inCombat = true
	if F and F:IsShown() then PP.Sync() end
end
local function onPeace()
	inCombat = false
	if ns.Get("party.panel") then PP.Sync() end
end

-- Party sync listening (a party) or not: the combat events only then.
local function onLive(on)
	if on then
		inCombat = ns.Compat.InCombat and ns.Compat.InCombat() or false
		ns.RegisterEvent("PLAYER_REGEN_DISABLED", onCombat)
		ns.RegisterEvent("PLAYER_REGEN_ENABLED", onPeace)
	else
		ns.UnregisterEvent("PLAYER_REGEN_DISABLED", onCombat)
		ns.UnregisterEvent("PLAYER_REGEN_ENABLED", onPeace)
	end
	PP.Sync()
end

ns.On("PARTY_LIVE", onLive)
-- A member who speaks Polestar (or leaves) shows or hides the panel; a
-- member's XP alone comes as PARTY_PANEL (Party.lua panelChanged).
ns.On("PARTY_CATCHUP_INVITE", PP.Sync)
ns.On("PARTY_PROGRESS", PP.Sync)
ns.On("PARTY_PANEL", PP.Sync)
ns.On("STEP_CHANGED", PP.Refresh)
ns.On("SETTING_CHANGED", function(path)
	if path == "party.panelPos" then
		if F then F.Place() end
	elseif path == "" or path == "party" or path == "party.panel" or path == "party.show" or path == "party.share" or path == "ui.shown" or path == "ui.combat" then
		PP.Sync()
	end
end)
ns.On("GUIDE_SHOWN", PP.Sync) -- an instance hide (ns.GuideShown)
ns.OnLogin(PP.Sync)

ns.RegisterCommand("party", PP.Toggle, L["Show or hide the party panel"])
