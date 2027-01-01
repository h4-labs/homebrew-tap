class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.11.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.11.0/blood-yara-v0.11.0-linux-x86_64.tar.gz"
      sha256 "ae3e509413d929122c1eba88e10a4b26e2b4a99cf801093cb85bfd55de4a9217"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.11.0/blood-yara-v0.11.0-linux-arm64.tar.gz"
      sha256 "d8226ee66fed70ce8351c8bce6ef5a0cd5849f4b96f724728c224eed1dd3d56e"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/blood-yara version")
  end
end
