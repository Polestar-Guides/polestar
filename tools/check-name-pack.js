'use strict';
// After forge data names, or against the unpacked release. Read data only.
// node tools/check-name-pack.js addon/Polestar_zhCN/Names.lua data/i18n/names-observed/zhCN.json [PR ...]
// Without PR numbers, checks every record in the supplied selection. Use a subset for a release gate:
// an observed id can be unused or superseded by a higher-priority source.
const fs = require('node:fs');

function readPack(text) {
	const names = new Map();
	let chunk;
	for (const line of text.replace(/^\uFEFF/, '').split(/\r?\n/)) {
		const header = /^R\("(\w+)", (\d+), (\d+), \[\[$/.exec(line);
		if (header) {
			if (chunk) throw Error('Unclosed name chunk');
			chunk = { kind: header[1], lo: Number(header[2]), hi: Number(header[3]), last: 0 };
		} else if (line === ']])') {
			if (!chunk || chunk.last !== chunk.hi) throw Error('Unexpected chunk end');
			chunk = null;
		} else if (chunk && line) {
			const row = /^([1-9]\d*)\t([^\t]+)$/.exec(line);
			const id = row && Number(row[1]);
			if (!id || id <= chunk.last || id > chunk.hi || (!chunk.last && id !== chunk.lo)) throw Error('Invalid name row');
			const key = chunk.kind + ':' + id;
			if (names.has(key)) throw Error('Duplicate ' + key);
			names.set(key, decodeURIComponent(row[2]));
			chunk.last = id;
		} else if (/^R\(|^\d+\t/.test(line)) throw Error('Unrecognized name chunk');
	}
	if (chunk || !names.size) throw Error('Incomplete name pack');
	return names;
}

function check(names, input, refs = []) {
	const unmatched = new Set(refs);
	const seen = new Set();
	const report = { checked: 0, matched: 0, missing: [], different: [] };
	for (const { token, name, ref } of input.names) {
		if (refs.length && !refs.includes(String(ref))) continue;
		unmatched.delete(String(ref));
		if (!/^[a-z]+:[1-9]\d*$/.test(token) || typeof name !== 'string' || !name.trim() || seen.has(token)) {
			throw Error('Invalid or duplicate expectation ' + token);
		}
		seen.add(token);
		report.checked++;
		if (!names.has(token)) report.missing.push({ token, expected: name });
		else if (names.get(token) !== name) report.different.push({ token, expected: name, actual: names.get(token) });
		else report.matched++;
	}
	if (!report.checked || unmatched.size) throw Error('Empty selection or unknown references ' + [...unmatched].join(', '));
	return report;
}

if (require.main === module) {
	try {
		const [pack, data, ...refs] = process.argv.slice(2);
		if (!pack || !data) throw Error('Usage: node tools/check-name-pack.js Names.lua expectations.json [PR ...]');
		const report = check(readPack(fs.readFileSync(pack, 'utf8')), JSON.parse(fs.readFileSync(data, 'utf8')), refs);
		console.log(JSON.stringify(report, null, 2));
		if (report.checked !== report.matched) process.exitCode = 1;
	} catch (err) {
		console.error(err.message);
		process.exitCode = 2;
	}
}
module.exports = { check, readPack };
