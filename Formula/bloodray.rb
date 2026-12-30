class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.8.0/bloodray-v4.8.0-linux-x86_64.tar.gz"
      sha256 "d5aa3136038f1cd1b222ced74bb1f473ad37f0358a497b0ed1433b01dfd5c3e9"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.8.0/bloodray-v4.8.0-linux-arm64.tar.gz"
      sha256 "5aaf46cfe7e721c9e72f37ca9451f75cf7a34765e6a739b876e2a6776e7de98c"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.8.0", shell_output("#{bin}/bloodray version")
  end
end
