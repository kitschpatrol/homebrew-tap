cask "nurb" do
  arch intel: "-intel"

  version "1.31.0"
  sha256 arm:   "8582b1a83d941b2bd9f6b2570a06704f4db386bfe011fa07c514b7b9c07f7baa",
         intel: "0d9afce2e8ace2b665ffc1229235e839d59b2c39a8a935579b1bcf2420321085"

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
