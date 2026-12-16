cask "strataris" do
  version "1.0.2"
  sha256 "f02930511eff6a465f0950214a63ab990093a15979fd88c3748b629b4a0cddd6"

  url "https://github.com/PerpetualBeta/Strataris/releases/download/v#{version}/Strataris.zip"
  name "Strataris"
  desc "Colony-defence shoot-'em-up with procedurally generated worlds"
  homepage "https://jorviksoftware.cc/games/strataris"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Strataris.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Strataris",
    "~/Library/HTTPStorages/cc.jorviksoftware.Strataris",
    "~/Library/Preferences/cc.jorviksoftware.Strataris.plist",
  ]
end
