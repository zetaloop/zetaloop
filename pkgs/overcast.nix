{
  lib,
  stdenvNoCC,
  fetchurl,
  nix,
  nix-update,
  writeShellApplication,
}:

let
  version = "0.3.0";
  sources =
    lib.mapAttrs
      (
        system: hash:
        fetchurl {
          inherit version;
          url = "https://github.com/zetaloop/overcast/releases/download/v${version}/overcast-${lib.removeSuffix "-linux" system}-unknown-linux-musl";
          inherit hash;
        }
      )
      {
        x86_64-linux = "sha256-KZ+0NBSt1Rc5gm0o1n8Gda6W07e6qzAizJqyWbVNsOc=";
        aarch64-linux = "sha256-WOd+Pdb0MQLUKOX8yyze78SGpBbR/F1dIllR0v0j9Pk=";
      };
in
stdenvNoCC.mkDerivation {
  pname = "overcast";
  inherit version;
  src = sources.${stdenvNoCC.hostPlatform.system};
  dontUnpack = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 "$src" "$out/bin/overcast"
    echo '{"name":"Nix"}' > "$out/bin/overcast.channel"
    runHook postInstall
  '';

  passthru = {
    inherit sources;
    updateScript = lib.getExe (writeShellApplication {
      name = "update-overcast";
      runtimeInputs = [
        nix
        nix-update
      ];
      text = ''
        nix-update "$UPDATE_NIX_ATTR_PATH" --flake --no-src
        version=$(nix eval --raw ".#$UPDATE_NIX_ATTR_PATH.version")
        [[ $version == "$UPDATE_NIX_OLD_VERSION" ]] && exit 0
        nix-update "$UPDATE_NIX_ATTR_PATH" --flake --no-src --version=skip ${
          lib.escapeShellArgs (
            lib.concatMap (system: [
              "--subpackage"
              "sources.${system}"
            ]) (builtins.attrNames sources)
          )
        }
      '';
    });
  };

  meta = {
    description = "Proxy orchestrator for Xray, sing-box, and Mihomo";
    homepage = "https://github.com/zetaloop/overcast";
    license = lib.licenses.mit;
    mainProgram = "overcast";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
