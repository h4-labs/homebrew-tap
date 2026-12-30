class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.6.0/bloodray-v4.6.0-linux-x86_64.tar.gz"
      sha256 "f0eb5c7f0ccb80056f513b22a18e322e629d884833409b0747e8769ed78d18c4"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.6.0/bloodray-v4.6.0-linux-arm64.tar.gz"
      sha256 "3aeb1bebd1a5945a431366afd48d1bae38c2a6918b204778e07c4c4be3c6620b"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.5.0", shell_output("#{bin}/bloodray version")
  end
end
