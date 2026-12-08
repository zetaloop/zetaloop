cask "scimxx" do
  version "0.1.1"
  sha256 "260a7f5653cd74b9e52f646d84a8503ed9cb1a869650aea47e92c415d7f21859"

  url "https://github.com/zetaloop/SCIMxx/releases/download/v#{version}/scimxx-v#{version}-macos-arm64e.tar.gz"
  name "SCIMxx"
  desc "Chinese input method enhancements"
  homepage "https://github.com/zetaloop/SCIMxx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  binary "scimxx"

  caveats <<~EOS
    Run `scimxx install` after installing or upgrading SCIMxx.
    Run `scimxx uninstall` before uninstalling SCIMxx.
  EOS
end
