cask "nomen" do
  version "1.0.6"
  sha256 "4d69472813a46c0a23efc525d9a91e01e7c6c5c01655ef54da260cdba65789d2"

  url "https://github.com/PerpetualBeta/Nomen/releases/download/v#{version}/Nomen.zip"
  name "Nomen"
  desc "Rename screenshots by what they show, using on-device Apple Intelligence"
  homepage "https://jorviksoftware.cc/utilities/nomen"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Nomen.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Nomen",
    "~/Library/HTTPStorages/cc.jorviksoftware.Nomen",
    "~/Library/Preferences/cc.jorviksoftware.Nomen.plist",
  ]
end
