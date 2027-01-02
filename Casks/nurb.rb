cask "nurb" do
  arch intel: "-intel"

  version "1.61.0"
  sha256 arm:   "c0a3b923348ecbf5b7a1456ddb9e1fed8b11cf8def75b455ad3eaac74fdc245f",
         intel: "a2224529633c6b9e9216c098d1893f1deaeaeeaa2bb0183fa545a3a56ff31374"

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
