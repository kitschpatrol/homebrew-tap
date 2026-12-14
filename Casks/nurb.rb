cask "nurb" do
  arch intel: "-intel"

  version "1.34.0"
  sha256 arm:   "96d02898ff0ebfa2b36e3c8dd9c331f052112c89f0a4d130d3d468af27fb62d2",
         intel: "b3c104bbb85dac0bd8d4fc24464afb80325e55a5a64f36c20b31d4e5e10db7d5"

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
