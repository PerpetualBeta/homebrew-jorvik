cask "signalman" do
  version "1.0.1"
  sha256 "4113021699e7641653816c9558adcc390704916e27a8d6eeec9abf76dac8cf4c"

  url "https://github.com/PerpetualBeta/Signalman/releases/download/v#{version}/Signalman.zip"
  name "Signalman"
  desc "Menu bar app that switches the default audio output"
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
