//! Apply the same reviewed boundaries to local edges, tile portals and explicit links.
use forge_nav::pack::cuts::{cuts, Cut};

pub fn for_map(map: u32) -> Vec<Cut> {
	cuts().into_iter().filter(|c| c.map == map).collect()
}

pub fn blocked(cuts: &[Cut], a: [f64; 3], b: [f64; 3]) -> bool {
	cuts.iter().any(|c| c.blocks(a, b))
}

/// Read the boundary rows written by emit.rs. When routing on an existing Lua pack,
/// use its boundaries just as TileStore does. The next build can have different cuts.
pub(crate) fn from_pack(map: u32, meta: &str) -> Result<Vec<Cut>, String> {
	let mut lines = meta.lines().map(str::trim);
	if !lines.any(|s| s == "cuts = {") {
		return Err(format!("router: missing cuts for map {map}"));
	}
	let mut out = Vec::new();
	for row in lines {
		if row == "}," {
			return Ok(out);
		}
		let bad = || format!("router: invalid cut on map {map}: {row}");
		let mut fields = row.strip_prefix('{').and_then(|s| s.strip_suffix("},")).ok_or_else(bad)?.split(',').map(str::trim);
		let mut number = || fields.next().and_then(|s| s.parse::<f64>().ok()).filter(|v| v.is_finite()).ok_or_else(bad);
		let a = (number()?, number()?);
		let b = (number()?, number()?);
		let z = (number()?, number()?);
		let wall = fields.next().and_then(|s| s.parse::<bool>().ok()).ok_or_else(bad)?;
		if fields.next().is_some() {
			return Err(bad());
		}
		out.push(Cut { id: format!("pack-{map}-{}", out.len()), map, a, b, z, wall });
	}
	Err(format!("router: unterminated cuts for map {map}"))
}

#[cfg(test)]
mod tests {
	use super::*;

	#[test]
	fn a_lua_pack_supplies_its_own_boundaries() {
		let cuts = from_pack(1, "cuts = {\n  { -1, 0, 1, 0, 10, 20, true },\n},").unwrap();
		assert_eq!(cuts.len(), 1);
		assert!(blocked(&cuts, [0., -1., 15.], [0., 1., 15.]));
		assert!(from_pack(1, "cuts = {\n},").unwrap().is_empty());
		assert!(from_pack(1, "cuts = {\n { 1, 2 },\n},").is_err());
		assert!(from_pack(1, "cuts = {\n").is_err());
	}

	#[test]
	fn thistlefur_faces_keep_the_descent_and_the_southern_approach() {
		let cuts = for_map(1);
		// The two uphill spans from the Ruins of Ordil'Aran (#6046).
		for (a, b, shoulder) in [([3280.21, -46.88, 112.40], [3279.79, -48.97, 114.63], [3275.47, -49.87, 118.04]), ([3275.75, -51.06, 118.22], [3274.68, -53.34, 120.18], [3274.31, -51.78, 120.08])] {
			assert!(blocked(&cuts, a, b));
			assert!(!blocked(&cuts, b, a));
			assert!(!blocked(&cuts, a, shoulder));
		}
	}

	#[test]
	fn swamp_temple_wall_only_blocks_the_upper_walk() {
		let cuts = for_map(0);
		let a = [-10588.758, -3173.360, 24.112];
		let b = [-10614.569, -3149.450, 29.035];
		assert!(blocked(&cuts, a, b) && blocked(&cuts, b, a));
		assert!(!blocked(&cuts, [a[0], a[1], 7.], [b[0], b[1], 7.]));
	}

	#[test]
	fn wall_applies_in_both_directions_only_on_its_floor() {
		let cuts = for_map(0);
		let a = [2900., -2620., 95.];
		let b = [2910., -2620., 95.];
		assert!(blocked(&cuts, a, b) && blocked(&cuts, b, a));
		assert!(!blocked(&cuts, [2900., -2620., 130.], [2910., -2620., 130.]));
		let cuts = for_map(1);
		let a = [3820., -4726., 225.];
		let b = [3820., -4729., 229.];
		assert!(blocked(&cuts, a, b) && !blocked(&cuts, b, a));
	}
}
