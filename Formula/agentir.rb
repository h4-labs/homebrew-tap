class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.9.0/agentir_v0.9.0_darwin_arm64"
      sha256 "4f4aba4cc1006679cb5b024bbbef376b62ffe30e3a491ce4db2e6a2459aa0e05"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.9.0/agentir_v0.9.0_darwin_amd64"
      sha256 "b5c53fc69c3d244c0bc5bfbba51b008e8d5cbae311f00c3941d7a9b7c4775893"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.9.0/agentir_v0.9.0_linux_arm64"
      sha256 "ca1bfeb00af7aa1c9684c314808abe14eaceacec55f4e333dcba057b748e0012"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.9.0/agentir_v0.9.0_linux_amd64"
      sha256 "37641320a0dc028f7873c5760dc47ddd1d05ce7f260285401c459980418ab47c"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/agentir version")
  end
end
