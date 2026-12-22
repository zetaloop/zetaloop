{
  lib,
  stdenvNoCC,
  fetchurl,
  nix,
  nix-update,
  writeShellApplication,
}:

let
  version = "0.3.2";
  sources =
    lib.mapAttrs
      (
        system: hash:
        fetchurl {
          inherit version;
          url = "https://github.com/zetaloop/Overcast/releases/download/v${version}/overcast-${lib.removeSuffix "-linux" system}-unknown-linux-musl";
          inherit hash;
        }
      )
      {
        x86_64-linux = "sha256-2LZMI3TqvNEh5w0nP+pwsIKIU9glwsjgKPs8l1PgJhg=";
        aarch64-linux = "sha256-xeOoEy2tOQ98KUOMOl+mgmcROgCIRgr9H295xdx1Clc=";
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
    homepage = "https://github.com/zetaloop/Overcast";
    license = lib.licenses.mit;
    mainProgram = "overcast";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
