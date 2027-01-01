cask "font-maple-mono-normal-nf-cn" do
  version "8.1"
  sha256 "b80c05aeeebbf6944bba329a6e1c0db1ac7f690400025f4e1d3fb5ebb9f5b36a"

  url "https://github.com/subframe7536/maple-font/releases/download/v#{version}/MapleMonoNormal-NF-CN-VF.zip"
  name "Maple Mono Normal NF CN"
  desc "Rounded coding font with standard letterforms, Nerd Fonts, and CJK"
  homepage "https://font.subf.dev/"

  livecheck do
    cask "font-maple-mono"
  end

  font "MapleMonoNormal-NF-CN-Italic[wght].ttf"
  font "MapleMonoNormal-NF-CN[wght].ttf"
end
