class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.3.0/bloodray-v4.3.0-linux-x86_64.tar.gz"
      sha256 "0c5d07c9ed84707e6b12d7506a0b77d9b14a45ba919fe13a2347fda40bc5aa1c"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.3.0/bloodray-v4.3.0-linux-arm64.tar.gz"
      sha256 "1ac38d0ae7ad0813f7eb7bd13a131f70db8be2322671755ffcb8b67015d7b750"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.3.0", shell_output("#{bin}/bloodray version")
  end
end
