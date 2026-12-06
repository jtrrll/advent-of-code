app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stderr
import pf.Stdin
import pf.Stdout

main! = |args| {
	part = args.first()?
	match part {
		"1" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_1(parse_map(input)?).to_str())
		}
		"2" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_2(parse_map(input)?).to_str())
		}
		_ => {
			Stderr.line!("invalid part ${part.display()}: expected 1 or 2")?
			Err(Exit(1))
		}
	}
}

solve_part_1 : List(List(Bool)) -> U64
solve_part_1 = |grid| {
	is_tree : U64, U64 -> Bool
	is_tree = |x, y| grid.get(y).ok_or([]).get(x).ok_or(False)
	sides = List.from_iter(U64.to(1, grid.len()).iter())
	count_squares : U64, U64 -> U64
	count_squares = |x, y| {
		sides.count_if(
			|side| is_tree(x, y) and is_tree(x + side, y) and is_tree(x, y + side) and is_tree(x + side, y + side),
		)
	}
	grid.map_with_index(|row, y| row.map_with_index(|_cell, x| count_squares(x, y)).sum()).sum()
}

expect {
	map =
		\\#...#
		\\.....
		\\.....
		\\.....
		\\#...#
	grid = parse_map(map)?
	solve_part_1(grid) == 1
}

expect {
	map =
		\\.#..#
		\\.....
		\\.....
		\\.#..#
		\\.....
	grid = parse_map(map)?
	solve_part_1(grid) == 1
}

expect {
	map =
		\\.....
		\\.....
		\\.##..
		\\.##..
		\\.....
	grid = parse_map(map)?
	solve_part_1(grid) == 1
}

expect {
	map =
		\\#.###
		\\.##.#
		\\##.##
		\\.#.#.
		\\.##.#
	grid = parse_map(map)?
	solve_part_1(grid) == 1
}

expect {
	map =
		\\#..#
		\\.##.
		\\.##.
		\\#..#
	grid = parse_map(map)?
	solve_part_1(grid) == 2
}

expect {
	map =
		\\#...#
		\\.....
		\\..#.#
		\\.....
		\\#.#.#
	grid = parse_map(map)?
	solve_part_1(grid) == 2
}

expect {
	map =
		\\#...#..
		\\.......
		\\..#...#
		\\.......
		\\#...#..
		\\.......
		\\..#...#
	grid = parse_map(map)?
	solve_part_1(grid) == 2
}

expect {
	map =
		\\.##..
		\\.##.#
		\\.....
		\\#.##.
		\\..##.
	grid = parse_map(map)?
	solve_part_1(grid) == 2
}

expect {
	map =
		\\#.#.#
		\\.....
		\\#.#.#
		\\.....
		\\#.#.#
	grid = parse_map(map)?
	solve_part_1(grid) == 5
}

expect {
	map =
		\\#####
		\\#####
		\\#####
		\\#####
		\\#####
	grid = parse_map(map)?
	solve_part_1(grid) == 30
}

solve_part_2 : List(List(Bool)) -> U64
solve_part_2 = |grid| {
	is_tree : U64, U64 -> Bool
	is_tree = |x, y| grid.get(y).ok_or([]).get(x).ok_or(False)
	side_pairs : U64 -> List((U64, U64))
	side_pairs = |size| {
		x_sides = List.from_iter(U64.to(1, size).iter())
		y_sides = List.from_iter(U64.until(0, size).iter()).rev()
		List.map2(x_sides, y_sides, |x_side, y_side| (x_side, y_side))
	}
	candidates = List.from_iter(U64.to(1, grid.len()).iter()).join_map(side_pairs)
	count_squares : U64, U64 -> U64
	count_squares = |x, y| {
		candidates.count_if(
			|(x_side, y_side)| is_tree(x + x_side, y) and is_tree(x + x_side + y_side, y + x_side) and is_tree(x + y_side, y + x_side + y_side) and is_tree(x, y + y_side),
		)
	}
	grid.map_with_index(|row, y| row.map_with_index(|_cell, x| count_squares(x, y)).sum()).sum()
}

expect {
	map =
		\\#...#
		\\.....
		\\.....
		\\.....
		\\#...#
	grid = parse_map(map)?
	solve_part_2(grid) == 1
}

expect {
	map =
		\\.#...
		\\....#
		\\.....
		\\#....
		\\...#.
	grid = parse_map(map)?
	solve_part_2(grid) == 1
}

expect {
	map =
		\\..#..
		\\.....
		\\#...#
		\\.....
		\\..#..
	grid = parse_map(map)?
	solve_part_2(grid) == 1
}

expect {
	map =
		\\....#..
		\\.......
		\\#......
		\\.......
		\\......#
		\\.......
		\\..#....
	grid = parse_map(map)?
	solve_part_2(grid) == 1
}

expect {
	map =
		\\#..#..#
		\\.......
		\\.......
		\\#..#..#
		\\.......
		\\.......
		\\#..#..#
	grid = parse_map(map)?
	solve_part_2(grid) == 6
}

expect {
	map =
		\\..#....
		\\....#..
		\\.#....#
		\\...#...
		\\#....#.
		\\..#....
		\\....#..
	grid = parse_map(map)?
	solve_part_2(grid) == 6
}

expect {
	map =
		\\#.###
		\\.##.#
		\\##.##
		\\.#.#.
		\\.##.#
	grid = parse_map(map)?
	solve_part_2(grid) == 5
}

expect {
	map =
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######
	grid = parse_map(map)?
	solve_part_2(grid) == 196
}

parse_map : Str -> Try(List(List(Bool)), [InvalidCell(U8), MalformedMap])
parse_map = |map| {
	grid = map.split_on("\n").map_try(
		|row| row.to_utf8().map_try(
			|cell| match cell {
				'#' => Ok(True)
				'.' => Ok(False)
				invalid => Err(InvalidCell(invalid))
			},
		),
	)?
	width = grid.first().map_ok(List.len).ok_or(0)
	if grid.all(|row| row.len() == width) {
		Ok(grid)
	} else {
		Err(MalformedMap)
	}
}
