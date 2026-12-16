cask "quiescence" do
  version "1.0.1"
  sha256 "4ec8df0a45834fd29e8fe6e56455cf6cd960b7cb7468204efeb3ebf2d4d67439"

  url "https://github.com/PerpetualBeta/Quiescence/releases/download/v#{version}/Quiescence.zip"
  name "Quiescence"
  desc "Menu bar app that hides or quits apps after you stop using them"
  homepage "https://jorviksoftware.cc/utilities/quiescence"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Quiescence.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Quiescence",
    "~/Library/HTTPStorages/cc.jorviksoftware.Quiescence",
    "~/Library/Preferences/cc.jorviksoftware.Quiescence.plist",
  ]
end
