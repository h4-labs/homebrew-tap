class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.1.0/bloodray-v9.1.0-linux-x86_64.tar.gz"
      sha256 "140925d1c114574ca9b20433f5029a235aabf220dccff30e26f3773a1b366179"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.1.0/bloodray-v9.1.0-linux-arm64.tar.gz"
      sha256 "c9c5aff9162771368dbdfbf5a3ecc5ce91d6cb24f5d8743167993861ac2d6476"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "9.1.0", shell_output("#{bin}/bloodray version")
  end
end
