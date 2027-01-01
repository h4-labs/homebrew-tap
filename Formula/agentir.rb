class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.0/agentir_v0.15.0_darwin_arm64"
      sha256 "0e021d466ad859d2c06ddcc5b5e25e3205b040efc05fa85dad0ee0c4fc09eeeb"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.0/agentir_v0.15.0_darwin_amd64"
      sha256 "424086ad04588d038efb37ef9ed7b73214a160839e510e489c7cc75424aafc41"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.0/agentir_v0.15.0_linux_arm64"
      sha256 "68a109e1f2017af1a9c77aa11471794265ecc26bca4442a3b264c92a246487d2"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.15.0/agentir_v0.15.0_linux_amd64"
      sha256 "6d6d0aaf19ceeabcca776766a682098d3e665b9449a79e6048c46bfa10dd7f5c"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.15.0", shell_output("#{bin}/agentir version")
  end
end
