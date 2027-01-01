cask "font-maple-mono" do
  version "8.1"
  sha256 "e9c35334e5e68894d26331794df29c8e80cd57b939e47b7a6507916094eb3624"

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
