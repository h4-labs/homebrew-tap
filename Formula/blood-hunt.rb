class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.4.0/blood-hunt-v0.4.0-linux-x86_64.tar.gz"
      sha256 "781e8939fef05bebc2cafc27fcdaff2af44d3ee58bc4e7ec5bdb134ebba88e1b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.4.0/blood-hunt-v0.4.0-linux-arm64.tar.gz"
      sha256 "bf8da240a0e6c9e1d8f685fb680c23a63713bf41804510bf842341d0e8851ee6"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/blood-hunt version")
  end
end
