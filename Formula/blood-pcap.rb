class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.6.0/blood-pcap-v0.6.0-linux-x86_64.tar.gz"
      sha256 "5929a0bb3d07fbe74c32bab0fb67e889a10d5329702482c65f47f2cdf204489d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.6.0/blood-pcap-v0.6.0-linux-arm64.tar.gz"
      sha256 "f9b6702f0a64c7046b6ec5cac9b0650b017ffa9b41503ec925a87ae069faa297"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/blood-pcap version")
  end
end
