class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, bounded hex/Thompson-NFA engine, entropy triage, MITRE ATT&CK tags, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.7.0/blood-yara-v0.7.0-linux-x86_64.tar.gz"
      sha256 "7c8d9a29a400373758e00266483e2960c3d7215757e80a62dc8ba30590e930df"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.7.0/blood-yara-v0.7.0-linux-arm64.tar.gz"
      sha256 "b07a451b47fc547a73c94a6f2b4f64fdb6f63689d173579cab2a931b5ad37558"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-yara version")
  end
end
