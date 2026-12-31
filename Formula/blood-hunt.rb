class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.0.0/blood-hunt-v1.0.0-linux-x86_64.tar.gz"
      sha256 "b25c87a221336d0cdb864c1bcd62e667177e4fd6e6a6b6d038159dcb8747ed09"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.0.0/blood-hunt-v1.0.0-linux-arm64.tar.gz"
      sha256 "ddd763e745498484bd68ef69e8e2024d65213fa169524bbe6952bef2f4e84616"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-hunt version")
  end
end
