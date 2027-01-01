class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS/TLS JA4/JA4S/HTTP dissector, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.14.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.14.0/blood-pcap-v0.14.0-linux-x86_64.tar.gz"
      sha256 "7f248f8c33490fd0ed9c6a528067695e9e54a2574b298dca2a580d1e933b3d79"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.14.0/blood-pcap-v0.14.0-linux-arm64.tar.gz"
      sha256 "6afa5105c04e8045e26f5d8eba69a42690c2cad3d6ac9adefae5117695216296"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/blood-pcap version")
  end
end
