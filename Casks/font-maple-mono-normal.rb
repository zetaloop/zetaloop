cask "font-maple-mono-normal" do
  version "8.1"
  sha256 "24a859a046d315cf35053bcd0044535675f4dd2326d3ff8e28218362c1535aa7"

  url "https://github.com/subframe7536/maple-font/releases/download/v#{version}/MapleMonoNormal-VF.zip"
  name "Maple Mono Normal"
  desc "Rounded coding font with standard letterforms and ligatures"
  homepage "https://font.subf.dev/"

  livecheck do
    cask "font-maple-mono"
  end

  font "MapleMonoNormal-Italic[wght].ttf"
  font "MapleMonoNormal[wght].ttf"
end
