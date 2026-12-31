class Aphex < Formula
  desc "Apple Photos Export"
  homepage "https://github.com/kitschpatrol/aphex"
  url "https://registry.npmjs.org/@kitschpatrol/aphex/-/aphex-0.3.1.tgz"
  sha256 "03dd6e8c1c6afb8303bb49c501d5ffd3493904845052247451be6b7b20b75074"
  license "MIT"

  depends_on arch: :arm64
  depends_on "dssim"
  depends_on "ffmpeg"
  depends_on "imagemagick"
  depends_on "libavif"
  depends_on :macos
  depends_on "mozjpeg"
  depends_on "node"
  depends_on "oxipng"
  depends_on "webp"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aphex --version")
  end
end
