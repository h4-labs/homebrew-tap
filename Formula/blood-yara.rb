class BloodYara < Formula
  desc "Zero-authority YARA-subset scanner, ReDoS-proof Thompson NFA matcher, RWX/entropy temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-yara"
  version "0.14.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.14.0/blood-yara-v0.14.0-linux-x86_64.tar.gz"
      sha256 "63fd540e3d3a17f4eb6d6a1b7f9f2342818f376008ae25d2426ffcda3b1ba50f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-yara/releases/download/v0.14.0/blood-yara-v0.14.0-linux-arm64.tar.gz"
      sha256 "4d01a0924c74216f7c341d754931e5823846550b3536daa3c42bf2fe2e9220ef"
    end
  end

  def install
    bin.install "blood-yara"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-yara version")
  end
end
