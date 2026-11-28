{ appimageTools, fetchurl }:

let
  version = "0.2.23";
  src = fetchurl {
    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-x86_64.AppImage";
    hash = "sha256-M1yaJCzImye6jHbpqM7rvHpPqISpn4cBJl5leaFnBAk=";
  };
in
appimageTools.wrapType2 {
  pname = "strata";
  inherit version src;
  extraPkgs = pkgs: [ pkgs.libgpg-error ];
}