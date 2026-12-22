{
  lib,
  stdenvNoCC,
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  libsForQt5,
  nix-update-script,
}:

let
  version = "4.0.0";
  sources =
    lib.mapAttrs
      (
        _: source:
        fetchurl {
          inherit version;
          url = "https://github.com/horsicq/DIE-engine/releases/download/${version}/die_${version}_noble_${source.arch}.deb";
          inherit (source) hash;
        }
      )
      {
        x86_64-linux = {
          arch = "amd64";
          hash = "sha256-TNEH8iacXdzTMnJyonnFydfnJv8ZSi1MX+Rvn5BCdIA=";
        };
        aarch64-linux = {
          arch = "arm64";
          hash = "sha256-igSNSoYFzu63ul/DRkZDsDn6q1PGZya2yc5Lt4shqLI=";
        };
      };
in
stdenvNoCC.mkDerivation {
  pname = "detect-it-easy";
  inherit version;
  src = sources.${stdenvNoCC.hostPlatform.system};

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    libsForQt5.wrapQtAppsHook
  ];
  buildInputs = [
    stdenv.cc.cc.lib
    libsForQt5.qtbase
    libsForQt5.qtscript
    libsForQt5.qtsvg
    libsForQt5.qtwayland
  ];
  dontStrip = true;

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x "$src" .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mv usr "$out"
    # DIE looks for its signatures next to the executable.
    for prog in die diec diel; do
      mv "$out/bin/$prog" "$out/lib/die/"
      ln -s "../lib/die/$prog" "$out/bin/$prog"
    done
    runHook postInstall
  '';

  passthru = {
    inherit sources;
    updateScript = nix-update-script {
      extraArgs = [
        "--flake"
      ]
      ++ lib.concatMap (system: [
        "--subpackage"
        "sources.${system}"
      ]) (builtins.attrNames sources);
    };
  };

  meta = {
    description = "File identification and static inspection tool";
    homepage = "https://github.com/horsicq/Detect-It-Easy";
    license = lib.licenses.mit;
    mainProgram = "die";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
