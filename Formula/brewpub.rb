class Brewpub < Formula
  desc "Publish and update Homebrew formula to your custom tap"
  homepage "https://github.com/kitschpatrol/brewpub"
  url "https://registry.npmjs.org/brewpub/-/brewpub-0.5.2.tgz"
  sha256 "53ab896559f308419397afcdf2b4231cd90b6f1df64b818c31f72123cef5042a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brewpub --version")
  end
end
