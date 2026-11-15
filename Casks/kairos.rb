cask "kairos" do
  version "1.1.6"
  sha256 "d72239b7a92c4e3e0692551203bb2de08b4613f74bab959dd94544bd6a354ed1"

  url "https://github.com/PerpetualBeta/Kairos/releases/download/v#{version}/Kairos.zip"
  name "Kairos"
  desc "Front end for launchd: see and schedule your user agents"
  homepage "https://jorviksoftware.cc/apps/kairos"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Kairos.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Kairos",
    "~/Library/HTTPStorages/cc.jorviksoftware.Kairos",
    "~/Library/Preferences/cc.jorviksoftware.Kairos.plist",
  ]
end
