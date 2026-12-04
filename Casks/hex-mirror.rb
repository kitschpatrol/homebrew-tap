# Source: https://github.com/anomalyco/homebrew-tap/blob/HEAD/Casks/hex.rb
cask "hex-mirror" do
  version "3.6.0,b24d1d819291c26944532a0c6ae7efc0d402e32122a3e7f093ec86d6e92ad0d5"
  sha256 "b24d1d819291c26944532a0c6ae7efc0d402e32122a3e7f093ec86d6e92ad0d5"

  url "https://anoma.ly/release/hex/files/#{version.csv.second}/Hex.dmg"
  name "Hex"
  desc "Local voice dictation"
  homepage "https://anoma.ly/hex/"

  livecheck do
    url "https://anoma.ly/release/hex/desktop/stable.json"
    strategy :json do |json|
      version = json.dig("release", "version")
      checksum = json.dig("release", "targets", "macos-arm64-dmg", "sha256")
      next if version.blank? || checksum.blank?

      "#{version},#{checksum}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hex.app"

  uninstall quit: "anomaly.hex"

  zap trash: [
    "~/.config/hex",
    "~/Library/Application Support/hex",
    "~/Library/Caches/anomaly.hex",
    "~/Library/HTTPStorages/anomaly.hex",
    "~/Library/Preferences/anomaly.hex.plist",
    "~/Library/Saved Application State/anomaly.hex.savedState",
  ]
end
