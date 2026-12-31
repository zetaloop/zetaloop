cask "font-maple-mono-normal" do
  version "8.0"
  sha256 "512d33135508166b58148c6b989aedaf8f29452b98aca170ce32af6fb243630f"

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
