cask "font-lxgw-marker-gothic" do
  version "1.015"
  sha256 "ab6721590a65e593082cf8641926f93511acafd9a9f46d5859da046ce4fa32d0"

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
