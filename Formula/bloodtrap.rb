class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.6"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.6/bloodtrap-v0.4.6-linux-x86_64.tar.gz"
      sha256 "d485ed228f46224f023e802e9ae8d5da316718b67e6986533225ce8207c9a42d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.6/bloodtrap-v0.4.6-linux-arm64.tar.gz"
      sha256 "951003109af18f26c6e8b015ecf11fe384720b33dcdd36834e5099c08d3cd392"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
