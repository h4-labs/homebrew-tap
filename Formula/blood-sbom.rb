class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, reachability, archive, and binary auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.9.0/blood-sbom-v1.9.0-linux-x86_64.tar.gz"
      sha256 "b00e1cc037a3c217df4791c347aeeea7d46a833f95f22599197f3e9a6544acf8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.9.0/blood-sbom-v1.9.0-linux-arm64.tar.gz"
      sha256 "09091004e2a4ad522968ef7412be4b01c9ec4b3c0c9a76075093ffd3d212e980"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.9.0", shell_output("#{bin}/blood-sbom version")
  end
end
