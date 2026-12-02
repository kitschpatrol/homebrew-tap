class Vidup < Formula
  desc "Synchronize a local directory of video files to remote streaming services"
  homepage "https://github.com/kitschpatrol/vidup"
  url "https://registry.npmjs.org/vidup/-/vidup-1.0.22.tgz"
  sha256 "f8116a01c5283d51110c9f7f5ce7ee0051615fbc39454ad70c3eb81d3f1dae35"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vidup --version")
  end
end
