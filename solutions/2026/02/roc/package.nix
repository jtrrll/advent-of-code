{ lib, mkRocSolution }:
mkRocSolution {
  src = lib.fileset.toSource {
    root = ./.;
    fileset = ./main.roc;
  };
  version = "1.0.0";
}
