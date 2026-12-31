class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.1.0/blood-sbom-v1.1.0-linux-x86_64.tar.gz"
      sha256 "df075cf2998b2a5e6c25809493bc2fc78de6bd9285e6f4236c1a8004024e4b4a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.1.0/blood-sbom-v1.1.0-linux-arm64.tar.gz"
      sha256 "a63f89dd62f7814cdbff2ee473427491c6235ae0207f2a547318fc4052fac47e"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/blood-sbom version")
  end
end
