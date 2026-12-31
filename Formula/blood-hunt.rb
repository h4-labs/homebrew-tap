class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.7.0/blood-hunt-v0.7.0-linux-x86_64.tar.gz"
      sha256 "d4c52061504e6f435dc0581d611c6f41233695d30c9688249ed4fab309e4b865"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.7.0/blood-hunt-v0.7.0-linux-arm64.tar.gz"
      sha256 "d5d4be0cf2ce71a52bc2ad78845248c6c29233515d521153ae6f1b36f989e81f"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-hunt version")
  end
end
