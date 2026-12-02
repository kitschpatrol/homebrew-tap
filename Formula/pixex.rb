class Pixex < Formula
  desc "Pixelmator Export"
  homepage "https://github.com/kitschpatrol/pixex"
  url "https://registry.npmjs.org/pixex/-/pixex-0.2.3.tgz"
  sha256 "39a731e91a25518989d42e2361c206f9a997e831a5f9a1370c3761ba78344ab4"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pixex --version")
  end
end
