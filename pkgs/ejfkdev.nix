{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  autoPatchelfHook,
  ejfkdev,
}:
let
  releases = lib.importTOML "${ejfkdev}/checksums.toml";
  package =
    pname:
    let
      program = lib.importTOML "${ejfkdev}/programs/${pname}.toml";
      release = releases.${pname};
      assets = release.targets.${stdenvNoCC.hostPlatform.config};
      install =
        bin: asset:
        let
          src = fetchurl {
            url = "https://github.com/${program.repo}/releases/download/${release.tag}/${asset.name}";
            inherit (asset) sha256;
          };
        in
        if lib.hasSuffix ".tar.gz" asset.name then
          "tar -xzf ${src} -C $out/bin ${bin}"
        else
          "install -m755 ${src} $out/bin/${bin}";
    in
    stdenvNoCC.mkDerivation {
      inherit pname;
      inherit (release) version;
      nativeBuildInputs = [ autoPatchelfHook ];
      buildInputs = [ stdenv.cc.cc.lib ];
      dontUnpack = true;
      dontStrip = true;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/bin
        ${lib.concatMapAttrsStringSep "\n" install assets}
        runHook postInstall
      '';

      meta = {
        description = program.summary;
        inherit (program) homepage;
        license = lib.meta.getLicenseFromSpdxId program.license;
        mainProgram = pname;
        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
      };
    };
in
lib.genAttrs [
  "avdroot"
  "dae"
  "ddc"
  "dj"
  "jcdc"
  "jd"
  "pycdc"
  "udf"
] package
