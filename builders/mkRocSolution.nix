{
  fetchurl,
  lib,
  mkSolution,
  roc,
  stdenv,
  zstd,
}:
let
  fetchBundle =
    { url, hash }:
    {
      inherit url;
      path = stdenv.mkDerivation {
        name = "roc-bundle";
        src = fetchurl { inherit url hash; };
        nativeBuildInputs = [ zstd ];
        dontUnpack = true;
        dontFixup = true;
        installPhase = ''
          mkdir $out
          zstd -dc $src | tar -x -C $out
        '';
      };
    };
  basicCli = fetchBundle {
    url = "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst";
    hash = "sha256-qrtLJLrKBPhmB7ZEvp9OyP83PeExua6pCeLsci6Qg1Y=";
  };
  http = fetchBundle {
    url = "https://github.com/roc-lang/http/releases/download/1.0.0/6ZUwqYhCS8PU9Mo6MF7oV82ET2o7KYb57CLKDq4cq4sS.tar.zst";
    hash = "sha256-6e+qlQ5y9vds326vAEJFcvppsEumEnMjV6wEU2ePArQ=";
  };
  replaceDependencyFlags =
    lib.concatMapStringsSep " " (bundle: "--replace-dep ${bundle.url} ${bundle.path}/main.roc")
      [
        basicCli
        http
      ];
in
{
  src,
  ...
}@args:
mkSolution (
  removeAttrs args [ "src" ]
  // {
    program = stdenv.mkDerivation {
      pname = "roc-solution";
      inherit (args) version;
      inherit src;
      nativeBuildInputs = [ roc ];
      preBuild = ''
        export HOME=$TMPDIR
      '';
      buildPhase = ''
        runHook preBuild
        roc build main.roc --output=solution ${replaceDependencyFlags}
        runHook postBuild
      '';
      doCheck = true;
      checkPhase = ''
        runHook preCheck
        roc test main.roc ${replaceDependencyFlags}
        runHook postCheck
      '';
      installPhase = ''
        install -D solution $out/bin/solution
      '';
      meta = {
        mainProgram = "solution";
        platforms = roc.meta.platforms;
      };
    };
  }
)
