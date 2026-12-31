class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, call-graph reachability, archive, binary, and MCP auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.3.0/blood-sbom-v1.3.0-linux-x86_64.tar.gz"
      sha256 "7acb8f44e1a96afbcab2e344e75c06720852f45b87f98260d89ab8a8ad70f91d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.3.0/blood-sbom-v1.3.0-linux-arm64.tar.gz"
      sha256 "0f2b0825e8b1dd2249eca2ea53c70d0eee290e6f6fce9771213621cf5a68c369"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/blood-sbom version")
  end
end
