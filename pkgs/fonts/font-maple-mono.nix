{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.0";
in
mkFont {
  pname = "font-maple-mono";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMono-VF.zip";
    hash = "sha256-QWCGwofPQwYN38S6WaSB6ZGm+xAJ48K6rIyE28VD55c=";
  };

  meta = {
    description = "Rounded monospaced coding font with ligatures";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
