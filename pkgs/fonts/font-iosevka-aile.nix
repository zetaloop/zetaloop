{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "34.10.0";
in
mkFont {
  pname = "font-iosevka-aile";
  inherit version;
  src = fetchurl {
    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/SuperTTC-IosevkaAile-${version}.zip";
    hash = "sha256-Bk5oV1Vv+DhDt0a41GwCASCi9wdKg4qUP3qWAEb4G+M=";
  };

  meta = {
    description = "Sans-serif quasi-proportional companion to Iosevka";
    homepage = "https://typeof.net/Iosevka/";
    license = lib.licenses.ofl;
  };
}
