class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.7.0/bloodray-v7.7.0-linux-x86_64.tar.gz"
      sha256 "d58166d120a07def4430ac1e3d74678d759281048ecbda3134558f906bcf6230"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.7.0/bloodray-v7.7.0-linux-arm64.tar.gz"
      sha256 "24ee5f1fa9d7311f2a387a78e3f5ec045758e504b3aa4602480b70a7cee7d209"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.6.0", shell_output("#{bin}/bloodray version")
  end
end
