class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.0.0/bloodray-v5.0.0-linux-x86_64.tar.gz"
      sha256 "ce11cb3067283c9b1e036cbd143605fcea683282672f94d8c0f212964a44c7cd"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.0.0/bloodray-v5.0.0-linux-arm64.tar.gz"
      sha256 "328a9d745fdc6c94197267319fa36b46ce181fae0c9973c29a493551a11c5bde"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.0.0", shell_output("#{bin}/bloodray version")
  end
end
