class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.6.0/blood-hunt-v1.6.0-linux-x86_64.tar.gz"
      sha256 "3391b57f83c7851da61df2b168f9ccdeca82006db437bbcc537c218c2fed771d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.6.0/blood-hunt-v1.6.0-linux-arm64.tar.gz"
      sha256 "1beffffde5f37ce5d3eff7c59d61005b1d8452c488cf4c2f793e256d75f81cec"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/blood-hunt version")
  end
end
