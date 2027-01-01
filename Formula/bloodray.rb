class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "8.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v8.1.0/bloodray-v8.1.0-linux-x86_64.tar.gz"
      sha256 "a08e87e7465e743988a50c56d671dec46921a4d383b520d4ffa583fba1b3fc3f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v8.1.0/bloodray-v8.1.0-linux-arm64.tar.gz"
      sha256 "d0b4eebfa67a76247b707ad8d2cdef4571e5c3bae31664491ae7b96bc82d3e15"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "8.0.0", shell_output("#{bin}/bloodray version")
  end
end
