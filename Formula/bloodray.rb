class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.4.0/bloodray-v7.4.0-linux-x86_64.tar.gz"
      sha256 "a691ed1758845410cf5282e93882c5ccf96a63f1f9245030c3a1b9c7f2efac68"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.4.0/bloodray-v7.4.0-linux-arm64.tar.gz"
      sha256 "548de02dad9f84bbd133fad5c8dbb4d0c71de46b6972d7e06405b009ebdbd32b"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.4.0", shell_output("#{bin}/bloodray version")
  end
end
