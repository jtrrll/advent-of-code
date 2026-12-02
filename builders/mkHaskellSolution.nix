{
  haskellPackages,
  lib,
  mkSolution,
  stdenv,
}:
{
  src,
  packages ? _: [ ],
  ...
}@args:
mkSolution (
  removeAttrs args [
    "src"
    "packages"
  ]
  // {
    program = stdenv.mkDerivation {
      pname = "haskell-solution";
      inherit (args) version;
      inherit src;
      nativeBuildInputs = [
        (haskellPackages.ghcWithPackages (
          p:
          [
            p.hspec
            p.QuickCheck
          ]
          ++ packages p
        ))
      ];
      buildPhase = ''
        ghc -O2 -o solution Main.hs
      '';
      doCheck = true;
      checkPhase = ''
        ./solution test
      '';
      installPhase = ''
        install -D solution $out/bin/solution
      '';
      meta = {
        mainProgram = "solution";
        platforms = lib.platforms.unix;
      };
    };
  }
)
