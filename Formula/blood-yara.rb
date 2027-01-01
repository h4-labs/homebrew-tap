class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.9.0/blood-yara-v0.9.0-linux-x86_64.tar.gz"
      sha256 "542e299caf8ac5a2756872216e16a3dcbef6628ff7931d412c69cfafab1601cb"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.9.0/blood-yara-v0.9.0-linux-arm64.tar.gz"
      sha256 "7cc3db8db7f65e47172dff4b1ed6f9afa1d6a5357f9ec26ed67679f85ba23384"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/blood-yara version")
  end
end
