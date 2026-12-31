class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.5.0/blood-hunt-v0.5.0-linux-x86_64.tar.gz"
      sha256 "0a8a33a6fa3361a2a09c27a93865a31aa1018127b78028ed1b802d4abf66a926"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.5.0/blood-hunt-v0.5.0-linux-arm64.tar.gz"
      sha256 "9ef2e88103d35e974b39bf3d982c05b5f2fba9bf0b215c6f7cb17dcafe7d04aa"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/blood-hunt version")
  end
end
