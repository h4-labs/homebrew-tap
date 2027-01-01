class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR and AppSec correlator unifying SARIF 2.1.0, blood-sbom, blood-evtx, blood-pcap, and blood-yara in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "1.4.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.4.1/blood-hunt-v1.4.1-linux-x86_64.tar.gz"
      sha256 "651999ade9a5f8cc1950f24a9ea31530e53a5ac897e1217948c2dc15bbf94929"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v1.4.1/blood-hunt-v1.4.1-linux-arm64.tar.gz"
      sha256 "02e56091b4007ae296422ba17e375ec871625400260a4495724be8d0e307f79d"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "1.4.1", shell_output("#{bin}/blood-hunt version")
  end
end
