class Vidup < Formula
  desc "Synchronize a local directory of video files to remote streaming services"
  homepage "https://github.com/kitschpatrol/vidup"
  url "https://registry.npmjs.org/vidup/-/vidup-1.0.23.tgz"
  sha256 "e8b85c3d54f0efc270bc201cb24ff0ec1bb87a8c9c110534d9ac238222243281"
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
