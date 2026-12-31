class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.2.0/blood-hunt-v1.2.0-linux-x86_64.tar.gz"
      sha256 "9032de94983a53f8f1b2e3a36a15d08244367b2dde89f0129ecf360fb2a7b1a0"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.2.0/blood-hunt-v1.2.0-linux-arm64.tar.gz"
      sha256 "f50f35cc5beebc699b1507435e50d4e80ffe379ce8de42dc13c433f2a378472c"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-hunt version")
  end
end
