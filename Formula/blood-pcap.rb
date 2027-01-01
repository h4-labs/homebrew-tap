class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS/TLS JA4/JA4S/HTTP dissector, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.15.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.15.0/blood-pcap-v0.15.0-linux-x86_64.tar.gz"
      sha256 "525e55b66e280827b10fd1bf360bdd63465cbc7f8b3de0bd265b882acbe0263f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.15.0/blood-pcap-v0.15.0-linux-arm64.tar.gz"
      sha256 "bad962f340c423ab42e3e778cda3bf24c8a25b8a2964ab92a8651fb492ff6296"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-pcap version")
  end
end
