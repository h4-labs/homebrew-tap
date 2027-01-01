class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.9.0/bloodray-v7.9.0-linux-x86_64.tar.gz"
      sha256 "9623dcf187a1df6c5ca69ac0ca636b00adca530fc1cb92885cefab8ae1c622e2"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.9.0/bloodray-v7.9.0-linux-arm64.tar.gz"
      sha256 "e4b01749224bddc87f05ad365008eb45d7c1d9d825783df7200f036b5e9d04af"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.9.0", shell_output("#{bin}/bloodray version")
  end
end
