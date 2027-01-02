class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.4"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.4/bloodtrap-v0.2.4-linux-x86_64.tar.gz"
      sha256 "d31a94f1fac82cb8d7d62e85ae1658a8c1a6a0a51344595efbf769f198c98177"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.4/bloodtrap-v0.2.4-linux-arm64.tar.gz"
      sha256 "34b5598ec962aa599a11a227c58e0fb4cb63ab70147bac14a5b2f3b3a4efc293"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
