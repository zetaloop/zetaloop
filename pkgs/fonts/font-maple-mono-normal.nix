{
  lib,
  fetchurl,
  mkFont,
}:

let
  version = "8.0";
in
mkFont {
  pname = "font-maple-mono-normal";
  inherit version;
  src = fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v${version}/MapleMonoNormal-VF.zip";
    hash = "sha256-US0zE1UIFmtYFIxrmJrtr48pRSuYrKFwzjKvb7JDYw8=";
  };

  meta = {
    description = "Rounded coding font with standard letterforms and ligatures";
    homepage = "https://font.subf.dev/";
    license = lib.licenses.ofl;
  };
}
