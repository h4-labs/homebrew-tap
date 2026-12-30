class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.0.0/bloodray-v6.0.0-linux-x86_64.tar.gz"
      sha256 "0e94d5e6cb04c107dd7f4aad1dc1261759c8a815e6f9ddf244b60618bd0ae944"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.0.0/bloodray-v6.0.0-linux-arm64.tar.gz"
      sha256 "c1d7343daf96f63ed9d17567760cc7f3c46092069996cf4f4c69b9e61f7c6a68"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.0.0", shell_output("#{bin}/bloodray version")
  end
end
