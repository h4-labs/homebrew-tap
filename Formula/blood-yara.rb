class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.4.0/blood-yara-v0.4.0-linux-x86_64.tar.gz"
      sha256 "2797cddda32b9ad9509b6a406412377ddc9a98d011712c986e47f70604373917"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.4.0/blood-yara-v0.4.0-linux-arm64.tar.gz"
      sha256 "1fa2d1c96efc1f67cb742eceac346121d9c2fc29b965f7accb4d23a89423279e"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/blood-yara version")
  end
end
