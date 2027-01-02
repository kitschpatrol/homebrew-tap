class EsCheckMin < Formula
  desc "Find the minimum compatible ECMAScript version of a JavaScript file"
  homepage "https://github.com/kitschpatrol/es-check-min"
  url "https://registry.npmjs.org/es-check-min/-/es-check-min-1.0.16.tgz"
  sha256 "32208ee8bcf75112278304b584a40df3625c62411959a9cc34a93fb29e914575"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/es-check-min --version")
  end
end
