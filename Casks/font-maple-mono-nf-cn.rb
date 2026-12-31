cask "font-maple-mono-nf-cn" do
  version "8.0"
  sha256 "b11c78324a16478c7080473f1968f7c6a104e4b8a50aee764e41ec3679b682bc"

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
