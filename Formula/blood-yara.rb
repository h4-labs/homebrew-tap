class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, ReDoS-proof Thompson NFA matcher, RWX/entropy temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.13.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.13.0/blood-yara-v0.13.0-linux-x86_64.tar.gz"
      sha256 "6465a2d0afaf83610dd1046f7d44b76eb59cc10f14cd35480e7de164f8219154"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.13.0/blood-yara-v0.13.0-linux-arm64.tar.gz"
      sha256 "d53778c645d0e3ceea88343069ded22ed7a3dea3ed7a377317121dc168e51570"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/blood-yara version")
  end
end
