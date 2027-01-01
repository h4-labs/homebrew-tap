class BloodSbom < Formula
  desc "Supply-chain SBOM, CBOM, OpenVEX, reachability, archive, and binary auditor for Blood"
  homepage "https://github.com/h4-labs/blood-sbom"
  version "1.10.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.10.0/blood-sbom-v1.10.0-linux-x86_64.tar.gz"
      sha256 "b23f726140b4254fc21ba8fae25973bb7765b5341359ebf9bdff62b97b1cd214"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-sbom/releases/download/v1.10.0/blood-sbom-v1.10.0-linux-arm64.tar.gz"
      sha256 "8fe3c9008822136ab3faf59e5f0a5eb1e072b74085913ae0d0301c889e6afa4d"
    end
  end

  def install
    bin.install "blood-sbom"
  end

  test do
    assert_match "1.9.0", shell_output("#{bin}/blood-sbom version")
  end
end
