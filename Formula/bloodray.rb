class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.8.0/bloodray-v6.8.0-linux-x86_64.tar.gz"
      sha256 "cabbf5139adb95c91470c528a196a031f0e094a8c539dfdd0f9980b27e05485a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.8.0/bloodray-v6.8.0-linux-arm64.tar.gz"
      sha256 "ed9adcdbbe596efaaea9f9e7f58edecd408886279ee7f5555ce8a555b7f4d59b"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.8.0", shell_output("#{bin}/bloodray version")
  end
end
