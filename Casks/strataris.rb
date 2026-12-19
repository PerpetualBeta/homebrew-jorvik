cask "strataris" do
  version "1.0.3"
  sha256 "44dd42b5fdacfb9d142b3eb5b6db7c4be553552d94df8df42dda720620e4c680"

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
