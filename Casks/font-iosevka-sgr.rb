cask "font-iosevka-sgr" do
  version "34.10.0"
  sha256 "7beb8bbf68ca97f0b6472b6c1fb99def4ddd23514fcde7c091f8ea03b47ca4da"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-SGr-Iosevka-#{version}.zip"
  name "Iosevka"
  desc "Slender monospaced coding font"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "SGr-Iosevka.ttc"
end
