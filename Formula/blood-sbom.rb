class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.4.0/blood-sbom-v1.4.0-linux-x86_64.tar.gz"
      sha256 "72fca93bd2d0e7db2b042c1f9d0b66fc1126ceb1859d6cc200a5b272668f3646"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.4.0/blood-sbom-v1.4.0-linux-arm64.tar.gz"
      sha256 "d8f8741cba1c210f3d5ea158a3edbe680dbb1a5ecbd3da17c760f7ef9e18a302"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/blood-sbom version")
  end
end
