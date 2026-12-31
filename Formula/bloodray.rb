class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.0.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.0.0/bloodray-v7.0.0-linux-x86_64.tar.gz"
      sha256 "679bc21c9b43148ef1b276995806c768c4a60c88aed06677b8612a015806702f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.0.0/bloodray-v7.0.0-linux-arm64.tar.gz"
      sha256 "bdee7bfbd7079e1167913ee8600ccc1cf947f053250cd2b49861cf5b356fbf0f"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.0.0", shell_output("#{bin}/bloodray version")
  end
end
