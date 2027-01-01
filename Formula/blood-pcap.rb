class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.12.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.12.0/blood-pcap-v0.12.0-linux-x86_64.tar.gz"
      sha256 "a84ef570e4062d39d69fee5c7449a245c4cff6e3005fc72c7d246c84fff9684b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.12.0/blood-pcap-v0.12.0-linux-arm64.tar.gz"
      sha256 "9e62e5bdc993a327f2851934ef08e4faa369e574473d95836dc12e491b03b1e3"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/blood-pcap version")
  end
end
