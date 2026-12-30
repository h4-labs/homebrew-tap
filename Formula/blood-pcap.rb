class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.2.0/blood-pcap-v0.2.0-linux-x86_64.tar.gz"
      sha256 "8ad2d1d34c4360a5a45c18e236c900d857acda6b606b6470a35f42bb8596b308"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.2.0/blood-pcap-v0.2.0-linux-arm64.tar.gz"
      sha256 "f7708d9b5a7b65f5a54672b44a20b23a493d7e479eea73abad8c3fe6d0f82941"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/blood-pcap version")
  end
end
