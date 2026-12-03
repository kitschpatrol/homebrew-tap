cask "nurb" do
  arch intel: "-intel"

  version "1.17.0"
  sha256 arm:   "aea52ef7ec0d42de48ae2d3961c5ed4ef26f1ec0901ff86209183e722de7ed20",
         intel: "b9c45749ab53bab33d9c6b219cb84c837c6e0427d64fefaf5d4b56d712b7ebcc"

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
