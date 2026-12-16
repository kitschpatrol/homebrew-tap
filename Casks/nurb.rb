cask "nurb" do
  arch intel: "-intel"

  version "1.36.0"
  sha256 arm:   "23e1d2966012f852c05cb9fef122ad830c98b329623da5ba80aa368774e13699",
         intel: "9e6a6caa8c3d5eb7cd2ea854397868f5bca182823df4f2f11a3d786ef682cd23"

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
