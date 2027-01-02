class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.2.5"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.5/bloodtrap-v0.2.5-linux-x86_64.tar.gz"
      sha256 "b1784c574c7a7d0afde34dabfef36b7ac7c093ddf4adc612fe09870a47e83279"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.2.5/bloodtrap-v0.2.5-linux-arm64.tar.gz"
      sha256 "df33b52168d6e6a12d6877798b68e96306659619ea40aa88a40904ed7f2db04e"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
