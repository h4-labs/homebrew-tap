class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.6.0/blood-hunt-v0.6.0-linux-x86_64.tar.gz"
      sha256 "fc17fa9a037ed4433afd00b9e22a825801b4d98535b48e386741cc8d4019111a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.6.0/blood-hunt-v0.6.0-linux-arm64.tar.gz"
      sha256 "f4600f6b3af8f2e5659ee745b10c638e9ff10dcf4c3c8319221c4e36d6ae70f0"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/blood-hunt version")
  end
end
