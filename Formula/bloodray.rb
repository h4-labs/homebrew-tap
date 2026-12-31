class Bloodray < Formula
  desc "Zero-authority offline reverse-engineering workbench, triple-ISA emulator, and structured decompiler in pure Blood"
  homepage "https://github.com/h4-labs/bloodray"
  version "7.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.3.0/bloodray-v7.3.0-linux-x86_64.tar.gz"
      sha256 "b12d4d24db7d55bbaed5c628c83516c7ceb0432f5dee536556176fe8d5601d49"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodray/releases/download/v7.3.0/bloodray-v7.3.0-linux-arm64.tar.gz"
      sha256 "f19ae19faa15a0914ce008746383eac0365702c79c4a538f5a2dffd8639160d8"
    end
  end

  def install
    bin.install "bloodray"
  end

  test do
    assert_match "7.3.0", shell_output("#{bin}/bloodray version")
  end
end
