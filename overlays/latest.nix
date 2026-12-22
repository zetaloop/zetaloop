_: prev:
let
  inherit (prev) lib;
  names = builtins.attrNames prev;

  # Removed releases may still have aliases that throw when evaluated.
  stable =
    name:
    let
      version = builtins.tryEval (toString prev.${name}.version);
    in
    version.success && builtins.match "[0-9]+([.][0-9]+)*([+][0-9]+)?" version.value != null;

  latest =
    pattern:
    let
      matches = builtins.filter (name: builtins.match pattern name != null) names;
      newest = lib.reverseList (lib.naturalSort matches);
    in
    prev.${lib.findFirst stable (throw "No stable package matching ${pattern}") newest};
in
{
  python3_latest = latest "python3[0-9]+";
  jdk_latest = latest "jdk[0-9]+";
  ruby_latest = latest "ruby_[0-9]+_[0-9]+";
  dotnet-sdk_latest = latest "dotnet-sdk_[0-9]+";
}
