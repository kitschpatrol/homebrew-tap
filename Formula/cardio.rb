class Cardio < Formula
  desc "TypeScript library and CLI tool for managing contacts on macOS"
  homepage "https://github.com/kitschpatrol/cardio"
  url "https://registry.npmjs.org/@kitschpatrol/cardio/-/cardio-0.1.0.tgz"
  sha256 "2d4c592eaa896a7a623d1619c0a88bde5d373833d2e4f9034b986564c817f508"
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
