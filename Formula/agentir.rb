class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.1/agentir_v0.10.1_darwin_arm64"
      sha256 "7e5f8c2931ed90e6d7f5c083107b4c606ce2fff1d2fb1c904588ee7e03741b61"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.1/agentir_v0.10.1_darwin_amd64"
      sha256 "15ef4f9d1677a846f73472af4c16922b9ff8daf40676fd5ce74d43f74e1e634d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.1/agentir_v0.10.1_linux_arm64"
      sha256 "7d9d9c77baa3ba094f0282decc77328a120d0c7c1502c6ef11b0338ae9c9a94d"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.10.1/agentir_v0.10.1_linux_amd64"
      sha256 "01be79bae345a39fbc75b31b184436ac0c4682f596c8be0a8d8c8aa42b57fa29"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/agentir version")
  end
end
