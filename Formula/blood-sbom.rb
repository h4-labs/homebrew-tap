class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.6.0/blood-sbom-v1.6.0-linux-x86_64.tar.gz"
      sha256 "3ddea2c89b58e949a66b8dd1e871a043b09aa5b575a5567e7d3bb1a9412c4c44"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.6.0/blood-sbom-v1.6.0-linux-arm64.tar.gz"
      sha256 "2cd06fe76e7bf532ee422b783be907a7eb88e23c0b2745f1bb6c8072c57ddf91"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/blood-sbom version")
  end
end
