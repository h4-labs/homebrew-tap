class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.15.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.1/agentir_v0.15.1_darwin_arm64"
      sha256 "8cecd3930d85f6153fc62319f2321e4751fb9632a5958a0f6c75f9899b35795f"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.1/agentir_v0.15.1_darwin_amd64"
      sha256 "c8083c81bc13c826237766c51c621f21b76c743e1e9c58088e5489155ad166e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.1/agentir_v0.15.1_linux_arm64"
      sha256 "36453df3c183a66f9d07f13e4ae6b86bb2a23c4c85aea86886ef4748a92002df"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.1/agentir_v0.15.1_linux_amd64"
      sha256 "79deea7d52dc458ee9d2d34cae2ef97e9df72c91f699c804a53279049c2ba894"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.15.1", shell_output("#{bin}/agentir version")
  end
end
