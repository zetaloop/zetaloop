{
  lib,
  stdenvNoCC,
  fetchurl,
  installShellFiles,
  bubblewrap,
  writeShellApplication,
  curl,
  jq,
  nix-update,
}:

let
  version = "0.179.0";
  sources =
    lib.mapAttrs
      (
        system: hash:
        fetchurl {
          inherit version;
          url = "https://github.com/openai/codex/releases/download/rust-v${version}/codex-package-${lib.removeSuffix "-linux" system}-unknown-linux-musl.tar.gz";
          inherit hash;
        }
      )
      {
        x86_64-linux = "sha256-QVvdEVKZm21Uw2mG+48Lb88O1t/R/eq28xNyc88es88=";
        aarch64-linux = "sha256-LgMSSnO9BeMy/KHYK+zNzcBYkOw2KfupGapARL7H0Xk=";
      };
in
stdenvNoCC.mkDerivation {
  pname = "codex";
  inherit version;
  src = sources.${stdenvNoCC.hostPlatform.system};
  nativeBuildInputs = [ installShellFiles ];
  propagatedUserEnvPkgs = [ bubblewrap ];
  dontUnpack = true;
  dontPatchELF = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/libexec/codex"
    tar -xzf "$src" -C "$out/libexec/codex"
    ln -s libexec/codex/bin "$out/bin"
    runHook postInstall
  '';

  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
    for shell in bash fish zsh; do
      "$out/bin/codex" completion "$shell" > "codex.$shell"
    done
    installShellCompletion codex.{bash,fish,zsh}
  '';

  passthru = {
    inherit sources;
    updateScript = lib.getExe (writeShellApplication {
      name = "update-codex";
      runtimeInputs = [
        curl
        jq
        nix-update
      ];
      text = ''
        headers=()
        if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
          headers+=(--header "Authorization: Bearer $GITHUB_TOKEN")
        fi
        version=$(curl --fail --silent --show-error "''${headers[@]}" https://api.github.com/repos/openai/codex/releases/latest |
          jq -er '.tag_name | select(startswith("rust-v")) | ltrimstr("rust-v")')
        [[ $version == "$UPDATE_NIX_OLD_VERSION" ]] && exit 0
        nix-update "$UPDATE_NIX_ATTR_PATH" --flake --version="$version" --no-src ${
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
    description = "OpenAI coding agent for the terminal";
    homepage = "https://github.com/openai/codex";
    license = lib.licenses.asl20;
    mainProgram = "codex";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
