class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.7"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.7/bloodtrap-v0.4.7-linux-x86_64.tar.gz"
      sha256 "544e17db9c8d3b5fc127cc09c39cda71a0df2a001d5403082f8a3db796e844cd"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.7/bloodtrap-v0.4.7-linux-arm64.tar.gz"
      sha256 "5a08c3f814b85d619f1f3387220a9a60d9dc4790b3daab15c23c59610b27c5eb"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
