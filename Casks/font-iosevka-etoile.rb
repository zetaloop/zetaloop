cask "font-iosevka-etoile" do
  version "34.10.0"
  sha256 "e38d5021e3005e31efccb6e3b4f1e5f5ba28b27ecee684da1e5cd16b7dc8953b"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaEtoile-#{version}.zip"
  name "Iosevka Etoile"
  desc "Slab-serif quasi-proportional companion to Iosevka"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaEtoile.ttc"
end
