class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS/TLS JA4/JA4S/HTTP dissector, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.13.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.13.0/blood-pcap-v0.13.0-linux-x86_64.tar.gz"
      sha256 "885c153032c61ed4e7e759532ed2568008ec6e5d2f0b278d6aa26b4dc683700a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.13.0/blood-pcap-v0.13.0-linux-arm64.tar.gz"
      sha256 "9b2a973c5f5d659f36fa666a99674320c3f85336f7561a9e9ccacee90d362208"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/blood-pcap version")
  end
end
