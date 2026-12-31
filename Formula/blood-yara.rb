class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.5.0/blood-yara-v0.5.0-linux-x86_64.tar.gz"
      sha256 "01481cbf8d5dad9891c8c2e568b2eec3b67b719c120eadc1919a0d87e8b52cf2"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.5.0/blood-yara-v0.5.0-linux-arm64.tar.gz"
      sha256 "a94ba1ec80ece76cf1776da1f8e1c8bcaf0eae7a937d46393f23ff725f09ebc9"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/blood-yara version")
  end
end
