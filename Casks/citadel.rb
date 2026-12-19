cask "citadel" do
  version "1.1.4"
  sha256 "235cd256d43314804d7da660fc39d57011fe66c84d5655bbdb8f2f84c0ce7f79"

  url "https://github.com/PerpetualBeta/Citadel/releases/download/v#{version}/Citadel.zip"
  name "Citadel"
  desc "Doom-like first-person shooter set in the Strataris universe"
  homepage "https://jorviksoftware.cc/games/citadel"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Citadel.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Citadel",
    "~/Library/HTTPStorages/cc.jorviksoftware.Citadel",
    "~/Library/Preferences/cc.jorviksoftware.Citadel.plist",
  ]
end
