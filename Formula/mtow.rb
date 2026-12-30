class Mtow < Formula
  desc "Make sure your build is within platform limits before deployment"
  homepage "https://github.com/kitschpatrol/mtow"
  url "https://registry.npmjs.org/@kitschpatrol/mtow/-/mtow-1.0.0.tgz"
  sha256 "5cfbd6d3d11181a6527333cd9d7c27a4eee9d6e39e684309d98fffe6b68f6d26"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtow --version")
  end
end
