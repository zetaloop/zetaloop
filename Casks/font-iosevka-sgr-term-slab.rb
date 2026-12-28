cask "font-iosevka-sgr-term-slab" do
  version "34.10.0"
  sha256 "aa54f1c7c6d5ff770565cff2ecaf5091d3aede93dbb487c2b551bec524bb4c12"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-SGr-IosevkaTermSlab-#{version}.zip"
  name "Iosevka Term Slab"
  desc "Terminal-spacing slab-serif variant of Iosevka"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "SGr-IosevkaTermSlab.ttc"
end
