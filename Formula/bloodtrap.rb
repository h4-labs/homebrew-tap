class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.2"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.2/bloodtrap-v0.2.2-linux-x86_64.tar.gz"
      sha256 "faf9f01e18ad77e000b5dae62c639c924118cf11aa608fd39bfe08f6b688ce00"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.2/bloodtrap-v0.2.2-linux-arm64.tar.gz"
      sha256 "ee19d7acc9c137e782d205680a0cdcf963166f36c0bf949d97d36b641d071a19"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
