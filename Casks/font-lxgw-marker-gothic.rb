cask "font-lxgw-marker-gothic" do
  version "1.016"
  sha256 "662fceccc19587e66d659e866a8dfa596b33fb2ca945dc773fe2429254b259f9"

  url "https://github.com/lxgw/LxgwMarkerGothic/releases/download/v#{version}/LxgwMarkerGothic-v#{version}.zip"
  name "LXGW Marker Gothic"
  desc "Geometric sans-serif font for Traditional Chinese and Latin"
  homepage "https://github.com/lxgw/LxgwMarkerGothic"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "LxgwMarkerGothic-v#{version}/fonts/ttf/LXGWMarkerGothic-Regular.ttf"
end
