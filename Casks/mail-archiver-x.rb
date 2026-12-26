cask "mail-archiver-x" do
  version "8.3.0"
  sha256 "0cddf73440be5712ea08a5d69d7dfdac12a5352a747103c29a884ee3462e460e"

  url "https://mailarchiver.b-cdn.net/MailArchiverX#{version}.dmg"
  name "Mail Archiver X"
  desc "Archive your email"
  homepage "https://www.mothsoftware.com/content/content/mailarchiverx.php"

  livecheck do
    url "https://www.mothsoftware.com/content/downloadsuccess/success.php"
    regex(/MailArchiverX(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  suite "Mail Archiver X Installer.app/Contents/Helpers", target: "Mail Archiver X"

  uninstall launchctl: "com.mothsoftware.mailarchiverx-helper.launchd",
            quit:      [
              "com.mothsoftware.mailarchiverx",
              "com.mothsoftware.mailarchiverx-helper",
            ]

  zap trash: [
    "~/Library/Application Support/.MailArchiverX5",
    "~/Library/Application Support/Mail Archiver X",
    "~/Library/Preferences/com.mothsoftware.mailarchiverx.plist",
  ]
end
