cask "nurb" do
  arch intel: "-intel"

  version "1.27.0"
  sha256 arm:   "77e292208e01d513ab8fe9861eabe64eb6ac33705e2eae0072c93a7392be464f",
         intel: "a1aa6883e0e60b78362425f9b4380f2234dac948b44b4d8351ca773a37eaab56"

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
