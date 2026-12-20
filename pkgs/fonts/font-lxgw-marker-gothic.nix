{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "1.016";
in
mkFont {
  pname = "font-lxgw-marker-gothic";
  inherit version;
  src = fetchurl {
    url = "https://github.com/lxgw/LxgwMarkerGothic/releases/download/v${version}/LxgwMarkerGothic-v${version}.zip";
    hash = "sha256-Zi/OzMGVh+ZtZZ6Gao36WWsz+yypRdx3P+JCklSyWfk=";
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
