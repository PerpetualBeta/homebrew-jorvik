cask "glyphary" do
  version "1.0.0"
  sha256 "331c6a40deefeff05e6ce76e5a886a3690c0e3736a4e5f0c376fb8ccc42d9880"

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
