{
  aoc-cli,
  lib,
  nushell,
  writeShellApplication,
}:
writeShellApplication {
  name = "aoc-harness";
  derivationArgs.version = "1.0.0";
  runtimeInputs = [
    aoc-cli
    nushell
  ];
  text = ''
    exec nu --no-config-file ${./harness.nu} "$@"
  '';

  meta = {
    description = "Run Advent of Code solutions against real puzzle inputs and submit their answers";
    longDescription = ''
      Downloads and caches the puzzle input for a given year and day with
      aoc-cli, runs a solution program against it once per part with the input
      on stdin, and prints each answer. Every answer is confirmed interactively
      before it is submitted to adventofcode.com.
    '';
    homepage = "https://github.com/jtrrll/advent-of-code";
    license = lib.licenses.mit;
    mainProgram = "aoc-harness";
    maintainers = [
      {
        github = "jtrrll";
        githubId = 77407057;
        name = "Jackson Terrill";
      }
    ];
    platforms = lib.platforms.unix;
    sourceProvenance = [ lib.sourceTypes.fromSource ];
  };
}
