cask "signalman" do
  version "1.0.0"
  sha256 "1308531b790f55f198b14e87ce7103fd6a6bade0797067e907250ee091d30db4"

  url "https://github.com/PerpetualBeta/Signalman/releases/download/v#{version}/Signalman.zip"
  name "Signalman"
  desc "Menu bar app that switches the Mac's default audio output"
  homepage "https://jorviksoftware.cc/utilities/signalman"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Signalman.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Signalman",
    "~/Library/HTTPStorages/cc.jorviksoftware.Signalman",
    "~/Library/Preferences/cc.jorviksoftware.Signalman.plist",
  ]
end
