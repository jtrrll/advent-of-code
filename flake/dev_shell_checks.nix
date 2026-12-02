{ lib, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks = lib.mapAttrs' (
        name: shell: lib.nameValuePair "devShells:${name}/build" shell
      ) config.devShells;
    };
}
