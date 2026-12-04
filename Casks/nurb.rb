cask "nurb" do
  arch intel: "-intel"

  version "1.18.1"
  sha256 arm:   "d40e70853243080148496e1ac31b44376012b1e989fe3c1a5f1eb97af73f5683",
         intel: "eb3996953c063995ce5363a2b4170f6c94c814732206dd67db4125c287bbedc0"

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
