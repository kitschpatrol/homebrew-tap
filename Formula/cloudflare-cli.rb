class CloudflareCli < Formula
  desc "Deploy Workers and manage Cloudflare resources"
  homepage "https://developers.cloudflare.com/cf/"
  url "https://registry.npmjs.org/cf/-/cf-1.0.0.tgz"
  sha256 "05ec9bdfff58e45071ad28f0687f98b20b6b10be8f086b12bcf5b093121372c7"
  license any_of: ["MIT", "Apache-2.0"]

  # Cloudflare publishes release candidates under npm's latest tag.
  livecheck do
    url :stable
    strategy :npm
  end

  depends_on "node"

  conflicts_with "cf", because: "both install `cf` binaries"
  conflicts_with "cloudfoundry-cli", because: "both install `cf` binaries"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    generate_completions_from_executable(bin/"cf", "complete", shells: [:bash, :zsh, :fish, :pwsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloudflare --version")
    assert_match "cf dns records create", shell_output("#{bin}/cf cli search 'create a DNS record'")
  end
end
