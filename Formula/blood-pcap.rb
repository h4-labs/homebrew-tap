class BloodPcap < Formula
  desc "Zero-authority PCAP/PCAPNG parser, DNS tunneling & loop guard, TLS JA4 fingerprinter, credential-redacting HTTP inspector, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-pcap"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.3.0/blood-pcap-v0.3.0-linux-x86_64.tar.gz"
      sha256 "f05f7d6b7821a760c61490afba20d77e660492058c292bc12f83b18f1ba7e633"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-pcap/releases/download/v0.3.0/blood-pcap-v0.3.0-linux-arm64.tar.gz"
      sha256 "b0c14438de6b0c16045a2f004a24cfd6c3fb890a461c69a341607b8e95b052aa"
    end
  end

  def install
    bin.install "blood-pcap"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/blood-pcap version")
  end
end
