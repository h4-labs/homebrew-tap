class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.16.0/agentir_v0.16.0_darwin_arm64"
      sha256 "ceb59584054f2a9d061cf112ff31acdc626d2e42b6cc8ac356969aacb05e1f5a"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.16.0/agentir_v0.16.0_darwin_amd64"
      sha256 "295a6bb06fc82e36c44fa2c91d52858e147cc169ffc6f1ebe35c96ab8c061d62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.16.0/agentir_v0.16.0_linux_arm64"
      sha256 "6a4599d4ced21a669c4c5dd0b251c7e3cf92e36e45d1fe7cd4ca3f174315a31c"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.16.0/agentir_v0.16.0_linux_amd64"
      sha256 "d040cdb5a014bc8469b6640ba3c9d2201caa32895112b4f5755d302257caf2c2"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentir version")
  end
end
