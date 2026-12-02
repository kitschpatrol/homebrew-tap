class Snip < Formula
  desc "Snippet management"
  homepage "https://github.com/kitschpatrol/snip"
  url "https://registry.npmjs.org/@kitschpatrol/snip/-/snip-0.0.18.tgz"
  sha256 "9c13c2aa6723c36ddc0055fdcb9edab4142694aa0c38b1424be25aeb7d926f21"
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
