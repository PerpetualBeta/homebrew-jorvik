cask "reverie" do
  version "1.0.11"
  sha256 "08bf45af6d3a8c63689870bb3b77d93c79343d5b7208a6269b75b05063297fdf"

  url "https://github.com/PerpetualBeta/Reverie/releases/download/v#{version}/Reverie.zip"
  name "Reverie"
  desc "Screen saver drawing inked roulette curves over an animated wavescape"
  homepage "https://jorviksoftware.cc/screensavers/reverie"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  screen_saver "Reverie.saver"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Reverie",
    "~/Library/HTTPStorages/cc.jorviksoftware.Reverie",
    "~/Library/Preferences/cc.jorviksoftware.Reverie.plist",
  ]
end
