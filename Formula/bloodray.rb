class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.8.0/bloodray-v7.8.0-linux-x86_64.tar.gz"
      sha256 "bd133263732bec7f2d85c2cac26366de7d299b23c1bf680b7e11ebe842772610"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.8.0/bloodray-v7.8.0-linux-arm64.tar.gz"
      sha256 "60d7ca56a9ac6b90666775ffd388b46ea1dc2eb410b89ab48459691d96ee8e31"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.6.0", shell_output("#{bin}/bloodray version")
  end
end
