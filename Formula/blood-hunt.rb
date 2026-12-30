class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.1.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.1.1/blood-hunt-v0.1.1-linux-x86_64.tar.gz"
      sha256 "89cdd4632d73d4b6dc895bd6ed631aed7ade203787ad6580b1ac39abb9b31afa"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.1.1/blood-hunt-v0.1.1-linux-arm64.tar.gz"
      sha256 "d36699cb9c11d0f43e8566ec7e7ee8de70a63e1fac8ad131be8d208ff19fa04c"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/blood-hunt version")
  end
end
