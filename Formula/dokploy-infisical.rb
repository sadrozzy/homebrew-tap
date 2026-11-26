class DokployInfisical < Formula
  desc "TUI for bidirectional Dokploy and Infisical secret sync"
  homepage "https://github.com/sadrozzy/dokploy-infisical"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sadrozzy/dokploy-infisical/releases/download/v0.1.0/dokploy-infisical-darwin-arm64.tar.gz"
      sha256 "68a31de1790c09a65f399048f50fbf9f924c5ff822aa20ba38c7934f767168db"
    else
      url "https://github.com/sadrozzy/dokploy-infisical/releases/download/v0.1.0/dokploy-infisical-darwin-x64.tar.gz"
      sha256 "6223d9b94c10413373571bddb7823d29742a44928224686c58e3cfb3aa3cf306"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sadrozzy/dokploy-infisical/releases/download/v0.1.0/dokploy-infisical-linux-arm64.tar.gz"
      sha256 "6edae2a56c97ee5c2166eeab8d70bf148f5a494e29c0f3aa9628d87b303d08e3"
    else
      url "https://github.com/sadrozzy/dokploy-infisical/releases/download/v0.1.0/dokploy-infisical-linux-x64.tar.gz"
      sha256 "cab4d0eae01634a18a72ca42c8db7919ec4cf3bc0d7f3fbe96e16f7adac4df9c"
    end
  end

  def install
    bin.install "dokploy-infisical"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dokploy-infisical --version")
  end
end
