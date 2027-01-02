class Bloodtrap < Formula
  desc "Zero-authority pure-Blood static analyzer for runtime-trap, allocation-DoS, and parser-soundness defects"
  homepage "https://github.com/h4-labs/bloodtrap"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.5.0/bloodtrap-v0.5.0-linux-x86_64.tar.gz"
      sha256 "59d6c98d26b1c6b68917ebc51046d516c6d2ade527e931a137717010b53e81b4"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/bloodtrap/releases/download/v0.5.0/bloodtrap-v0.5.0-linux-arm64.tar.gz"
      sha256 "458d9ecf1f50f6e634e497f42615e69d3aff29a1b3ea1d4e2c53ff2a6565eed8"
    end
  end

  def install
    bin.install "bloodtrap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtrap --version")
  end
end
