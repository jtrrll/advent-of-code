{
  aoc-harness,
  day,
  language,
  lib,
  makeWrapper,
  stdenvNoCC,
  year,
}:
{
  pname ? "aoc-${toString year}-${lib.fixedWidthNumber 2 day}-${language}",
  version,
  program,
}:
assert lib.assertMsg (year >= 2015) "year must be 2015 or later, got ${toString year}";
assert lib.assertMsg (day >= 1 && day <= 25) "day must be between 1 and 25, got ${toString day}";
assert lib.assertMsg (program.meta ? mainProgram) "${program.name} must set meta.mainProgram";
stdenvNoCC.mkDerivation {
  inherit pname version;
  dontUnpack = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    makeWrapper ${lib.getExe aoc-harness} $out/bin/${pname} \
      --add-flags ${lib.escapeShellArg "${lib.getExe program} ${toString year} ${lib.fixedWidthNumber 2 day}"}
  '';
  meta = {
    description = "Run the ${language} solution for ${toString year} day ${lib.fixedWidthNumber 2 day} with aoc-harness";
    mainProgram = pname;
    platforms = program.meta.platforms or lib.platforms.unix;
  };
}
