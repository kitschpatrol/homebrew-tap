class Cardio < Formula
  desc "TypeScript library and CLI tool for managing contacts on macOS"
  homepage "https://github.com/kitschpatrol/cardio"
  url "https://registry.npmjs.org/@kitschpatrol/cardio/-/cardio-0.3.0.tgz"
  sha256 "0fa976605f501a6d35a42e543ad81af431ba04d2c79399ff701009468cb458f6"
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
