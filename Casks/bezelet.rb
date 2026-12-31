cask "bezelet" do
  version "0.1.0"
  sha256 "136be30860e8029bad62eb31e0fcae4f11ee292f2796d20b7466e8e766471f4d"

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
