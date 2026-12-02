{ lib, ... }:
{
  perSystem = {
    devenv.modules = [
      {
        containers = lib.mkForce { };
        languages.nix.enable = true;
      }
    ];
  };
}
