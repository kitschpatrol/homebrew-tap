class TldrawCli < Formula
  desc "Exporting tldraw sketches to PNG or SVG images"
  homepage "https://github.com/kitschpatrol/tldraw-cli"
  url "https://registry.npmjs.org/@kitschpatrol/tldraw-cli/-/tldraw-cli-6.1.2.tgz"
  sha256 "bab419a14e5f6636009b5de5e205b06a071444b16f5c0fa579457b6bcb29f105"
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
