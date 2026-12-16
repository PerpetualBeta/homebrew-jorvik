cask "citadel" do
  version "1.1.3"
  sha256 "f8b4719dffae8ead12f339e23f7db43fb400211d8f99b9eb3a98d912e749c82d"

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
