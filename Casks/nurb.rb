cask "nurb" do
  arch intel: "-intel"

  version "1.58.0"
  sha256 arm:   "1c97575f3c9ef259303915baa93557d7b671aeb7aa6b84dcda5e558c667b4c11",
         intel: "79b1b4b2664c493e334266da6ba8072114d57cfa0dff21df58704f27a09e82b7"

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
