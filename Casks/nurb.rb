cask "nurb" do
  arch intel: "-intel"

  version "1.24.1"
  sha256 arm:   "df3061e4daa401b5b95cc832110908a396c02ce45f8c92649d757b0f272d3eea",
         intel: "938b115443edd8fde460be33a4890c47045e1c79b8718152b0825739ad8ee8ba"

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
