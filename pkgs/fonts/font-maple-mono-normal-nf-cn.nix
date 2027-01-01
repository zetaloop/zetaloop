{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.1";
in
mkFont {
  pname = "font-maple-mono-normal-nf-cn";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMonoNormal-NF-CN-VF.zip";
    hash = "sha256-uAwFru679pRLujKabhwNsax/aQQAAl9OHT+167n1s2o=";
  };

  meta = {
    description = "Rounded coding font with standard letterforms, Nerd Fonts, and CJK";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
