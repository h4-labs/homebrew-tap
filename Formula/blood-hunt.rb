class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.3.0/blood-hunt-v1.3.0-linux-x86_64.tar.gz"
      sha256 "091261345f051d89861f6e25ac4be87e2885e914894d846c163bd0af728b653b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.3.0/blood-hunt-v1.3.0-linux-arm64.tar.gz"
      sha256 "855cd021c53f906a68752c24240c48130bafc8b39fb37a5860ec296191a7e347"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/blood-hunt version")
  end
end
