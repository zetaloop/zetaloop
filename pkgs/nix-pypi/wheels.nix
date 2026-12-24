lib: self: python:
let
  lock = builtins.fromJSON (builtins.readFile (self + "/flake.lock"));
  nodes = builtins.mapAttrs (_: id: lock.nodes.${id}) (
    lib.filterAttrs (_: builtins.isString) lock.nodes.${lock.root}.inputs
  );
  wheel = python.pkgs.callPackage (
    {
      buildPythonPackage,
      autoPatchelfHook,
      packaging,
      stdenv,
      zlib,
    }:
    name: node:
    let
      filename = builtins.baseNameOf node.locked.url;
      parts = lib.splitString "-" filename;
      pname = lib.replaceStrings [ "_" ] [ "-" ] (builtins.head parts);
    in
    buildPythonPackage {
      inherit pname;
      version = builtins.elemAt parts 1;
      format = "wheel";
      src = self.inputs.${name};
      dependencies = python.pkgs.${pname}.dependencies or [ ];
      unpackPhase = ''
        ${python.interpreter} - ${lib.escapeShellArg filename} <<'PY'
        import sys
        from packaging.tags import sys_tags
        from packaging.utils import parse_wheel_filename

        filename = sys.argv[1]
        if parse_wheel_filename(filename)[3].isdisjoint(sys_tags()):
            sys.exit(f"{filename} is incompatible with {sys.executable}")
        PY
        mkdir dist
        cp "$src" dist/${lib.escapeShellArg filename}
      '';
      nativeBuildInputs = [
        autoPatchelfHook
        packaging
      ];
      buildInputs = [
        stdenv.cc.cc.lib
        zlib
      ];
    }
  ) { };
in
builtins.mapAttrs wheel (lib.filterAttrs (_: node: node.original.type == "pypi") nodes)
