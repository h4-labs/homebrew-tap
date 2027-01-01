class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.7.0/blood-sbom-v1.7.0-linux-x86_64.tar.gz"
      sha256 "989a669ad5bf209cbf845847e865bd6fabffe94b87e66b0fb9e8901162648a51"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.7.0/blood-sbom-v1.7.0-linux-arm64.tar.gz"
      sha256 "be33d54d5030d6514dee2f85aae6bff3d126cd6c6d59ad18245f543212db8125"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/blood-sbom version")
  end
end
