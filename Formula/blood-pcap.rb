class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.10.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.10.1/blood-pcap-v0.10.1-linux-x86_64.tar.gz"
      sha256 "b8ec8c8b2f1ef927d6b5af5dd8c9050ed17f963df831f77ef91f1f2d408a5245"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.10.1/blood-pcap-v0.10.1-linux-arm64.tar.gz"
      sha256 "6f88ab3696668ad33bbed9606ce8d653307addc0f4e302c19a6b9b4eb61ac1c3"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/blood-pcap version")
  end
end
