class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.5.0/blood-sbom-v0.5.0-linux-x86_64.tar.gz"
      sha256 "90f661bd0e6d4fa9c8e454ed1b4739f80ee5179619823d57c442787144ba92b7"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.5.0/blood-sbom-v0.5.0-linux-arm64.tar.gz"
      sha256 "81c51a1f0ed9d1186b1e948aae41cc7e33e136e85ec9b4fe67418969b9042a0e"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/blood-sbom version")
  end
end
