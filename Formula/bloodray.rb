class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.7.0/bloodray-v6.7.0-linux-x86_64.tar.gz"
      sha256 "8e46e30d1884656518860fbaae752153d13e994b3cc8e9d971d759018bd400e6"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.7.0/bloodray-v6.7.0-linux-arm64.tar.gz"
      sha256 "a63efdee3d069aa153ba14034fa5de33d9f37ca1eb63740e37a533b2c05340c3"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.7.0", shell_output("#{bin}/bloodray version")
  end
end
