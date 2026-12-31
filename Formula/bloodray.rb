class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.5.0/bloodray-v6.6.0-linux-x86_64.tar.gz"
      sha256 "82f3e7e752de919d80f38dd1f926f9d059d5fb52a1a13c183c95045621e15ba3"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.5.0/bloodray-v6.6.0-linux-arm64.tar.gz"
      sha256 "976da03e3aa56a54c413392555abac5c6f0a0cd80e08ef50ae528da0e2facfd9"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.5.0", shell_output("#{bin}/bloodray version")
  end
end
