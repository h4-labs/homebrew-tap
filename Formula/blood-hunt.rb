class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.0.0/blood-hunt-v2.0.0-linux-x86_64.tar.gz"
      sha256 "472b6c72994bf8ebf65b02d63078f0c1d26e41882858f3fef19b4411266defa4"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.0.0/blood-hunt-v2.0.0-linux-arm64.tar.gz"
      sha256 "67f4f82716e8156ec33b0e7a437994ce5bbf0ffb14c4f976c7e72e107710de69"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.0.0", shell_output("#{bin}/blood-hunt version")
  end
end
