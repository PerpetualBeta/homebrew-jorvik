cask "kairos" do
  version "1.1.8"
  sha256 "0e9029bfa3bef97def3a3c21a06840c6229bb8ec5b829dc35c7823e19c32a858"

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
