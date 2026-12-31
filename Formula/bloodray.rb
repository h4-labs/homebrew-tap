class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.2.0/bloodray-v7.2.0-linux-x86_64.tar.gz"
      sha256 "444662e8fd6b0ed595560c2e5e49ffc4683d75bbfee98d3768920110e79264a5"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.2.0/bloodray-v7.2.0-linux-arm64.tar.gz"
      sha256 "4455e0fc06754811b32e41c5cdf7f94529c504c7e1bb7826724142fd9defcaaf"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.2.0", shell_output("#{bin}/bloodray version")
  end
end
