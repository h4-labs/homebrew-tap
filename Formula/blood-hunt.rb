class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.4.0/blood-hunt-v1.4.0-linux-x86_64.tar.gz"
      sha256 "aae1222b7e4911b0f01ff377615e591e43eacbc0b267862fc492c7c8ab0271f6"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.4.0/blood-hunt-v1.4.0-linux-arm64.tar.gz"
      sha256 "3fb1a32f4e815edac5ae1693f68540f99940729cd24e3ccd098826b64b678911"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/blood-hunt version")
  end
end
