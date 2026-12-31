class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.6.0/blood-yara-v0.6.0-linux-x86_64.tar.gz"
      sha256 "9115bd735aed622f4b7e005796f02b907a5c4d50eb07fccffaefa49d5d055070"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.6.0/blood-yara-v0.6.0-linux-arm64.tar.gz"
      sha256 "d043581f5f7e51e4b571c5d4532904043cf21cf94518b23f517de06293486bb0"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/blood-yara version")
  end
end
