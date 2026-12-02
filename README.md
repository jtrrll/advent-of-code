# advent-of-code

jtrrll's [Advent of Code](https://adventofcode.com) solutions.

## Development

```shell
nix develop .#<language> --impure
```

## Checks

```shell
nix flake check --impure --print-build-logs
```

## Harness

Every solution is wrapped with the harness, which fetches the puzzle input, runs the solution against it, and offers to submit each answer.
The solution is invoked as `<program> <part>` with the input on stdin and prints its answer to stdout.

Authentication is handled by [aoc-cli](https://github.com/scarvalhojr/aoc-cli): set `ADVENT_OF_CODE_SESSION` or write your session cookie to `~/.adventofcode.session`.

## Solutions

Each solution lives in `solutions/<year>/<day>/<language>/`, where `<day>` is zero-padded (`01`–`25`), with a `package.nix` alongside its source.
The `package.nix` builds the program (see the contract above) and passes it through `mkSolution`, or through a language builder that does so, such as `mkHaskellSolution` or `mkRocSolution`.

Solutions are discovered automatically and `mkSolution` wraps them with the harness, so `solutions.<year>.<day>.<language>` fetches the input, runs the solution, and offers to submit.

```shell
nix run .#solutions.<year>.<day>.<language> [-- --part <1|2>]
```
