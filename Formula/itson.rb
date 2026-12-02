class Itson < Formula
  desc "Configuration-driven management of long-running interactive applications"
  homepage "https://github.com/kitschpatrol/itson"
  url "https://registry.npmjs.org/itson/-/itson-0.7.9.tgz"
  sha256 "abd110ce9f0076a288f207c916373c66146a7593e1b212919cdbdbbd8b88c46a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/itson --version")
  end
end
