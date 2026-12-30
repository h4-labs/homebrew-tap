class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.6.0/bloodray-v5.6.0-linux-x86_64.tar.gz"
      sha256 "279834a8fce1318e7fc4238deaad2d7cec8f828340941dd1932baf87e84a3b35"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.6.0/bloodray-v5.6.0-linux-arm64.tar.gz"
      sha256 "69cab8751a1a64e75b745e841b151263a1e82f5611fe29e5e85d54afa5b8d2f8"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.6.0", shell_output("#{bin}/bloodray version")
  end
end
