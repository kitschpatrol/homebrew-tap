class Poptab < Formula
  desc "Clean up specific browser tabs"
  homepage "https://github.com/kitschpatrol/poptab"
  url "https://registry.npmjs.org/poptab/-/poptab-1.2.5.tgz"
  sha256 "69d0b36812eb779ba90ebe2639e6b30bc936eb2d814ab8349c176f51ee163f2f"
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
