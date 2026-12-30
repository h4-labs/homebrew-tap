class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.2.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.1/blood-hunt-v0.2.1-linux-x86_64.tar.gz"
      sha256 "79edc585ba712ecca8705fc7a0c99bb4d9eac5423461adc773a920e6da72bef3"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.1/blood-hunt-v0.2.1-linux-arm64.tar.gz"
      sha256 "bd50caf1fffe9f3de5eed7ae4dd4b0292409fe23489264f5cbed9a1873cab1c4"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/blood-hunt version")
  end
end
