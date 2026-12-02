{
  config,
  inputs,
  lib,
  ...
}:
let
  recurseIntoAttrsets = lib.mapAttrs (
    _: value:
    if lib.isAttrs value && !lib.isDerivation value then
      lib.recurseIntoAttrs (recurseIntoAttrsets value)
    else
      value
  );
  solutionsDirectory = ../solutions;

  callSolution =
    final: path: args:
    let
      components = lib.path.subpath.components (lib.path.removePrefix solutionsDirectory path);
      scope = lib.makeScope final.newScope (
        self:
        {
          year = lib.toIntBase10 (lib.elemAt components 0);
          day = lib.toIntBase10 (lib.elemAt components 1);
          language = lib.elemAt components 2;
          aoc-harness = final.callPackage ../pkgs/aoc-harness/package.nix { };
        }
        // lib.packagesFromDirectoryRecursive {
          inherit (self) callPackage;
          directory = ../builders;
        }
      );
    in
    assert lib.assertMsg (
      lib.length components == 4
    ) "${toString path} must be laid out as solutions/<year>/<day>/<language>/package.nix";
    assert lib.assertMsg (
      lib.match "[0-9]{2}" (lib.elemAt components 1) != null
    ) "${toString path} must use a zero-padded two-digit day";
    scope.callPackage path args;
in
{
  flake.overlays.default =
    final: _prev:
    recurseIntoAttrsets {
      solutions = lib.packagesFromDirectoryRecursive {
        callPackage = callSolution final;
        directory = solutionsDirectory;
      };
    };

  perSystem =
    { pkgs, system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        overlays = [ config.flake.overlays.default ];
      };
      legacyPackages = { inherit (pkgs) solutions; };
      checks = lib.pipe pkgs.solutions [
        (lib.collect lib.isDerivation)
        (map (solution: lib.nameValuePair "solutions:${solution.pname}/build" solution))
        lib.listToAttrs
      ];
    };
}
