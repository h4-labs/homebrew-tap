class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.5.0/blood-hunt-v1.5.0-linux-x86_64.tar.gz"
      sha256 "b1a454532e6e2bf65017f4acdb501345ccbd1493b2d901f633451fc5dcde0f5b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.5.0/blood-hunt-v1.5.0-linux-arm64.tar.gz"
      sha256 "0b38c45466deabe4cba09063fb330e0aac78e03c6e6f5a2d54212ea0e14f8607"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/blood-hunt version")
  end
end
