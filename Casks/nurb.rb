cask "nurb" do
  arch intel: "-intel"

  version "1.41.0"
  sha256 arm:   "dbcfd53d0191b0988efaafdf1e3d7f27981ab627c588e342f3b3053bb8c6919c",
         intel: "fef13cef9214c7df495deef57fad05118c95cf97a483134be4d2bb425d3ccdad"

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
