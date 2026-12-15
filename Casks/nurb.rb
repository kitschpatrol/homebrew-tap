cask "nurb" do
  arch intel: "-intel"

  version "1.35.0"
  sha256 arm:   "9b1db9a4abc94f752b551aee578849c614525b2db611803efcc89c0ee6a25ea2",
         intel: "e1b58196d65f769b16bb678d68db7b0125c1c8b51a71e0b7a2f2c573520e61af"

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
