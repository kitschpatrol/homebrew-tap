cask "nurb" do
  arch intel: "-intel"

  version "1.42.0"
  sha256 arm:   "d50b70f2bbe367875a7f2d89af5f347e961f553b7a8cd65e7959b3af7e3ef21a",
         intel: "79df3e49f80dbc3f1b8d3ee6ad7c0349f2e00bbd3efe07e85c15aaa17b0a1b94"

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
