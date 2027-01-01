cask "font-maple-mono-nf-cn" do
  version "8.1"
  sha256 "433984a787ce7319954c395a14c89d1f969adfdf79e3c18be9d80a695a72e702"

  url "https://github.com/subframe7536/maple-font/releases/download/v#{version}/MapleMono-NF-CN-VF.zip"
  name "Maple Mono NF CN"
  desc "Rounded monospaced font with Nerd Fonts and CJK glyphs"
  homepage "https://font.subf.dev/"

  livecheck do
    cask "font-maple-mono"
  end

  font "MapleMono-NF-CN-Italic[wght].ttf"
  font "MapleMono-NF-CN[wght].ttf"
end
