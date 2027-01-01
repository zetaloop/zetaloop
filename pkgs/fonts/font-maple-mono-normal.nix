{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.1";
in
mkFont {
  pname = "font-maple-mono-normal";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMonoNormal-VF.zip";
    hash = "sha256-JKhZoEbTFc81BTvNAERTVnX03SMm0/+OKCGDYsFTWqc=";
  };

  meta = {
    description = "Rounded coding font with standard letterforms and ligatures";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
