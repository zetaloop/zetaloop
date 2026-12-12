cask "ilspy" do
  version "11.3.0.10298"
  sha256 "b5357e3f15f818f47547a15377a6f91912905abb86a9fddf5ca9a1e4fb17e2aa"

  url "https://github.com/icsharpcode/ILSpy/releases/download/v#{version.major_minor}/ILSpy_macos-arm64_#{version}.zip"
  name "ILSpy"
  desc ".NET assembly browser and decompiler"
  homepage "https://github.com/icsharpcode/ILSpy"

  livecheck do
    url "https://api.github.com/repos/icsharpcode/ILSpy/releases/latest"
    regex(/ILSpy_macos-arm64_(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "ILSpy.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ILSpy.app"]
  end
end
