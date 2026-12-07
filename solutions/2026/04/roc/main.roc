app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stderr
import pf.Stdin
import pf.Stdout

main! = |args| {
	part = args.first()?
	match part {
		"1" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_1(input.split_on("\n")).to_str())
		}
		"2" => {
			input = Str.from_utf8(Stdin.read_to_end!()?)?.trim()
			Stdout.line!(solve_part_2(Str.join_with(input.split_on("\n"), "")).to_str())
		}
		_ => {
			Stderr.line!("invalid part ${part.display()}: expected 1 or 2")?
			Err(Exit(1))
		}
	}
}

solve_part_1 : List(Str) -> U64
solve_part_1 = |barcodes| {
	barcodes.map(least_instructions).sum()
}

expect {
	input = ["rgbrgbrgbr", "?rv", "o??v???y", "??bg?v??", "??b?????", "???"]
	solve_part_1(input) == 16
}

solve_part_2 : Str -> U64
solve_part_2 = |barcode| {
	least_instructions(barcode)
}

expect solve_part_2("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r") == 16

equal_barcodes : List(U8), List(U8) -> Bool
equal_barcodes = |a, b| {
	a.len() == b.len() and List.map2(a, b, |x, y| x == y or x == '?' or y == '?').all(|matches| matches)
}

least_instructions : Str -> U64
least_instructions = |barcode| {
	chars = barcode.to_utf8()
	repeats_every : U64 -> Bool
	repeats_every = |size| {
		chars.chunks_of(size).fold_try(
			List.repeat('?', size),
			|pattern, chunk| {
				if equal_barcodes(pattern.take_first(chunk.len()), chunk) {
					Ok(
						List.map2(
							pattern,
							chunk,
							|known, next| if known == '?' {
								next
							} else {
								known
							},
						),
					)
				} else {
					Err(Mismatch)
				}
			},
		).is_ok()
	}
	List.from_iter(U64.to(1, chars.len()).iter()).fold_until(
		chars.len(),
		|shortest, size| {
			if repeats_every(size) {
				Break(size)
			} else {
				Continue(shortest)
			}
		},
	)
}
