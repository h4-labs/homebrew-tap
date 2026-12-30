class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.4.0/blood-pcap-v0.4.0-linux-x86_64.tar.gz"
      sha256 "f590aa8eabb2c5ce93a9f765ba1e6a0aec7195eefc3451a3c60a2030c663216e"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.4.0/blood-pcap-v0.4.0-linux-arm64.tar.gz"
      sha256 "3f6e9dddac5c7bc9f43deb9b4a73adfdc9b646d7d1d8ac33135114b42001e25b"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/blood-pcap version")
  end
end
