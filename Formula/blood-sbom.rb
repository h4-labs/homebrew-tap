class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.8.0/blood-sbom-v0.8.0-linux-x86_64.tar.gz"
      sha256 "e2c93aef5f76d1e0a04037a93f4c21610d26f1431b2d66cadfbe757acede536a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.8.0/blood-sbom-v0.8.0-linux-arm64.tar.gz"
      sha256 "5feb594659ead707c3ef4c2eaf22ac77d446c7163a53a5f2d8110923f3cd66b9"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-sbom version")
  end
end
