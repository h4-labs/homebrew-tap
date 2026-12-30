class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.4.0/bloodray-v4.4.0-linux-x86_64.tar.gz"
      sha256 "27ed6b23f32b63adc90020757add118df2c8b3778a34713e6164769a8dd512cf"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.4.0/bloodray-v4.4.0-linux-arm64.tar.gz"
      sha256 "ca4ff8a149664d272f34f61a5f18fff669a326d492b7c8259dbacd5789910b02"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.4.0", shell_output("#{bin}/bloodray version")
  end
end
