class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.0/agentir_v0.8.0_darwin_arm64"
      sha256 "aa3b08c34a2c3aa3f3032b0c56d6e4c0b4e1d517144c5082ae44a3891f366c71"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.0/agentir_v0.8.0_darwin_amd64"
      sha256 "f37a5319689723daf2c77f47e87a37cb823d36b53df7444cae69216c9a965637"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.0/agentir_v0.8.0_linux_arm64"
      sha256 "85390ae642039d3e1025aa4eecb7c41496ebc7cd43bd707591930f1f012752d4"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.0/agentir_v0.8.0_linux_amd64"
      sha256 "fb16f2999d7cdef2129a27f820c2eb440d43dbe6d48457de7bf73e4d712cf6bf"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/agentir version")
  end
end
