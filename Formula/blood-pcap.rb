class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.5.0/blood-pcap-v0.5.0-linux-x86_64.tar.gz"
      sha256 "33bfc4563c740ed0943fce5119f59237c2182cbedc0875cfdf8198526330de61"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.5.0/blood-pcap-v0.5.0-linux-arm64.tar.gz"
      sha256 "1b4cc0e46a8984d5816688c0fe166668da3a23306f811af25a2d6cc7a9d36ea1"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/blood-pcap version")
  end
end
