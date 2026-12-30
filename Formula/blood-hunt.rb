class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.2.3"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.3/blood-hunt-v0.2.3-linux-x86_64.tar.gz"
      sha256 "e8cdfb2f957d224f3fd4e8bad05172332f11779e6ea9d8642c72be39d2596699"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.3/blood-hunt-v0.2.3-linux-arm64.tar.gz"
      sha256 "843b899e23514e65f6b82178e2e3a552b32f17fe0a939ab0d2ba7a45fe454425"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.2.3", shell_output("#{bin}/blood-hunt version")
  end
end
