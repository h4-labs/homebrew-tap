class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, reachability, archive, and binary auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.11.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.11.0/blood-sbom-v1.11.0-linux-x86_64.tar.gz"
      sha256 "4c8d7d738d8b5a2a6fb476343ac6a78fdaaeffe3e462c9c46ce89b4d3113f42a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.11.0/blood-sbom-v1.11.0-linux-arm64.tar.gz"
      sha256 "afc0d05bfaa5f18d495380290fe2c50f97f887ea141689f8d3ecc5ffcb43c6b4"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.11.0", shell_output("#{bin}/blood-sbom version")
  end
end
