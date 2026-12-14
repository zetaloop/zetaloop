{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "1.015";
in
mkFont {
  pname = "font-lxgw-marker-gothic";
  inherit version;
  src = fetchurl {
    url = "https://github.com/lxgw/LxgwMarkerGothic/releases/download/v${version}/LxgwMarkerGothic-v${version}.zip";
    hash = "sha256-q2chWQpl5ZMILPhkGSb5NRGsr9mp9G1YWdoEbOT6MtA=";
  };

  fontDirectories = [
    "LxgwMarkerGothic-v${version}/fonts/ttf"
  ];

  meta = {
    description = "Geometric sans-serif font for Traditional Chinese and Latin";
    homepage = "https://github.com/lxgw/LxgwMarkerGothic";
    license = lib.licenses.ofl;
  };
}
