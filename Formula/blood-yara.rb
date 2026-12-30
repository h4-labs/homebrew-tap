class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.2.0/blood-yara-v0.2.0-linux-x86_64.tar.gz"
      sha256 "b052ee019fc9e2a071059942fcbf0672e47e92d5609bc806f1e5ac3ff07686c6"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.2.0/blood-yara-v0.2.0-linux-arm64.tar.gz"
      sha256 "b655f68d6e04ffb3978cb5d36b90642b2674a0c1a0bd2dc38408dceb19d5ceb7"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/blood-yara version")
  end
end
