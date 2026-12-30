class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.9.0/blood-sbom-v0.9.0-linux-x86_64.tar.gz"
      sha256 "1b68557dc1e69f84cc9855cd7fb543eb1aa7c5cd1371ccc949ddeffd287cd881"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.9.0/blood-sbom-v0.9.0-linux-arm64.tar.gz"
      sha256 "89c28771ad2c1f4b26599dc4f3eb1a2870ec5b10d2d95e678f8ff983a8e7478a"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/blood-sbom version")
  end
end
