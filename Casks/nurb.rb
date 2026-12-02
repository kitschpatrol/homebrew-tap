cask "nurb" do
  arch intel: "-intel"

  version "1.16.0"
  sha256 arm:   "d1b3260815c1610e0d77b9b223afd4529a936f363faf8b8cf9271ef17a1456c1",
         intel: "00342381197e95e6c09ca0face30531dd2a7af6e17ad2f78a03dec17e24b2a12"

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
