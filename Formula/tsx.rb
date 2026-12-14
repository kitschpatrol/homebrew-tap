class Tsx < Formula
  desc "Node.js enhanced with esbuild to run TypeScript and ESM files"
  homepage "https://tsx.hirok.io"
  url "https://registry.npmjs.org/tsx/-/tsx-4.23.16.tgz"
  sha256 "0df1158e9d18dad2bb9c33948309287dc84187e18f1081e2e3c45ebb93bbdfcc"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tsx --version")

    (testpath/"hello.ts").write <<~TYPESCRIPT
      const greeting: string = "Hello, Homebrew!"
      console.log(greeting)
    TYPESCRIPT
    assert_equal "Hello, Homebrew!", shell_output("#{bin}/tsx hello.ts").strip
  end
end
