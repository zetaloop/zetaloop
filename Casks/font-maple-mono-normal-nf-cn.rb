cask "font-maple-mono-normal-nf-cn" do
  version "8.0"
  sha256 "ad232a99e2d08d2b6607de4e01e46be11ceb1dbfe19ecabc9f450c172dff942e"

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
