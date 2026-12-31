class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.2.0/blood-sbom-v1.2.0-linux-x86_64.tar.gz"
      sha256 "91a472b90ea7ca289b23710646fe7b08f448f640b802b0680e7530e3b449f2bd"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.2.0/blood-sbom-v1.2.0-linux-arm64.tar.gz"
      sha256 "74c171c2632548200665a136c31350ddc58846d3fa5995f0a1bebabefdad2090"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/blood-sbom version")
  end
end
