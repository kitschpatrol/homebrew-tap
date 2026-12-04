class Aphex < Formula
  desc "Apple Photos Export"
  homepage "https://github.com/kitschpatrol/aphex"
  url "https://registry.npmjs.org/@kitschpatrol/aphex/-/aphex-0.3.0.tgz"
  sha256 "fba6b65bbb6c1960e369128f6d61203dfcdb00101687bbdf43638323f0ff6a28"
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
