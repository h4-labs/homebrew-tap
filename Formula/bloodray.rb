class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "5.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.9.0/bloodray-v5.9.0-linux-x86_64.tar.gz"
      sha256 "19e7ae68bf5236cf9d838048f13f01c8e666cdbe437785e03caa904e336b487f"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v5.9.0/bloodray-v5.9.0-linux-arm64.tar.gz"
      sha256 "92dad07d0d82e57a60d99dd4524e87e4830e33fac40f6fad1f771c962f62189a"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "5.9.0", shell_output("#{bin}/bloodray version")
  end
end
