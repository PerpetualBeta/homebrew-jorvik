cask "quiescence" do
  version "1.0.2"
  sha256 "4c769cfe5f027fb49ade021acebfff1b00cbad62ba76c3d646719dba81b1c48c"

  url "https://github.com/PerpetualBeta/Quiescence/releases/download/v#{version}/Quiescence.zip"
  name "Quiescence"
  desc "Menu bar app that hides or quits apps after you stop using them"
  homepage "https://jorviksoftware.cc/utilities/quiescence"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Quiescence.app"

  zap trash: [
    "~/Library/Caches/cc.jorviksoftware.Quiescence",
    "~/Library/HTTPStorages/cc.jorviksoftware.Quiescence",
    "~/Library/Preferences/cc.jorviksoftware.Quiescence.plist",
  ]
end
