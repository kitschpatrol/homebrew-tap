cask "nurb" do
  arch intel: "-intel"

  version "1.51.1"
  sha256 arm:   "68c25f3ce19b33c01aa87098227eb458ce16e786fd47bbff1e5268f7a05f1435",
         intel: "092ed59a8d561a53bfda9b024ddf0c705c8dc0f23eff0d3e7a831bb6a39801d1"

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
