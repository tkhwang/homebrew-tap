cask "tasteful-intent" do
  arch arm: "aarch64", intel: "x64"

  version "1.18.0"
  sha256 arm:   "228c49508120acf4adff0cee2eb940305cd2efc13564efc08dac61c9ba77d496",
         intel: "ec5763d65b9f050624963e9f7b8c4ad909926f0b06d9655a08dc33d8f9597925"

  url "https://github.com/tkhwang/tasteful-intent/releases/download/v#{version}/TastefulIntent_#{version}_#{arch}.dmg"
  name "Tasteful Intent"
  desc "Markdown memo editor for intent and taste"
  homepage "https://github.com/tkhwang/tasteful-intent"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "TastefulIntent.app"

  uninstall quit: "app.tkbetter.intentmemo"

end
