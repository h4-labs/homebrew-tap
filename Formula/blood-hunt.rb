class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.3.0/blood-hunt-v0.3.0-linux-x86_64.tar.gz"
      sha256 "ae4e006b4f795ed114056cf8fdad46850859a9b6350b01f261cfa6662355d5ec"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.3.0/blood-hunt-v0.3.0-linux-arm64.tar.gz"
      sha256 "d7bb015717dce85eae3ce71c38b318fade0d906667076e2fc82a24ff83721923"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/blood-hunt version")
  end
end
