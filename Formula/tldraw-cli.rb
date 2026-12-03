class TldrawCli < Formula
  desc "Exporting tldraw sketches to PNG or SVG images"
  homepage "https://github.com/kitschpatrol/tldraw-cli"
  url "https://registry.npmjs.org/@kitschpatrol/tldraw-cli/-/tldraw-cli-6.1.3.tgz"
  sha256 "e5e2930657bb172b8513996cdcd71bdb87c17ce86b2976f844c750bfa510168d"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/tldraw-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tldraw-cli --version")
  end
end
