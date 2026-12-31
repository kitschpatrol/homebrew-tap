cask "nurb" do
  arch intel: "-intel"

  version "1.56.0"
  sha256 arm:   "47795d9b2a2acd78cddf3ac6ef316453a3a2e848fb11858afead817086863310",
         intel: "065cc6226384acb6437f7baab56e134538a674680b3947fc656bb2a4a9def9f6"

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
