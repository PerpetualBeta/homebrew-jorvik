cask "glyphary" do
  version "1.0.1"
  sha256 "91e9385daa7dbabb50367abbda886d22a1206a12b5e8546375dfb019e104d197"

  url "https://github.com/PerpetualBeta/Glyphary/releases/download/v#{version}/Glyphary.zip"
  name "Glyphary"
  desc "The whole of Unicode 16.0.0 in a character map: blocks, emoji, favorites"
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
