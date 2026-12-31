class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.9.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.9.1/blood-pcap-v0.9.1-linux-x86_64.tar.gz"
      sha256 "48a3ccd6090e52e39e4edddeed03ab07cef4452be74b191a087b01550ddbbcc1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.9.1/blood-pcap-v0.9.1-linux-arm64.tar.gz"
      sha256 "e00b324e8b3d96eb82bda2dc9a7684d6851a8ba59a2c8567ca3474785c1dc7b7"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-pcap version")
  end
end
