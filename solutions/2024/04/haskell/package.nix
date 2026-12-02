{ lib, mkHaskellSolution }:
mkHaskellSolution {
  src = lib.fileset.toSource {
    root = ./.;
    fileset = ./Main.hs;
  };
  version = "1.0.0";
  packages = p: [ p.universe-base ];
}
