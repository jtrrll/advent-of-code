{ lib, ... }:
{
  perSystem = {
    devenv.modules = [
      (
        { pkgs, ... }:
        {
          containers = lib.mkForce { };
          languages.nix.enable = true;
          packages = [ pkgs.aoc-cli ];
        }
      )
    ];
  };
}
