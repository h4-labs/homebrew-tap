class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.3.0/bloodray-v9.3.0-linux-x86_64.tar.gz"
      sha256 "bd01730772cb8dbe8e0b6aee199da7f043911ba22bbfac564a80ee8e105a129b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.3.0/bloodray-v9.3.0-linux-arm64.tar.gz"
      sha256 "83740edd8135bac4ca120803c6b7d8d2b2ee265e5b4495f63155928c3f04afbd"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "9.2.1", shell_output("#{bin}/bloodray version")
  end
end
