class Cardio < Formula
  desc "TypeScript library and CLI tool for managing contacts on macOS"
  homepage "https://github.com/kitschpatrol/cardio"
  url "https://registry.npmjs.org/@kitschpatrol/cardio/-/cardio-0.2.0.tgz"
  sha256 "1ca413bc2020e1b971f0ef37d7b923a6714d8dfaba6b776c3f22a47211709d75"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cardio --version")
  end
end
