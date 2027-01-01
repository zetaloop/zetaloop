{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.1";
in
mkFont {
  pname = "font-maple-mono-nf-cn";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMono-NF-CN-VF.zip";
    hash = "sha256-QzmEp4fOcxmVTDlaFMidH5aa399548GL6dgKaVpy5wI=";
  };

  meta = {
    description = "Rounded monospaced font with Nerd Fonts and CJK glyphs";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
