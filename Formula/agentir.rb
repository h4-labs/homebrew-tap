class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.14.0/agentir_v0.14.0_darwin_arm64"
      sha256 "20e51b19f05772178d3c2271501382eb8b1e11e00fac80c4e6dc09525b5fc2fd"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.14.0/agentir_v0.14.0_darwin_amd64"
      sha256 "ef0c1e63ccd9a096610d1a91460388acecbbceaea0395c7e1c97438ed9a4bbcc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.14.0/agentir_v0.14.0_linux_arm64"
      sha256 "30f46cf5174f3bc7770a8497065b41e02a7ba021ce76801137712cf2ce0dbe81"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.14.0/agentir_v0.14.0_linux_amd64"
      sha256 "f20db6f16a23e1090453cbeec95d3ca4b6642576d762dde899973b03b6134320"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/agentir version")
  end
end
