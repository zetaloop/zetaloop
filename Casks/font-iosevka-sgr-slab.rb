cask "font-iosevka-sgr-slab" do
  version "34.10.0"
  sha256 "27ec3a1830be81d6d77c9bab6400b408b12a38bb4fd80e5e08ed190c4cbb1648"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-SGr-IosevkaSlab-#{version}.zip"
  name "Iosevka Slab"
  desc "Slab-serif monospaced variant of Iosevka"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "SGr-IosevkaSlab.ttc"
end
