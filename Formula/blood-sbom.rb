class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "0.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.6.0/blood-sbom-v0.6.0-linux-x86_64.tar.gz"
      sha256 "94566ca976841fab0ef87fd9d683563543829f1432d0aceeff5166844105ccf9"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v0.6.0/blood-sbom-v0.6.0-linux-arm64.tar.gz"
      sha256 "78800a4a842d2c53e8002d57ae081ed67a446728447d8467ecf6ce270233c76f"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/blood-sbom version")
  end
end
