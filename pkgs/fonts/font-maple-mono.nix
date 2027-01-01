{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.1";
in
mkFont {
  pname = "font-maple-mono";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMono-VF.zip";
    hash = "sha256-6cNTNOXmiJTSYzF5TfKcjoDNV7k55Ht6ZQeRYJTrNiQ=";
  };

  meta = {
    description = "Rounded monospaced coding font with ligatures";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
