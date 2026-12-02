def padded-day [day: int]: nothing -> string {
    $day | into string | fill --alignment right --character 0 --width 2
}

def input-path [year: int, day: int]: nothing -> path {
    let cache_home = $env.XDG_CACHE_HOME? | default ($nu.home-dir | path join .cache)
    $cache_home | path join advent-of-code ($year | into string) $"(padded-day $day).txt"
}

def fetch-input [year: int, day: int]: nothing -> string {
    let path = input-path $year $day
    if not ($path | path exists) {
        mkdir ($path | path dirname)
        ^aoc download --quiet --input-only --year $year --day $day --input-file $path
    }
    open --raw $path
}

def run-part [program: string, part: int, input: string]: nothing -> string {
    let result = $input | ^$program ($part | into string) | complete
    if $result.exit_code != 0 {
        error make { msg: $"($program) exited with code ($result.exit_code) on part ($part): ($result.stderr)" }
    }
    let answer = $result.stdout | str trim
    if ($answer | is-empty) {
        error make { msg: $"($program) printed no answer for part ($part)" }
    }
    $answer
}

def main [
    program: string
    year: int
    day: int
    --part (-p): int
]: nothing -> nothing {
    if $year < 2015 { error make { msg: $"year must be 2015 or later, got ($year)" } }
    if $day < 1 or $day > 25 { error make { msg: $"day must be between 1 and 25, got ($day)" } }
    if $part != null and $part not-in [1 2] { error make { msg: $"part must be 1 or 2, got ($part)" } }

    let input = fetch-input $year $day
    let parts = if $part == null { [1 2] } else { [$part] }

    for part in $parts {
        let answer = run-part $program $part $input
        print $"($year) day (padded-day $day) part ($part): ($answer)"
        let confirmation = input "Submit? [y/N] "
        if ($confirmation | str lowercase) in [y yes] {
            ^aoc submit --year $year --day $day $part $answer
        }
    }
}
