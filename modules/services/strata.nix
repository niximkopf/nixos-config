{ appimageTools, fetchurl }:

let
  version = "0.2.23";
  src = fetchurl {
    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-amd-rx9070.AppImage";
    hash = "";
  };
in
appimageTools.wrapType2 {
  pname = "strata";
  inherit version src;
}