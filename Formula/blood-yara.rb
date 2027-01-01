class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.9.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.9.1/blood-yara-v0.9.1-linux-x86_64.tar.gz"
      sha256 "dc0227f527fbfdbaeb524a0a11bdc4fe06c7188e101e2027545f52b594ccb0b5"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.9.1/blood-yara-v0.9.1-linux-arm64.tar.gz"
      sha256 "fc5f4fb9908f268a5c36f1543c9ad1b5567cd8ef098d7c175f11e16916b187bb"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/blood-yara version")
  end
end
