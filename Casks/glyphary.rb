cask "glyphary" do
  version "1.0.2"
  sha256 "ce68f069379c56ff0e8ab4560d39dc3f9b298d88026d5beeee51882659200899"

  url "https://github.com/PerpetualBeta/Glyphary/releases/download/v#{version}/Glyphary.zip"
  name "Glyphary"
  desc "Character map of the whole of Unicode 16.0.0: blocks, emoji, favorites"
  homepage "https://jorviksoftware.cc/apps/glyphary"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glyphary.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Glyphary",
    "~/Library/HTTPStorages/cc.jorviksoftware.Glyphary",
    "~/Library/Preferences/cc.jorviksoftware.Glyphary.plist",
  ]
end
