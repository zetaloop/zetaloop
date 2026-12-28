{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "34.10.0";
in
mkFont {
  pname = "font-iosevka-sgr-slab";
  inherit version;
  src = fetchurl {
    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/SuperTTC-SGr-IosevkaSlab-${version}.zip";
    hash = "sha256-J+w6GDC+gdbXfJurZAC0CLEqOLtP2A5eCO0ZDEy7Fkg=";
  };

  meta = {
    description = "Slab-serif monospaced variant of Iosevka";
    homepage = "https://typeof.net/Iosevka/";
    license = lib.licenses.ofl;
  };
}
