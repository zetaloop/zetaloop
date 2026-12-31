cask "font-maple-mono" do
  version "8.0"
  sha256 "416086c287cf43060ddfc4ba59a481e991a6fb1009e3c2baac8c84dbc543e797"

  url "https://github.com/subframe7536/maple-font/releases/download/v#{version}/MapleMono-VF.zip"
  name "Maple Mono"
  desc "Rounded monospaced coding font with ligatures"
  homepage "https://font.subf.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "MapleMono-Italic[wght].ttf"
  font "MapleMono[wght].ttf"
end
