cask "nurb" do
  arch intel: "-intel"

  version "1.38.3"
  sha256 arm:   "cc07162e876bb42bb124771bbebed8ce7a1a36c73bf3c3a9113766ad66290d9d",
         intel: "6af673044f88db1e5315000d902790da13d30d6282f96e6c3cedc1e0319a995a"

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
