class CloudflareCli < Formula
  desc "Deploy Workers and manage Cloudflare resources"
  homepage "https://developers.cloudflare.com/cf/"
  url "https://registry.npmjs.org/cf/-/cf-1.1.0.tgz"
  sha256 "c182ed45982e23f50ee88f0c75602b8a40d775a6b847f2b7c4f05fe78dc1e081"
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
