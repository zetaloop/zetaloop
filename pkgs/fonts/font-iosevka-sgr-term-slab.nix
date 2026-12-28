{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "34.10.0";
in
mkFont {
  pname = "font-iosevka-sgr-term-slab";
  inherit version;
  src = fetchurl {
    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/SuperTTC-SGr-IosevkaTermSlab-${version}.zip";
    hash = "sha256-qlTxx8bV/3cFZc/y7K9QkdOu3pPbtIfCtVG+xSS7TBI=";
  };

  meta = {
    description = "Terminal-spacing slab-serif variant of Iosevka";
    homepage = "https://typeof.net/Iosevka/";
    license = lib.licenses.ofl;
  };
}
