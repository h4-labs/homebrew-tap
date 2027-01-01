class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, ReDoS-proof Thompson NFA matcher, RWX/entropy temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.12.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.12.0/blood-yara-v0.12.0-linux-x86_64.tar.gz"
      sha256 "5fa99ac292256e30dcb4b114dd8d450359e7b43332223330ccced578a68b779f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.12.0/blood-yara-v0.12.0-linux-arm64.tar.gz"
      sha256 "f20371a7be10ee14338b4432a44d551ac52f1e5fc63ff1fcf01f5ee27db849e4"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/blood-yara version")
  end
end
