class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "0.2.4"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.4/blood-hunt-v0.2.4-linux-x86_64.tar.gz"
      sha256 "b52a53e95c3c6d8200b4a3140d2df4e350a40bf7bdb89ac29606c378a4fe3bc8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v0.2.4/blood-hunt-v0.2.4-linux-arm64.tar.gz"
      sha256 "d82e6794a5943c32384a77c71afca9c07e601eca56c3e722a9c8e62047879477"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.2.4", shell_output("#{bin}/blood-hunt version")
  end
end
