{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "34.10.0";
in
mkFont {
  pname = "font-iosevka-sgr";
  inherit version;
  src = fetchurl {
    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/SuperTTC-SGr-Iosevka-${version}.zip";
    hash = "sha256-e+uLv2jKl/C2RytsH7md703dI1FPzefAkfjqA7R8pNo=";
  };

  meta = {
    description = "Slender monospaced coding font";
    homepage = "https://typeof.net/Iosevka/";
    license = lib.licenses.ofl;
  };
}
