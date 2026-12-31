class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.6.0/bloodray-v7.6.0-linux-x86_64.tar.gz"
      sha256 "4dadbc60795b4c82dedacf3a0b2bedf225c282749f2817d98ce7efd364acbdd9"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.6.0/bloodray-v7.6.0-linux-arm64.tar.gz"
      sha256 "a7249b681222923a36ba27396df1fc8137a7a9b90c63596d34ff94a9c7ff25f0"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.6.0", shell_output("#{bin}/bloodray version")
  end
end
