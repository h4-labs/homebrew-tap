class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.8.0/blood-pcap-v0.8.0-linux-x86_64.tar.gz"
      sha256 "2ba5bfc4baa245d48c9a24092f2fefa44dfadf6a95cd8c53c6b8b204a9e1798b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.8.0/blood-pcap-v0.8.0-linux-arm64.tar.gz"
      sha256 "0bd51cecc46889d63c72307d27057a46e8c2a3dc41cb39d8747610c6176c8216"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-pcap version")
  end
end
