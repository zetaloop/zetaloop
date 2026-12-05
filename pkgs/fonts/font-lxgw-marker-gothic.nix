{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "1.013";
in
mkFont {
  pname = "font-lxgw-marker-gothic";
  inherit version;
  src = fetchurl {
    url = "https://github.com/lxgw/LxgwMarkerGothic/releases/download/v${version}/LxgwMarkerGothic-v${version}.zip";
    hash = "sha256-MxuY2yKhdNBumn1VR0QyLsGHnvPcHbo3JCs610x9HQ8=";
  };

  fontDirectories = [
    "LxgwMarkerGothic-v${version}/fonts/ttf"
  ];

  meta = {
    description = "LXGW Marker Gothic Chinese display font";
    homepage = "https://github.com/lxgw/LxgwMarkerGothic";
    license = lib.licenses.ofl;
  };
}
