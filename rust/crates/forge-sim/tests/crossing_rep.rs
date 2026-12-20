//! The first Felwood visit must earn Unfriendly before walking to Salfa or Donova.
mod common;

use forge_core::Faction;
use forge_sim::chain::events_from;
use forge_sim::order::{deliberate_together, keep_together, seed_order};
use forge_sim::run::{K_TURNIN, K_VISIT};
use forge_sim::seq::quest_steps;
use forge_sim::walks::Reputation;
use forge_sim::{compile_run, Model, NoWalks, Params, Step};
use forge_world::world::{Crossing, CrossingRep, Crossings, Node, Task};
use forge_world::Rules;
use serde_json::json;

const FELWOOD: u32 = 1448;
const WINTERSPRING: u32 = 1452;

fn felwood() -> Model {
	let mut w = common::world(Faction::Alliance);
	let start = w.starts.iter().find(|(r, _)| r == "Human").unwrap().1.pt;
	let mut pt = w.points[start as usize].clone();
	pt.map = FELWOOD;
	w.points[start as usize] = pt.clone();
	// The same region, close enough to try the short walk. No known taxis.
	let exit = w.points.len() as u32;
	pt.map = WINTERSPRING;
	pt.wx += 100.0;
	w.points.push(pt.clone());
	let donova = exit + 1;
	pt.wx += 500.0;
	w.points.push(pt.clone());
	let mut way = Crossing { id: "tunnel".into(), c: pt.c, a: (FELWOOD, 0., 0., 30.), b: (WINTERSPRING, 0., 0., 30.), one_way: false, rep: Some(CrossingRep { faction: 576, standing: 3 }) };
	// A second recording of the same passage cannot open the gate.
	let mut ways = vec![way.clone()];
	way.rep = None;
	ways.push(way);
	w.crossings = Crossings { ways, open: vec![(1440, FELWOOD)] };
	w.nodes = [start, donova].into_iter().map(|pt| Node { kind: "fp", taxi: None, name: String::new(), pt }).collect();
	w.taxi = vec![(0, 1, json!(600))];
	w.rides.clear();
	let base = w.quests.iter().find(|q| q.min_level <= 1. && q.pre.is_empty() && q.classes.is_none() && q.races.is_none()).unwrap().clone();
	w.quests = [8460, 8462, 8461, 8465, 3908]
		.into_iter()
		.map(|id| {
			let mut q = base.clone();
			q.id = id;
			q.accept = None;
			q.giver = start;
			q.ender = match id {
				8465 => exit,
				3908 => donova,
				_ => start,
			};
			q.objs.clear();
			q.tasks = if id == 8461 { vec![Task { pt: start, work: vec![], alts: vec![] }; 3] } else { vec![] };
			q
		})
		.collect();
	let rules = Rules::new(&w, "Human", None, false);
	let run = compile_run(&w, &rules, "Human", None, &[]).unwrap();
	Model::new(run, &Params::effective(None, None, &[]), &NoWalks)
}

#[test]
fn a_search_cannot_walk_through_the_tunnel_until_the_hand_in() {
	let model = felwood();
	let r = &model.run;
	assert!(r.rep_gates.required(WINTERSPRING, 1440).is_some());
	assert!(r.rep_gates.required(1440, FELWOOD).is_none());
	let mut ev = model.evaluator(&NoWalks);
	let cross = Step { kind: K_VISIT, q: 0, task: -1, pt: r.q_ender[r.q(8465).unwrap() as usize] };
	assert!(!ev.step(cross));
	for q in [8460, 8462] {
		for step in quest_steps(r, r.q(q).unwrap()) {
			assert!(ev.step(step));
		}
	}
	assert_eq!(ev.s.rep.timbermaw(), -3235);
	let mut steps = quest_steps(r, r.q(8461).unwrap());
	let turn_in = steps.pop().unwrap();
	for step in steps {
		assert!(ev.step(step));
	}
	assert!(!ev.step(cross));
	ev.journaling = true;
	let before = ev.mark();
	assert!(ev.step(turn_in));
	assert_eq!(ev.s.rep.timbermaw(), -2995);
	let after = ev.snapshot();
	assert!(ev.step(cross));
	ev.restore(&before);
	assert!(!ev.step(cross));
	ev.load(&after);
	assert!(ev.step(cross));
	ev.reset();
	assert!(!ev.step(cross));
}

#[test]
fn a_closed_tunnel_still_allows_a_known_flight() {
	let model = felwood();
	let r = &model.run;
	let mut ev = model.evaluator(&NoWalks);
	let cross = Step { kind: K_VISIT, q: 0, task: -1, pt: r.q_ender[r.q(3908).unwrap() as usize] };
	assert!(!ev.step(cross));
	ev.s.mask = 3;
	ev.s.d = ev.travel.matrix_for(ev.s.mask, false);
	assert!(ev.step(cross));
	assert_eq!(ev.s.flights, 1);
	assert!(!ev.s.rep.unfriendly());
}

#[test]
fn repair_the_old_seed_before_dropping_unreachable_quests() {
	let model = felwood();
	let mut ev = model.evaluator(&NoWalks);
	let events = events_from(&json!({"events":[
		{"t":"accept","q":3908},{"t":"accept","q":8460},{"t":"turnin","q":8460},
		{"t":"accept","q":8462},{"t":"turnin","q":8462},{"t":"accept","q":8461},
		{"t":"turnin","q":3908},{"t":"complete","q":8461},{"t":"turnin","q":8461},
		{"t":"accept","q":8465},{"t":"turnin","q":8465}
	]}));
	let seed = seed_order(&mut ev, &events, false);
	let r = &model.run;
	let order = keep_together(r, &seed, &deliberate_together(r)).0;
	let hand_ins: Vec<_> = order.steps.iter().filter(|s| s.kind == K_TURNIN).map(|s| r.q_id[s.q as usize]).collect();
	assert_eq!(hand_ins, [8460, 8462, 8461, 8465, 3908]);
}

#[test]
fn only_count_each_hand_in_once_and_allow_the_winterspring_alternative() {
	let mut rep = Reputation::default();
	for q in [8460, 8460, 8460, 8462] {
		rep.turn_in(q);
	}
	assert!(!rep.unfriendly());
	rep.turn_in(8464);
	assert!(rep.unfriendly());
}
