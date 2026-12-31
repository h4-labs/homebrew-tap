class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "6.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.9.0/bloodray-v6.9.0-linux-x86_64.tar.gz"
      sha256 "ca1bb3376b35a84c01ba0d9b39d67f9f94eb9d0ea47405c6abfb577a5063caf3"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v6.9.0/bloodray-v6.9.0-linux-arm64.tar.gz"
      sha256 "f1b0358875858e19db4952c947281113f3d398e7ccccd99c1c57303cf8a57286"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "6.9.0", shell_output("#{bin}/bloodray version")
  end
end
