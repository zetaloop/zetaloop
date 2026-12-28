cask "font-iosevka-sgr-term" do
  version "34.10.0"
  sha256 "b82198e49ad65ba2cef089e46c1543f3a59c78093fd64a7d04bd486e88a00a5c"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-SGr-IosevkaTerm-#{version}.zip"
  name "Iosevka Term"
  desc "Terminal-spacing monospaced variant of Iosevka"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "SGr-IosevkaTerm.ttc"
end
