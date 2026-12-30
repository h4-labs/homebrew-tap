class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.3.0/bloodray-v5.3.0-linux-x86_64.tar.gz"
      sha256 "533d0e64610f43b8277a21db3d78f2760586c112540a2dfd8136d3fa3c0c0fba"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.3.0/bloodray-v5.3.0-linux-arm64.tar.gz"
      sha256 "93c12843e88428af316aa84367c244dd70a22121a0f35a20ecc2962e16a15aaf"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.3.0", shell_output("#{bin}/bloodray version")
  end
end
