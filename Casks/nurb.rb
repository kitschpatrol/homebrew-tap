cask "nurb" do
  arch intel: "-intel"

  version "1.33.0"
  sha256 arm:   "1dd801c7e684ae707b1e9c6ac88ebb983a450b68f5d26336c6911d9ad50b44c3",
         intel: "603b7bfbf873f0bec9ef4c39ad1fef791247c6c7bd6796e0ae773b0d2c451059"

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
