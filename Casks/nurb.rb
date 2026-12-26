cask "nurb" do
  arch intel: "-intel"

  version "1.44.1"
  sha256 arm:   "13e70bdbc2bcc485003ef86010416e77e1c1de05d3a8f661ca873c1dd5a9cd4f",
         intel: "254c1031d400c293e1d4d100cfd7abad5e3be5f8f604936a5d003ce6e53c7bb4"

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
