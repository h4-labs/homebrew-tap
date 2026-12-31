class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.4.0/bloodray-v6.4.0-linux-x86_64.tar.gz"
      sha256 "67171d6d3ffb531c02794f603134b366fb877760521cc5ed0bd3b7027b607387"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.4.0/bloodray-v6.4.0-linux-arm64.tar.gz"
      sha256 "6a1c8a76b01273b0b5e9c7c738a2a010c0c293ba84d1c7c211e3ebaeb6833ecb"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.4.0", shell_output("#{bin}/bloodray version")
  end
end
