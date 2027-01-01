class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.11.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.11.0/blood-pcap-v0.11.0-linux-x86_64.tar.gz"
      sha256 "c17eec12c5ecb667a7d5a347f2818c78a2d82ac32f2e3fd01d41b51bc2420890"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.11.0/blood-pcap-v0.11.0-linux-arm64.tar.gz"
      sha256 "79a7e427ffc70ec5fb74154fa431cca5b7cb8700f17b58c85c4558de1dc1ae2e"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/blood-pcap version")
  end
end
