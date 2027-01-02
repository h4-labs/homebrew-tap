class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.4.4"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.4/bloodtrap-v0.4.3-linux-x86_64.tar.gz"
      sha256 "5ef7cd4b42c81cccf487a7458cf90628f38693a3694d625a6e0b0afecc7d7ce8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.4.4/bloodtrap-v0.4.3-linux-arm64.tar.gz"
      sha256 "33a417c0fbf72a32cf6c761c06ebb26be571a2f9ffc453f731a4e4edf34ee515"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
