class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.1.0/bloodray-v6.1.0-linux-x86_64.tar.gz"
      sha256 "28aa1e748291c24cb7657d606dc1143250af4ad40465d99f5af9d0fdd24ee483"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.1.0/bloodray-v6.1.0-linux-arm64.tar.gz"
      sha256 "f28666608ea0cde39222c8115623e273feb274ce4938358c23dd07fd8af82f00"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.1.0", shell_output("#{bin}/bloodray version")
  end
end
