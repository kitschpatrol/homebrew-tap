class Itson < Formula
  desc "Configuration-driven management of long-running interactive applications"
  homepage "https://github.com/kitschpatrol/itson"
  url "https://registry.npmjs.org/itson/-/itson-0.7.10.tgz"
  sha256 "19f5b2e84327fc0cea8e899f95cda751ceec42951769ee4098990a4ba51cfc6a"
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
