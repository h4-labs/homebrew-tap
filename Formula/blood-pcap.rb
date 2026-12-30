class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.1.0/blood-pcap-v0.1.0-linux-x86_64.tar.gz"
      sha256 "c2bfdceb5bcbebbb28b497ca79c7174064437847c86dc9d140ea44bf69283af1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.1.0/blood-pcap-v0.1.0-linux-arm64.tar.gz"
      sha256 "a527e3492d7a47602b13c201645b4c39339b02aab8d31789d4bd2a4114b874f7"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/blood-pcap version")
  end
end
