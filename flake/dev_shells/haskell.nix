_: {
  perSystem =
    { pkgs, ... }:
    {
      devenv.shells.haskell = {
        languages.haskell = {
          enable = true;
          lsp.package = pkgs.haskell-language-server;
        };
      };
    };
}
