class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.7.0/blood-hunt-v1.7.0-linux-x86_64.tar.gz"
      sha256 "766211e7ff52b6190cca0452145d0b9e2c9b70df84fc4f23bfe12c36eb91365d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.7.0/blood-hunt-v1.7.0-linux-arm64.tar.gz"
      sha256 "39f4c3cd8e8fd59a5b32513cef19056678b36db950dd1611c6c6ec890a017b0a"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/blood-hunt version")
  end
end
