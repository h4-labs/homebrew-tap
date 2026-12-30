class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.1.0/blood-yara-v0.1.0-linux-x86_64.tar.gz"
      sha256 "7eaa48a0463e62bd13874528f20eda21f40d54c35051a45cf64877596a3cee08"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.1.0/blood-yara-v0.1.0-linux-arm64.tar.gz"
      sha256 "b48b498b4bff54451fa184edc38fbda886ca03124129233ad2a1d6008349aa2b"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/blood-yara version")
  end
end
