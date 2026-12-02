class Poptab < Formula
  desc "Clean up specific browser tabs"
  homepage "https://github.com/kitschpatrol/poptab"
  url "https://registry.npmjs.org/poptab/-/poptab-1.2.4.tgz"
  sha256 "a41c28a3db3bf27e9db4539f45bdce971105febe475d6b165abf8c7d4f3fc415"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/poptab --version")
  end
end
