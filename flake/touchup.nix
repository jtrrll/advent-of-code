{ lib, ... }:
{
  touchup = {
    any.enable = lib.mkDefault false;
    attr = {
      checks.enable = true;
      devShells.enable = true;
      formatter.enable = true;
    };
  };
}
