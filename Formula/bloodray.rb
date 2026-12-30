class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.8.0/bloodray-v5.8.0-linux-x86_64.tar.gz"
      sha256 "814699001d39dd604b7c450750482c4be78da3d6d8ad1ba1cdea0e409ab50041"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.8.0/bloodray-v5.8.0-linux-arm64.tar.gz"
      sha256 "a8defe4ab000ba3498cd00f06f7bf2cb4cd20b35029adc958fd2a86e0cbfad17"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.8.0", shell_output("#{bin}/bloodray version")
  end
end
