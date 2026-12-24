import re
import subprocess
import sys
import tomllib

name, python, platform = sys.argv[1:]
if not re.fullmatch(r"[a-zA-Z0-9]+(?:[-_.]+[a-zA-Z0-9]+)*", name):
    sys.exit(f"Invalid PyPI package name: {name}")

args = [
    "@uv@",
    "pip",
    "compile",
    "--no-config",
    "--no-python-downloads",
    "--python",
    sys.executable,
    "--only-binary",
    ":all:",
    "--no-deps",
    "--refresh",
    "--format",
    "pylock.toml",
]
if python:
    args.extend(["--python-version", python])
if platform:
    args.extend(["--python-platform", platform])

lock = subprocess.check_output([*args, "-"], input=name, text=True)
(package,) = tomllib.loads(lock)["packages"]
(wheel,) = package["wheels"]
url = wheel["url"]
if not url.startswith("https://files.pythonhosted.org/packages/"):
    sys.exit(f"Expected a PyPI wheel for {name}")
print(wheel["hashes"]["sha256"], url, sep="\n", end="")
