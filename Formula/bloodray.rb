class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.5.0/bloodray-v5.5.0-linux-x86_64.tar.gz"
      sha256 "63ca057a634d2458a78ba7e10f776ca8fa3c9496efe7f24c665606b562da5a71"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.5.0/bloodray-v5.5.0-linux-arm64.tar.gz"
      sha256 "aa7366de8b901663aa5701944b0ffcd803fcf06711adabba6a66bdba17eac0af"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.5.0", shell_output("#{bin}/bloodray version")
  end
end
