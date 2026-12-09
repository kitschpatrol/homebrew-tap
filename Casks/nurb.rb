cask "nurb" do
  arch intel: "-intel"

  version "1.30.0"
  sha256 arm:   "19f141ff5824b801aaee01ebe8cdaf4fb8a23fcda4a004a2b2e7fd569ea4e3df",
         intel: "29f6634c3440740fb295ac4410f99aec21c726df2e4d52d885cf050ebed45e96"

  url "https://github.com/Shpigford/nurb/releases/download/v#{version}/nurb#{arch}.dmg"
  name "nurb"
  desc "Agentic CAD tool for 3D printing"
  homepage "https://github.com/Shpigford/nurb"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "nurb.app"

  zap trash: [
    "~/Library/Application Support/dev.nurb.desktop",
    "~/Library/Caches/dev.nurb.desktop",
    "~/Library/Preferences/dev.nurb.desktop.plist",
    "~/Library/Saved Application State/dev.nurb.desktop.savedState",
    "~/Library/WebKit/dev.nurb.desktop",
  ]
end
