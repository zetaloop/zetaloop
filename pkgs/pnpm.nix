{
  lib,
  stdenvNoCC,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  installShellFiles,
  makeWrapper,
  nix-update-script,
}:

let
  version = "12.31.0";
  sources =
    lib.mapAttrs
      (
        _: source:
        fetchurl {
          inherit version;
          url = "https://github.com/pnpm/pnpm/releases/download/v${version}/pnpm-linux-${source.arch}.tar.gz";
          inherit (source) hash;
        }
      )
      {
        x86_64-linux = {
          arch = "x64";
          hash = "sha256-2USwHl/XYv7zK3Do/8+/Uv9Z08TWjzwLASKk0kygfGo=";
        };
        aarch64-linux = {
          arch = "arm64";
          hash = "sha256-W8K1S0hAUnqUkERZU8c8FWEwQvkKF6BGqoDQHqdncyc=";
        };
      };
in
stdenvNoCC.mkDerivation {
  pname = "pnpm";
  inherit version;
  src = sources.${stdenvNoCC.hostPlatform.system};

  sourceRoot = ".";
  nativeBuildInputs = [
    autoPatchelfHook
    installShellFiles
    makeWrapper
  ];
  buildInputs = [ stdenv.cc.cc.lib ];
  dontStrip = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin" "$out/lib/pnpm"
    mv pnpm dist "$out/lib/pnpm/"
    ln -s ../lib/pnpm/pnpm "$out/bin/pnpm"
    ln -s pnpm "$out/bin/pn"
    makeWrapper "$out/bin/pnpm" "$out/bin/pnpx" --add-flag dlx
    ln -s pnpx "$out/bin/pnx"
    runHook postInstall
  '';

  postPhases = lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "installCompletions";
  installCompletions = ''
    for shell in bash fish zsh; do
      "$out/bin/pnpm" completion "$shell" > "pnpm.$shell"
    done
    installShellCompletion pnpm.{bash,fish,zsh}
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
    description = "Fast, disk space efficient package manager for JavaScript";
    homepage = "https://pnpm.io/";
    license = lib.licenses.mit;
    mainProgram = "pnpm";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
