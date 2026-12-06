app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stderr
import pf.Stdin
import pf.Stdout

main! = |args| {
    part = args.first()?
    match part {
        "1" => {
            input = Str.from_utf8(Stdin.read_to_end!()?)?
            numbers = input.trim().split_on("\n").map_try(U64.from_str)?
            Stdout.line!(solve_part_1(numbers).to_str())
        }
        "2" => {
            input = Str.from_utf8(Stdin.read_to_end!()?)?
            numbers = input.trim().split_on("\n").map_try(U64.from_str)?
            Stdout.line!(solve_part_2(numbers).to_str())
        }
        _ => {
            Stderr.line!("invalid part ${part.display()}: expected 1 or 2")?
            Err(Exit(1))
        }
    }
}

solve_part_1 : List(U64) -> U64
solve_part_1 = |numbers| {
    counts = numbers.fold(Dict.empty(), |acc, num| {
        acc.update(num, |existing| match existing {
            Ok(count) => Ok(count + 1)
            Err(Missing) => Ok(1)
        })
    })
    counts
        .to_list().sort_by_reversed(|(_, count)| count).take_first(3)
        .fold(1, |product, (num, _)| product * num)
}

expect {
    numbers = [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76]
    solve_part_1(numbers) == 186276
}

solve_part_2 : List(U64) -> U64
solve_part_2 = |numbers| {
    counts = numbers.fold(Dict.empty(), |acc, num| {
        acc.update(num, |existing| match existing {
            Ok(count) => Ok(count + 1)
            Err(Missing) => Ok(1)
        })
    })
    counts
        .to_list().sort_by(|(_, count)| count).take_first(3)
        .fold(1, |product, (num, _)| product * num)
}

expect {
    numbers = [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76]
    solve_part_2(numbers) == 193050
}
