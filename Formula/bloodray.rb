class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.4.0/bloodray-v9.4.0-linux-x86_64.tar.gz"
      sha256 "d3a8a704cac8e11a2bcbf96030f6e85e3cb60d312080961a17dc2112e2cbebee"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.4.0/bloodray-v9.4.0-linux-arm64.tar.gz"
      sha256 "1a8b41cf9f4bf60fee7fef6e590a9a8bd11fdc4f19a40e874e918dd09ed42f14"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodray version")
  end
end
