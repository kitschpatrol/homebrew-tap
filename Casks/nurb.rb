cask "nurb" do
  arch intel: "-intel"

  version "1.38.2"
  sha256 arm:   "6f4e9d8d454bdcfd2669bbabe76c8a4374eb5ade49cc739622b0564baf543615",
         intel: "06b3e643fa1aaa8db18e15b3993a19451d80c410ab41fb6d7d0797531460426a"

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
