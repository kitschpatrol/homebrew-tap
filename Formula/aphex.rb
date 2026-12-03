class Aphex < Formula
  desc "Apple Photos Export"
  homepage "https://github.com/kitschpatrol/aphex"
  url "https://registry.npmjs.org/@kitschpatrol/aphex/-/aphex-0.2.0.tgz"
  sha256 "453f6a953af7ab5ee36ef4f21393afa5174040db00a4e1f40c057ce7e2d76a78"
  license "MIT"

  depends_on arch: :arm64
  depends_on "dssim"
  depends_on "ffmpeg"
  depends_on "guetzli"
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
