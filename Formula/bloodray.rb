class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.7.0/bloodray-v5.7.0-linux-x86_64.tar.gz"
      sha256 "538e664c11f2a7bddf2cb27293669213bb28bdb62a1a04b3b03476f1d846dda8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.7.0/bloodray-v5.7.0-linux-arm64.tar.gz"
      sha256 "a545ba51c5cebb055291a4f25f5e2547536d782b0046762c7de751ecb563a148"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.7.0", shell_output("#{bin}/bloodray version")
  end
end
