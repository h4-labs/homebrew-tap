class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.1/agentir_v0.5.1_darwin_arm64"
      sha256 "493efc201f76f57af698641abad29111c3df87c84cbc75dca063a964bc01988a"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.1/agentir_v0.5.1_darwin_amd64"
      sha256 "dc58f736de22122dd63397843475189e0a874da9786534768c2278897a06c7a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.1/agentir_v0.5.1_linux_arm64"
      sha256 "4c62cad22d2510ef389fa2093ca373cff3cd66ecbe8c3424591e324d702d4a26"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.1/agentir_v0.5.1_linux_amd64"
      sha256 "973a1346f205abfa41947a6ee4261d81d2a1f26137c614acc33717c5e2a2f429"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.5.1", shell_output("#{bin}/agentir version")
  end
end
