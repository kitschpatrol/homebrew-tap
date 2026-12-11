cask "nurb" do
  arch intel: "-intel"

  version "1.32.0"
  sha256 arm:   "f96b6260758a378b80d824f3b5424afdc7b517d22e6eb5474825ea479c37dde6",
         intel: "d3904a4507c58fbf6f692531325ab3d863d4892e0d7c5fca1fdb6c2cc5747c6e"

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
