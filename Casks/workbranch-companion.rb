cask "workbranch-companion" do
  version "2.45.0"
  sha256 "6f7c4aea4d707d6e556616c9fbcfbbf0c5bfb6d7a9e5c24c5ae68d45285f8b82"

  url "https://github.com/tkhwang/workbranch/releases/download/workbranch-companion-v#{version}/WorkbranchCompanion-#{version}.zip"
  name "Workbranch Companion"
  desc "Menu bar companion for the workbranch CLI"
  homepage "https://github.com/tkhwang/workbranch"

  depends_on macos: :ventura

  app "WorkbranchCompanion.app"

  uninstall quit: "dev.tkhwang.workbranch.companion"
end
