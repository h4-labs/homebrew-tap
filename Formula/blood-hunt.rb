class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.1.0/blood-hunt-v1.1.0-linux-x86_64.tar.gz"
      sha256 "6d35391c16b6678e15d090891da04ef8e641349ba37ef62f4a634b36a0aaa5df"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.1.0/blood-hunt-v1.1.0-linux-arm64.tar.gz"
      sha256 "8c9633427a35dad9284e79ccbb24f814032bf01ada5a31ba16795d6ef6411241"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-hunt version")
  end
end
