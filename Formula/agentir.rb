class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.0/agentir_v0.10.0_darwin_arm64"
      sha256 "5529437686271a5ea0a97f9af276872b923a8d1760692f5d8e1907d66d305de6"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.0/agentir_v0.10.0_darwin_amd64"
      sha256 "0916c8c4e7e4418b40438efe7aa038af611444e5d424c70011d4d88ce365b455"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.0/agentir_v0.10.0_linux_arm64"
      sha256 "409b9b3e97b6a6eb8fd9cc8e1b034b4a516e9c0b43f0c93614218f27440bcfa3"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.0/agentir_v0.10.0_linux_amd64"
      sha256 "82774e7a04d7bf65ebc2995b422b159855832ba7278997c02706ca310954e86b"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/agentir version")
  end
end
