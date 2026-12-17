//! A displaced player joins the remaining walk around the Goldshire inn (#4956).
use forge_addontest::run::{stubs_dir, toc_files};
use forge_addontest::{emitted, Addon, RunAddon};

fn scene(case: &str) -> serde_json::Value {
	let mut nav = toc_files("Polestar_Nav").unwrap();
	nav.push(stubs_dir().join("rejoin_ground.lua"));
	let files = nav.iter().map(|p| p.to_string_lossy().into_owned()).collect();
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua", "stub_encoding.lua"],
		before: format!("require('rejoin_walk').setup('{case}')"),
		addons: vec![Addon::Files("Polestar_Nav".into(), files), Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: format!("emit(require('rejoin_walk').run('{case}') or true)"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn the_arrow_leads_around_the_inn_to_the_exact_goal() {
	let result = scene("arrive");
	assert_eq!(result["arrived"], true);
	assert_eq!(result["searches"], 2);
	assert!(result["frames"].as_u64().unwrap() > 3600);
	assert!(result["maxTurn"].as_f64().unwrap() < 120.0);
}

#[test]
fn changing_floor_or_route_style_releases_the_old_join() {
	scene("floor");
	scene("surface");
	scene("style");
}

#[test]
fn a_new_destination_cancels_the_sliced_recovery() {
	scene("retarget");
}

#[test]
fn the_ordinary_walk_takes_over_when_a_join_exhausts_its_budget() {
	scene("budget");
}

#[test]
fn the_ordinary_walk_goes_around_an_undercity_drop_in_the_uphill_direction() {
	scene("oneway");
}

#[test]
fn a_player_who_walks_ahead_while_recovery_runs_keeps_a_forward_bearing() {
	scene("moving");
}

#[test]
fn an_intermediate_travel_stop_cannot_aim_across_blocked_ground() {
	scene("clip");
}

#[test]
fn an_open_walk_keeps_a_visible_forward_aim_on_the_first_frame_without_a_new_search() {
	scene("open");
}

#[test]
fn a_player_without_client_height_can_still_rejoin_on_a_single_dry_floor() {
	scene("inferred");
}

#[test]
fn an_initial_floor_discovery_gets_a_checked_route_without_reusing_the_flat_search() {
	scene("initialFloor");
}

#[test]
fn a_rejoined_walk_keeps_the_turns_of_a_passage_and_its_progress() {
	scene("passage");
}

#[test]
fn a_player_in_a_surveyed_doorway_leaves_by_its_own_walk() {
	scene("door");
}
