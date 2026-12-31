class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.1.0/bloodray-v7.1.0-linux-x86_64.tar.gz"
      sha256 "7ab513aa3dfe01faf6c22b4bd9d4767beac3c70e2bd29773d55c305e33fec4f1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.1.0/bloodray-v7.1.0-linux-arm64.tar.gz"
      sha256 "13a161e8b5ee811358b1388e0cfdd48e605ffee1e2126fb705d029f6019fedfa"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.1.0", shell_output("#{bin}/bloodray version")
  end
end
