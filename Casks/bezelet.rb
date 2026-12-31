cask "bezelet" do
  version "0.2.0"
  sha256 "384fbf4eda20632fc9c5751ea1c6cd94e209fa44fbc3e9980e908634ffffb26e"

  url "https://github.com/tkhwang/bezelet/releases/download/v#{version}/Bezelet-#{version}.zip"
  name "Bezelet"
  desc "Folders one hover away at the edge of the screen"
  homepage "https://github.com/tkhwang/bezelet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bezelet.app"

  uninstall quit: "dev.tkhwang.bezelet"

  zap trash: "~/Library/Preferences/dev.tkhwang.bezelet.plist"
end
