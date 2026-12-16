cask "tasteful-intent" do
  arch arm: "aarch64", intel: "x64"

  version "1.18.1"
  sha256 arm:   "dda0b129cd16cdb04e8e6ca6f6859b06392b4d5222e2f2b37c1e2f363b107677",
         intel: "fbf87301087b568bccae3406c6674f035047722879964fb21e616c138b9a44d0"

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
