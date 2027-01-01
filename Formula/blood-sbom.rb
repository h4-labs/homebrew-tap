class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.8.0/blood-sbom-v1.8.0-linux-x86_64.tar.gz"
      sha256 "f292a2661436b968d30b42ae49a78aa2a28629039ef45215bfa41738e3af09f4"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.8.0/blood-sbom-v1.8.0-linux-arm64.tar.gz"
      sha256 "1d6be65ccb23f5067f3ba27ad3d4860f544379ee73470ba206d1f79020a3c2ae"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.8.0", shell_output("#{bin}/blood-sbom version")
  end
end
