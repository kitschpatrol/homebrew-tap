cask "nurb" do
  arch intel: "-intel"

  version "1.15.0"
  sha256 arm:   "397ba27880ba4ab87acb40a1fcff3b25578fbcdf020f4788632d860ecf8a94b7",
         intel: "a8eecb75f794c3407aee4972ec7520140d5e46f3f8d6ebf8a3fff6e51e5126e3"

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
