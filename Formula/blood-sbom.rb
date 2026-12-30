class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.7.0/blood-sbom-v0.7.0-linux-x86_64.tar.gz"
      sha256 "6eec7d4a5ea6f1e6846bef319934394f16d457e69491276cc855eaf45676f1a1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.7.0/blood-sbom-v0.7.0-linux-arm64.tar.gz"
      sha256 "0287174500cc1cb5b48f4fe5d006366453efc8475891f04feaccb7c0677fc3e3"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-sbom version")
  end
end
