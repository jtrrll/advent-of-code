app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stderr
import pf.Stdin
import pf.Stdout

main! = |args| {
	part = args.first()?
	match part {
		"1" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_1(input)?.to_str())
		}
		"2" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_2(input)?.to_str())
		}
		_ => {
			Stderr.line!("invalid part ${part.display()}: expected 1 or 2")?
			Err(Exit(1))
		}
	}
}

solve_part_1 : Str -> Try(U16, [InvalidWaypoint(Str), BadUtf8({ problem : Str.Utf8Problem, index : U64 })])
solve_part_1 = |program| {
	stops = program.to_utf8().map_try(|byte| Str.from_utf8([byte]))?
	route = stops.fold_try(
		{ at: "r", total: 0 },
		|progress, next| {
			distance = waypoint_distance(progress.at, next)?
			Ok({ at: next, total: progress.total + distance })
		},
	)?
	Ok(route.total)
}

expect solve_part_1("o") == Ok(1)
expect solve_part_1("ob") == Ok(4)
expect solve_part_1("obb") == Ok(10)
expect solve_part_1("obbv") == Ok(11)
expect solve_part_1("obbvb") == Ok(16)
expect solve_part_1("roygbv") == Ok(11)
expect solve_part_1("vbgyor") == Ok(30)
expect solve_part_1("vvvvvv") == Ok(35)

solve_part_2 : Str -> Try(U16, [InvalidWaypoint(Str), BadUtf8({ problem : Str.Utf8Problem, index : U64 })])
solve_part_2 = |program| {
	stops = program.to_utf8().map_try(|byte| Str.from_utf8([byte]))?
	rearranged = stops.sort_by_reversed(|stop| waypoint_distance("r", stop).ok_or(0))
	solve_part_1(Str.join_with(rearranged, ""))
}

expect solve_part_2("rybryb") == Ok(32)
expect solve_part_2("vrvbvg") == Ok(33)
expect solve_part_2("groovyyoyo") == Ok(55)
expect solve_part_2("roygbvroygbvroygbv") == Ok(103)

waypoint_distance : Str, Str -> Try(U16, [InvalidWaypoint(Str)])
waypoint_distance = |start, end| {
	position : Str -> Try(U16, [InvalidWaypoint(Str)])
	position = |waypoint| match waypoint {
		"r" => Ok(0)
		"o" => Ok(1)
		"y" => Ok(2)
		"g" => Ok(3)
		"b" => Ok(4)
		"v" => Ok(5)
		other => Err(InvalidWaypoint(other))
	}

	Ok((6 + position(end)? - position(start)? - 1).rem_by(6) + 1)
}

expect waypoint_distance("r", "o") == Ok(1)
expect waypoint_distance("o", "b") == Ok(3)
expect waypoint_distance("b", "b") == Ok(6)
expect waypoint_distance("v", "r") == Ok(1)
expect waypoint_distance("v", "b") == Ok(5)
expect waypoint_distance("x", "b") == Err(InvalidWaypoint("x"))
