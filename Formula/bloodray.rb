class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.2.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.2.1/bloodray-v9.2.1-linux-x86_64.tar.gz"
      sha256 "9f8416b4b3ea4a599a01c2935e3df4e6056d3bb630d2c3917ccbc48c1c08b319"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.2.1/bloodray-v9.2.1-linux-arm64.tar.gz"
      sha256 "7aae8f0fd0e9434ff66a6415dfe3272e8f60f4112c5213f46bd489b119e7511c"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "9.2.1", shell_output("#{bin}/bloodray version")
  end
end
