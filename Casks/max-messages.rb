cask "max-messages" do
  version "1.2.2"
  sha256 "b4f7ff052f03651c1017260242148e0caed38e1e411338da9f26315227873011"

  url "https://mailarchiver.b-cdn.net/MAXMessages#{version}.dmg"
  name "MAX Messages"
  desc "Archive your messages"
  homepage "https://www.mothsoftware.com/content/content/maxmessages.php"

  livecheck do
    url "https://www.mothsoftware.com/content/downloadsuccess/success_maxmessages.php"
    regex(/MAXMessages(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  suite "MAX Messages Installer.app/Contents/Helpers", target: "MAX Messages"

  uninstall quit: "com.mothsoftware.messages"

  zap trash: [
    "~/Library/Application Support/MAX Messages",
    "~/Library/Preferences/com.mothsoftware.messages.plist",
  ]
end
