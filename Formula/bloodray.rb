class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.4.0/bloodray-v5.4.0-linux-x86_64.tar.gz"
      sha256 "238cda234b3a86a4bc4ae44eae0d303709e09062cab95cec85b0345228088645"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.4.0/bloodray-v5.4.0-linux-arm64.tar.gz"
      sha256 "6765d7620aadfd6fd9cb19e05e5a02b3de14c23f68255b3a2d2852188279914c"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.4.0", shell_output("#{bin}/bloodray version")
  end
end
