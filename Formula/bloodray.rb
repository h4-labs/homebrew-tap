class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.5.0/bloodray-v6.5.0-linux-x86_64.tar.gz"
      sha256 "b33921fdc9789bef29752ba17845f1aece6c69af2eb501f20c1f11fc036adc6d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.5.0/bloodray-v6.5.0-linux-arm64.tar.gz"
      sha256 "e1664689e2d91f646561241c9d1daf6b92127bb737a297731a00d1bda75cfbba"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.5.0", shell_output("#{bin}/bloodray version")
  end
end
