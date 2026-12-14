cask "quiescence" do
  version "1.0.0"
  sha256 "35de89d974f0c0d8a40bfd9f513a2bde253006a2777be4ff74b868eab51594aa"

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
