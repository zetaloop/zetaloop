cask "font-lxgw-marker-gothic" do
  version "1.013"
  sha256 "331b98db22a174d06e9a7d554744322ec1879ef3dc1dba37242b3ad74c7d1d0f"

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
