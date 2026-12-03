class EsCheckMin < Formula
  desc "Find the minimum compatible ECMAScript version of a JavaScript file"
  homepage "https://github.com/kitschpatrol/es-check-min"
  url "https://registry.npmjs.org/es-check-min/-/es-check-min-1.0.15.tgz"
  sha256 "dc76c40a63e567de419fe2994fb8c6e5a0e7cb2ec9d7ede572ecad656aaf02de"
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
