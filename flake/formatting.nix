_: {
  perSystem =
    { lib, pkgs, ... }:
    {
      treefmt = {
        programs.nixfmt.enable = true;
        settings.formatter.roc = {
          command = lib.getExe pkgs.roc;
          includes = [ "*.roc" ];
          options = [ "fmt" ];
        };
      };
    };
}
