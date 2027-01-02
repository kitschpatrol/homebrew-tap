cask "simple-color-palette" do
  # The app is only published as a Dropbox link on the homepage,
  # "updated once a year", so livecheck extracts the version and URL
  # components from there together to keep them from drifting apart.
  version "1.5.0,1798736726,udasxk6qltbhlrdy5o1eg,1epsn12ytm03pvkfmrs2xkytj"
  sha256 "9ede112120fe28e16313d461f196a2cece64935c1222139d2452ab5d9388a560"

  url "https://www.dropbox.com/scl/fi/#{version.csv.third}/Simple-Color-Palette-#{version.csv.first}-#{version.csv.second}.zip?rlkey=#{version.csv.fourth}&raw=1"
  name "Simple Color Palette"
  desc "View, create, and edit color palettes in the Simple Color Palette format"
  homepage "https://sindresorhus.com/simple-color-palette"

  livecheck do
    url :homepage
    regex(%r{dropbox\.com/scl/fi/([^/]+)/Simple-Color-Palette-(\d+(?:\.\d+)+)-(\d+)\.zip\?rlkey=(\w+)}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |file_id, ver, build, rlkey| "#{ver},#{build},#{file_id},#{rlkey}" }
    end
  end

  depends_on macos: :tahoe

  app "Simple Color Palette.app"
end
