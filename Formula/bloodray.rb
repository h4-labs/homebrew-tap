class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.2.0/bloodray-v6.2.0-linux-x86_64.tar.gz"
      sha256 "819d155974d28c6a7459048254e4be8476d3d4335fe67788e655b28420e5f4fb"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.2.0/bloodray-v6.2.0-linux-arm64.tar.gz"
      sha256 "5064669a0b4d6fbe4ae1bf384bc124f77fae1a0c0457098277ebb1d3809a1ab9"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.2.0", shell_output("#{bin}/bloodray version")
  end
end
