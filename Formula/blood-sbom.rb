class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.0.0/blood-sbom-v1.0.0-linux-x86_64.tar.gz"
      sha256 "54f4a700e2b0a2ff45368a0c9d62d4c63d7a5ba8f29af007817c970535b13a1a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.0.0/blood-sbom-v1.0.0-linux-arm64.tar.gz"
      sha256 "c2aad2786ff91215323bdc8b2cdcd3525f2c02fe9994fd6b343848f983eeabbc"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/blood-sbom version")
  end
end
