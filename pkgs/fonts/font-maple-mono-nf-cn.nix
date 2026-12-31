{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.0";
in
mkFont {
  pname = "font-maple-mono-nf-cn";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMono-NF-CN-VF.zip";
    hash = "sha256-sRx4MkoWR4xwgEc/GWj3xqEE5LilCu52TkHsNnm2grw=";
  };

  meta = {
    description = "Rounded monospaced font with Nerd Fonts and CJK glyphs";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
