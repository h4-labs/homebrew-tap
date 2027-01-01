class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.10.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.10.0/blood-yara-v0.10.0-linux-x86_64.tar.gz"
      sha256 "03b28a5371726cf24fa8c258f39344c6031fe3f87fb7d85e0501468eb6562465"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.10.0/blood-yara-v0.10.0-linux-arm64.tar.gz"
      sha256 "cfc61174c83566ab69361bc0c9683a85233230a1c41930742abd21a809e42c4c"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/blood-yara version")
  end
end
