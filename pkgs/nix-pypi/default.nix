{
  lib,
  stdenv,
  nix,
  pkg-config,
  pkgs,
  uv,
}:
let
  inherit (import ../../overlays/latest.nix null pkgs) python3_latest;
in
stdenv.mkDerivation {
  pname = "nix-pypi";
  version = nix.version;
  src = ./.;

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ nix.libs.nix-fetchers ];

  buildPhase = ''
    substituteInPlace resolve.py --replace-fail '@uv@' '${lib.getExe uv}'
    $CXX -shared -fPIC plugin.cc -o nix-pypi.so \
      -DPYTHON='"${python3_latest.interpreter}"' -DRESOLVER="\"$out/lib/resolve.py\"" \
      $(pkg-config --cflags --libs nix-fetchers)
  '';

  installPhase = ''
    install -Dt "$out/lib" nix-pypi.so resolve.py
  '';

  meta.platforms = lib.platforms.linux;
}
