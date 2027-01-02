class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.5"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.5/bloodtrap-v0.4.5-linux-x86_64.tar.gz"
      sha256 "b59b36248173a3c189ae72e5d62335e08f3088d3113775dbbf3889639a8dec92"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.5/bloodtrap-v0.4.5-linux-arm64.tar.gz"
      sha256 "306eec94ba104e2808ae6588ab1fa5fbfe2ea0eac86dd08bff89a995e33e1618"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
