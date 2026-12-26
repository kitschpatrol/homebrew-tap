cask "oak-viewer" do
  arch arm: "arm_64", intel: "x86_64"

  version "4.7.1"
  sha256 arm:   "481a1bb74607bc11a3a924c8fdbf04e89d82834b6a3e11f789ad4022d6836bad",
         intel: "d30d54c0e710a70b34565a8eaf29c826e776850c18087a382c18e5d14ef9e78c"

  url "https://oak-viewer-releases.luxonis.com/data/#{version}/macos_#{arch}/Viewer.dmg"
  name "OAK Viewer"
  desc "Visualize output from Luxonis OAK cameras"
  homepage "https://docs.luxonis.com/software-v3/depthai/tools/oak-viewer/"

  livecheck do
    url "https://docs.luxonis.com/software-v3/depthai/tools/oak-viewer.md"
    regex(%r{/data/v?(\d+(?:\.\d+)+)/macos_arm_64/Viewer\.dmg}i)
  end

  depends_on macos: :monterey

  app "OAK Viewer.app"

  zap trash: [
    "~/Library/Application Support/OAK Viewer",
    "~/Library/Preferences/com.electron.oak-viewer.plist",
    "~/Library/Saved Application State/com.electron.oak-viewer.savedState",
  ]
end
