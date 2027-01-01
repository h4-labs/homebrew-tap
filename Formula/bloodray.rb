class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.0.0/bloodray-v9.0.0-linux-x86_64.tar.gz"
      sha256 "35134e968fe6be3b388bfcc99b3c89664c21606039a1b12cff6840ced2ee49a3"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.0.0/bloodray-v9.0.0-linux-arm64.tar.gz"
      sha256 "e0fe1909d09571b275d4e444eeb78c4c7e27d7bd347b4534fa1f348a1ba00fbb"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "9.0.0", shell_output("#{bin}/bloodray version")
  end
end
