class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.5.0/bloodray-v4.5.0-linux-x86_64.tar.gz"
      sha256 "356eb5a311a33524131268369e0eb8b7ac904d84c0e488968a4eb61fec42c5e0"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.5.0/bloodray-v4.5.0-linux-arm64.tar.gz"
      sha256 "ce486b4919dc02e8c2d54b18bafeac1f434049b99366c9ded1d93a1037d9a4c5"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.5.0", shell_output("#{bin}/bloodray version")
  end
end
