class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "9.4.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.4.1/bloodray-v9.4.1-linux-x86_64.tar.gz"
      sha256 "0cca0e7cef8a59fb741cfc779ed117ac1e9a42d73a9c79deab1ac964c7506ce1"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v9.4.1/bloodray-v9.4.1-linux-arm64.tar.gz"
      sha256 "5eb3bb2c694e71280e87bc33da0ffbe9e1117403c2254dd0447f2d1472ed961e"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodray version")
  end
end
