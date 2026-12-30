class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.2.2"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.2/blood-hunt-v0.2.2-linux-x86_64.tar.gz"
      sha256 "b82a2ffbc79ecdc562139823a3d56bf3f39838e3965e44b235e98aaad92890be"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.2/blood-hunt-v0.2.2-linux-arm64.tar.gz"
      sha256 "6524b546bb194474b16526a70264b3e0b9dd149dce19c80d2910cc4165b3757d"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.2.2", shell_output("#{bin}/blood-hunt version")
  end
end
