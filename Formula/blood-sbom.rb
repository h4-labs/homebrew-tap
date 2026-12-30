class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.9.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.9.1/blood-sbom-v0.9.1-linux-x86_64.tar.gz"
      sha256 "08c3aeef30ae5c981e8fcaaa4d06a47140811443ccf04d18cf6836f9ae02e48d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.9.1/blood-sbom-v0.9.1-linux-arm64.tar.gz"
      sha256 "7aefd8f20173964f9ca3a030e281d91214ecaeeb6e120722b684e9bb2e90c781"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/blood-sbom version")
  end
end
