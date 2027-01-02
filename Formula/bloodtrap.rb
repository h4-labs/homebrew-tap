class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.3"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.3/bloodtrap-v0.4.3-linux-x86_64.tar.gz"
      sha256 "415eccba2328adb87a054c4baca4899ea709f39a5f72d11ca7e5be772cf343a6"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.3/bloodtrap-v0.4.3-linux-arm64.tar.gz"
      sha256 "68c40289a7e1c4de540db543a27f4f429512cdbf43aa3490b7d159d55d23e73d"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
