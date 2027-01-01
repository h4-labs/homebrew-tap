class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.1.0/blood-hunt-v2.1.0-linux-x86_64.tar.gz"
      sha256 "2c31b8aad8d64067b497bf0d36263f152a073c909b86ab72c8410d44c317c260"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.1.0/blood-hunt-v2.1.0-linux-arm64.tar.gz"
      sha256 "1f092bfc5ec6c3c76c11eff09dfa244e0ef6ac02ae33dae885c08845a2bc954d"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.1.0", shell_output("#{bin}/blood-hunt version")
  end
end
