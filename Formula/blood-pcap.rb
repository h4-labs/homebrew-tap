class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.10.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.10.0/blood-pcap-v0.10.0-linux-x86_64.tar.gz"
      sha256 "dc68e51f2381e93b93b042bad8565f4a0feb8d4704ef6331ca1b470bc197a3a8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.10.0/blood-pcap-v0.10.0-linux-arm64.tar.gz"
      sha256 "4f02db1b5d3c0b6c9e3dd3577d02fb023dbabb053d05aeff58e54b56873c29e6"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/blood-pcap version")
  end
end
