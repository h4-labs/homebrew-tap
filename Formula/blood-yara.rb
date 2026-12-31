class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.8.0/blood-yara-v0.8.0-linux-x86_64.tar.gz"
      sha256 "702dce5c6fc6060792185a5b3053709613b22a448ad3b2747bbc7dfd8e261b2f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.8.0/blood-yara-v0.8.0-linux-arm64.tar.gz"
      sha256 "bf67cfc854f158f890151cde77e2adf028969e6ceac9307a6cb59eca8298bbf5"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-yara version")
  end
end
