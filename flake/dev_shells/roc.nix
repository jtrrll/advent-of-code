_: {
  perSystem =
    { pkgs, ... }:
    {
      devenv.shells.roc.packages = [ pkgs.roc ];
    };
}
