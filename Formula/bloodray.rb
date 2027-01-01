class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.2.0/bloodray-v9.2.0-linux-x86_64.tar.gz"
      sha256 "c0436e96245efee913a8e88b8c2573029e32d6c99ff4f779024179730611c16a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.2.0/bloodray-v9.2.0-linux-arm64.tar.gz"
      sha256 "7d5dda69fd6155cf8d55310affe10bd52baaa62fd15ab40fa130553cd2f9be39"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "9.2.0", shell_output("#{bin}/bloodray version")
  end
end
