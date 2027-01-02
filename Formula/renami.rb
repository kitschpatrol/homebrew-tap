class Renami < Formula
  desc "Config-driven and content-aware automatic filename management"
  homepage "https://github.com/kitschpatrol/renami"
  url "https://registry.npmjs.org/@kitschpatrol/renami/-/renami-0.3.6.tgz"
  sha256 "eef50ff9bb512ab54b71caf5d3c3b3dd4926a3678ac1623f61a196b59a38d0fc"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/renami --version")
  end
end
