class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.1/bloodtrap-v0.2.1-linux-x86_64.tar.gz"
      sha256 "729173c9d5a9a3ee89d7dabec78cb689c5b90410741b0a987158b1957703581c"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.1/bloodtrap-v0.2.1-linux-arm64.tar.gz"
      sha256 "f80c7a2e9172074731d686f7b7726b276084ab6225cf901df3ebe1d1f2a555cb"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
