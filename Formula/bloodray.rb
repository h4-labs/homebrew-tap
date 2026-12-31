class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.3.0/bloodray-v6.3.0-linux-x86_64.tar.gz"
      sha256 "bb99c3678970b200eda756a201cae275c9c8ba444ec47f6a60d667f6f6cec398"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.3.0/bloodray-v6.3.0-linux-arm64.tar.gz"
      sha256 "3a529e134409a0a45e31acb8b3300a90cc5130c5ea34dfcf9d44a146e59a6083"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.3.0", shell_output("#{bin}/bloodray version")
  end
end
