class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.5.0/bloodray-v7.5.0-linux-x86_64.tar.gz"
      sha256 "975b3d3c987023524400419c4f573a54415815fd6a1fd82ef5f7194672fc69d3"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.5.0/bloodray-v7.5.0-linux-arm64.tar.gz"
      sha256 "2dd57b23e266b552e4c1e490bfdfd10e2f3b5d8a7d63f4687f0f4756f3cb54b9"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.5.0", shell_output("#{bin}/bloodray version")
  end
end
