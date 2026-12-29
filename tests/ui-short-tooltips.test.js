'use strict';
// Short tooltips (ui.shortTooltips, on by default): the facts, one line of
// clicks, the rest while Shift is held; off, every line as before.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const setup = `
	uistub.install()
	function GameTooltip.IsOwned(self, f) return self.owner == f end
	stub.login()
	uistub.setGuide(uistub.elwynn, 3)
	local ns, GF = Polestar, Polestar.UI.GuideFrame
	GF.Update()
	local row
	for _, r in ipairs(GF.rows) do if r:IsShown() and type(r.psGoal) == "table" then row = r break end end
	local function strip(s) return (tostring(s):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
	local function shown()
		local c, out = Polestar.Widgets.CardShown(), {}
		if c then out[1] = strip(c.title) end
		for _, l in ipairs(c and c.lines or GameTooltip.lines) do out[#out + 1] = strip(l) end
		return out
	end
	local function shift(down)
		stub.keys.shift = down
		stub.fire("MODIFIER_STATE_CHANGED", "LSHIFT", down and 1 or 0)
	end
	local gate = { level = 44, short = false, needs = { "The Thirsty Goblin" } }
	ns.Engine.AcceptGate = function() return gate end
	ns.Unlocks = { For = function() return { next = { { title = "Sprinkle's Secret Ingredient", part = 3, of = 5 } },
		last = { title = "Noggenfogger Elixir", part = 5, rewards = { items = { { item = 8529, itemName = "Noggenfogger Elixir" } } } } } end }
	ns.Lookup = ns.Lookup or {}
	ns.Lookup.ChainTooltipText = function() return "Chain: 1 of 5" end
	ns.Lookup.ChainProgress = function() return { step = 1, total = 5 } end
	row.psGoal = { t = "accept", index = 1, text = "Accept \\226\\128\\156In Good Taste\\226\\128\\157", detail = "from Marin Noggenfogger", quest = 2606,
		subject = "In Good Taste", subjectKind = "quest", npc = 7564, npcName = "Marin Noggenfogger", map = 37, x = 51.7, y = 28.6, status = "active" }
`;
const run = (script) => runAddon({
	stubs: ['stub_ui.lua'],
	addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Quests/Quests.xml', 'UI/UI.xml'] }],
	script: setup + script,
}).emitted;

test('a quest step: the facts and one line of clicks; Shift adds the rest, and takes it away again', () => {
	const [short, more, back] = run(`
		stub.RunScript(row, "OnEnter")
		emit(shown())
		shift(true)
		emit(shown())
		shift(false)
		emit(shown())
	`);
	const text = short.join('\n');
	assert.equal(short[0], 'Accept “In Good Taste”');
	assert.match(short[1], /^Marin Noggenfogger · \S.*51\.7, 28\.6$/);
	assert.match(text, /Needs {2}The Thirsty Goblin/);
	assert.match(text, /Chain {2}Part 1 of 5, ends with “Noggenfogger Elixir”/);
	assert.match(text, /Reward {2}Noggenfogger Elixir, at the end/);
	assert.equal(short.length, 6, text);
	assert.match(short.at(-1), /^Click: arrow · .*Right-click: done or skip · Shift: more$/);
	assert.doesNotMatch(text, /2606|Requires level|Next|Middle-click/);
	assert.match(more.join('\n'), /Next {2}“Sprinkle's/);
	assert.match(more.join('\n'), /Requires level 44/);
	assert.match(more.join('\n'), /IDs {2}Quest 2606 · NPC 7564/);
	assert.match(more.join('\n'), /[Ss]hift-click: link in chat/);
	assert.doesNotMatch(more.join('\n'), /Shift: more/);
	assert.deepEqual(back, short);
});

test('a level the player is short of shows at once', () => {
	const [short] = run(`gate.short = true stub.RunScript(row, "OnEnter") emit(shown())`);
	assert.match(short.join('\n'), /Level {2}Requires level 44/);
});

test('with the setting off every line shows, Shift or not', () => {
	const [full, held] = run(`
		ns.Set("ui.shortTooltips", false)
		stub.RunScript(row, "OnEnter")
		emit(shown())
		shift(true)
		emit(shown())
	`);
	const text = full.join('\n');
	for (const l of ['Quest | In Good Taste  #2606', 'Chain: 1 of 5', 'NPC | Marin Noggenfogger  #7564', 'Level | Requires level 44',
		'Needs | The Thirsty Goblin', 'Final reward | Get: Noggenfogger Elixir', 'Click to point the arrow here', 'Right-click to tick it done or skip this quest']) {
		assert.ok(full.includes(l), `${l}\n--\n${text}`);
	}
	assert.doesNotMatch(text, /Click: arrow|Shift: more/);
	assert.deepEqual(held, full);
});

test('Shift writes nothing over a tooltip that is no longer ours', () => {
	const [lines] = run(`
		stub.RunScript(row, "OnEnter")
		stub.RunScript(row, "OnLeave")
		GameTooltip:SetOwner(UIParent, "ANCHOR_RIGHT")
		GameTooltip:SetText("another addon's")
		shift(true)
		emit(shown())
	`);
	assert.deepEqual(lines, ["another addon's"]);
});

test('the guide window: every row on the card, the line of who comes next and the folded note too', () => {
	const [out] = run(`
		local function on(f) stub.RunScript(f, "OnEnter") local c = Polestar.Widgets.CardShown() stub.RunScript(f, "OnLeave") return c and c.title or false, Polestar.Widgets.CardShown() == nil end
		local p = GF.parts
		ns.Set("ui.notesOpen", false)
		p.after.psNext = { name = "Senior Surveyor Fizzledowser", step = 29, title = "Hand in", place = { map = 37, x = 50.2, y = 27.5 } }
		p.tip.psNote, p.tip.psLine = "Further south.\\nIt lies below ground.", nil
		local out = {}
		out.after, out.afterGone = on(p.after)
		out.tip, out.tipGone = on(p.tip)
		out.foot, out.footGone = on(p.foot)
		emit(out)
	`);
	assert.deepEqual(out, { after: 'Senior Surveyor Fizzledowser', afterGone: true, tip: 'Guide note', tipGone: true, foot: out.foot, footGone: true });
	assert.match(out.foot, /steps done$/);
});

test('a note is short under the step\'s title, its warning in a block; all of it is on its card', () => {
	const [out, plain, open] = run(`
		local note = "North along the coast from the port: the raiders (44-45) have dug in on the slopes. Watch for Gul'gash on these cliffs."
		local real = ns.Engine.GetStepView
		ns.Engine.GetStepView = function(...) local v = real(...) if v then v.note = note end return v end
		local tip, person = GF.parts.tip, GF.parts.person
		local function look()
			local c = tip.Careful
			local _, rel = tip:GetPoint(1)
			return { text = tip.Text:GetText(), careful = c and c:IsShown() and c.Text:GetText() or nil, overGoals = rel == GF.parts.card, title = person:IsShown() }
		end
		GF.Update()
		local before = look()
		stub.RunScript(tip, "OnEnter")
		local c = ns.Widgets.CardShown()
		local card = c and { title = c.title, lines = {} }
		for i, l in ipairs(c and c.lines or {}) do card.lines[i] = strip(l) end
		tip:Click()
		stub.RunScript(tip, "OnLeave")
		emit({ before = before, card = card, after = look(), gone = ns.Widgets.CardShown() == nil })
		note = "Further south, the gear lies at the mouth of a hive.\\nCareful: Many bugs patrol the tunnels. They hit hard."
		GF.Update()
		emit(look())
		ns.Set("ui.notesOpen", true)
		GF.Update()
		emit(look())
	`);
	assert.deepEqual(out.before, { text: 'North along the coast from the port', careful: "Watch for Gul'gash on these cliffs.", overGoals: true, title: true });
	assert.equal(out.card.title, 'Guide note');
	assert.match(out.card.lines.join('\n'), /raiders \(44-45\) have dug in on the slopes\. Watch for/);
	assert.deepEqual(out.after, out.before, 'nothing moves under the mouse or a click');
	assert.equal(out.gone, true);
	assert.equal(plain.careful, 'Careful: Many bugs patrol the tunnels.');
	assert.equal(open.careful, 'Careful: Many bugs patrol the tunnels. They hit hard.');
});

test('one goal looks picked: the gold glyph is the arrow\'s row', () => {
	const [out] = run(`
		local shown = {}
		for _, r in ipairs(GF.rows) do if r:IsShown() and type(r.psGoal) == "table" then shown[#shown + 1] = r end end
		local a = ns.Theme and { ns.Theme.Color("accent") } or {}
		local function gold(r) local x = { r.Icon:GetVertexColor() } return math.abs(x[1] - a[1]) < 0.01 and math.abs(x[3] - a[3]) < 0.01 end
		local res = {}
		for pick = 1, #shown do
			for i, r in ipairs(shown) do r.psAimed, r.psArt = nil, nil r.psGoal.status = "active" GF.ShowMark(r, i == pick) end
			GF.GoldFollowsArrow()
			local n, at = 0, 0
			for i, r in ipairs(shown) do if gold(r) then n, at = n + 1, i end end
			res[pick] = { n = n, right = at == pick }
		end
		emit({ rows = #shown, res = res })
	`);
	assert.ok(out.rows >= 1);
	for (const r of out.res) assert.deepEqual(r, { n: 1, right: true });
});
