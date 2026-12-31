class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.9.0/blood-pcap-v0.9.0-linux-x86_64.tar.gz"
      sha256 "4eaed754e1cfbd7fdbdb03b90cacde89dd724f6e829639ccc34069fb6b873f23"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.9.0/blood-pcap-v0.9.0-linux-arm64.tar.gz"
      sha256 "6244ce8f2a46a7368acbd9f4f6bb3f2dc5605590932b50891a6eefa5d23e56da"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-pcap version")
  end
end
