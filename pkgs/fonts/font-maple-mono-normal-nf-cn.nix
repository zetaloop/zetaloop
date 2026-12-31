{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.0";
in
mkFont {
  pname = "font-maple-mono-normal-nf-cn";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMonoNormal-NF-CN-VF.zip";
    hash = "sha256-rSMqmeLQjStmB95OAeRr4RzrHb/hnsq8n0UMFy3/lC4=";
  };

  meta = {
    description = "Rounded coding font with standard letterforms, Nerd Fonts, and CJK";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
