cask "nurb" do
  arch intel: "-intel"

  version "1.22.0"
  sha256 arm:   "fb6b37fd317f24bc4bf95b4b4594f82e18bf4df0dca1bf0bd6ade72b77157874",
         intel: "5ec6389c48bb8963bfbace0766f8da740764b6dada7199da96f2faee94f61d3a"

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
