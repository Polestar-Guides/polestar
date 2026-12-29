-- Sharing from a guide line's right-click menu (UI/GuideFrame.lua rowMenu),
-- beside "Link in chat" (ns.QuestLinkMenuItem). Nothing goes out by itself:
-- the share is a click on the game's own, and the step only fills the chat
-- box, for the player to send.
--
--   ns.ShareQuestMenuItem(questID) -> a W.ShowMenu row "Share with your party",
--     nil without a quest
--     The game's own share (Party.Share), whether or not the others run
--     Polestar. Greyed, its tip saying why, outside a party, for a quest not
--     in the log and for one the game won't share.
--   ns.StepChatMenuItem(goal) -> a W.ShowMenu row "Send this step to chat",
--     nil when the goal has no words
--   ns.StepChatText(goal) -> "<quest link>: Kill 8 Young Wolf (3/8) - Elwynn
--     Forest 48.0, 42.0", at most one chat message (MAX_BYTES); nil without
--     words. A line that names its quest ("Accept Wolves") has the link in the
--     name's place.

local ADDON, ns = ...

local L = ns.L

local MAX_BYTES = 255 -- the most a chat message carries
local ELLIPSIS = "\226\128\166"

-- A line's words as chat takes them: no colour codes, textures or line breaks,
-- and no square brackets, which the server allows only in real links.
local function plain(s)
	s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", "")
	s = s:gsub("|T.-|t", ""):gsub("|A.-|a", ""):gsub("|H.-|h(.-)|h", "%1"):gsub("|n", " ")
	s = s:gsub("[|%[%]]", ""):gsub("%s+", " ")
	return (s:gsub("^ ", ""):gsub(" $", ""))
end

-- At most n bytes of s, never half a UTF-8 character.
local function cut(s, n)
	if #s <= n then return s end
	n = n - #ELLIPSIS
	if n <= 0 then return "" end
	while n > 0 and s:byte(n + 1) >= 128 and s:byte(n + 1) < 192 do n = n - 1 end
	return s:sub(1, n) .. ELLIPSIS
end

function ns.StepChatText(goal)
	local C, UI = ns.Compat, ns.UI
	if type(goal) ~= "table" or type(goal.text) ~= "string" or C.IsSecret(goal.text) then return nil end
	local text = plain(goal.text)
	if text == "" then return nil end
	local before, after = "", ""
	local count = UI.GoalProgress(goal)
	if count then after = " (" .. count .. ")" end
	local place = goal.map and goal.x and UI.PlaceLocation(goal)
	if type(place) == "string" and not C.IsSecret(place) and place ~= "" then after = after .. " - " .. plain(place) end
	local quest = type(goal.quest) == "number" and ns.QuestChatText(goal.quest)
	if quest then
		local title = UI.QuestTitle(goal.quest) or (goal.subjectKind == "quest" and goal.subject) or nil
		title = type(title) == "string" and not C.IsSecret(title) and plain(title) or ""
		local from, to
		if title ~= "" then from, to = text:find(title, 1, true) end
		if not from then
			before = quest .. ": "
		elseif quest:find("|H", 1, true) then
			before, text = text:sub(1, from - 1) .. quest, text:sub(to + 1)
		end
	end
	return before .. cut(text, MAX_BYTES - #before - #after) .. after
end

-- Why quest q can't be shared now, or nil when it can.
local function cannotShare(q)
	local QL = C_QuestLog
	if not (IsInGroup and IsInGroup()) then return L["You're not in a party."] end
	if not ns.Compat.IsOnQuest(q) then return L["That quest isn't in your quest log."] end
	if QL and QL.IsPushableQuest and not QL.IsPushableQuest(q) then return L["The game doesn't let this quest be shared."] end
	return nil
end

function ns.ShareQuestMenuItem(questID)
	if type(questID) ~= "number" then return nil end
	local why = cannotShare(questID)
	return { text = L["Share with your party"], icon = "plus", disabled = why ~= nil,
		tip = why or L["Offers the quest to your party, as the quest log's Share button does. They don't need Polestar."],
		onClick = function()
			-- The party or the log may have changed while the menu was open.
			local now = cannotShare(questID)
			if now or not ns.Party.Share(questID) then ns.Print(now or L["The game doesn't let this quest be shared."]) end
		end }
end

function ns.StepChatMenuItem(goal)
	if not ns.StepChatText(goal) then return nil end
	return { text = L["Send this step to chat"], icon = "icon-talk",
		tip = L["Puts what to do and where in your chat box. Pick the channel and press Enter to send it."],
		-- The words as they are when picked: a count may move while the menu is open.
		onClick = function() ns.InsertInChat(ns.StepChatText(goal)) end }
end
