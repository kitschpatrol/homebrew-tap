class Snip < Formula
  desc "Snippet management"
  homepage "https://github.com/kitschpatrol/snip"
  url "https://registry.npmjs.org/@kitschpatrol/snip/-/snip-0.0.19.tgz"
  sha256 "62ff77f06d404cc53754cb96942f16ce3e0d98e5afef86e01c8a709408aff69a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snip --version")
  end
end
