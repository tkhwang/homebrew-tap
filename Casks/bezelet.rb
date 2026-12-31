cask "bezelet" do
  version "0.3.0"
  sha256 "4f3b2491e9179fe81742a2f5a5b5eae3f172d8cd7499164240a5fc50d5bfbf5f"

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
