class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "4.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.7.0/bloodray-v4.7.0-linux-x86_64.tar.gz"
      sha256 "23ae58ede982b64a9d57add646d70fa7729ed9d0e8f623a8e32f32308e07518f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v4.7.0/bloodray-v4.7.0-linux-arm64.tar.gz"
      sha256 "ac01c039e29d704e92ce67c655d08797e3e49655c98e8e7c75c179a34430aacc"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "4.7.0", shell_output("#{bin}/bloodray version")
  end
end
