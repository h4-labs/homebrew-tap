class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.5.0/blood-sbom-v1.5.0-linux-x86_64.tar.gz"
      sha256 "eeb77d60133138297c9c0e0730db4b4325c3e443e0821893e7037df5549dc4b1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.5.0/blood-sbom-v1.5.0-linux-arm64.tar.gz"
      sha256 "9f376924133b01d48338f8b86d0b38c6be84458ccc0e86ae4d2b1becbb8428b4"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/blood-sbom version")
  end
end
