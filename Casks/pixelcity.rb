cask "pixelcity" do
  version "1.0.0"
  sha256 "b02a5723e55c301e63602c1ddbc79fb29fc5ecd55cd9c25e388968616740658e"

  url "https://github.com/PerpetualBeta/PixelCity-macOS/releases/download/v#{version}/PixelCity.zip"
  name "Pixel City"
  desc "Screen saver that builds a procedural night city tower by tower and flies through it"
  homepage "https://jorviksoftware.cc/screensavers/pixelcity"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  screen_saver "PixelCity.saver"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.PixelCity",
    "~/Library/HTTPStorages/cc.jorviksoftware.PixelCity",
    "~/Library/Preferences/cc.jorviksoftware.PixelCity.plist",
  ]
end
