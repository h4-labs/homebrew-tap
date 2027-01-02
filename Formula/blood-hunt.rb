class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric, bloodtrap soundness integration, and in-toto Statement v1 attestation in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.15.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.15.0/blood-hunt-v2.15.0-linux-x86_64.tar.gz"
      sha256 "4f0fcd186c34a68d5d9b6f38dc1c07e5af056e6552b1cf9083152868417bb8ad"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.15.0/blood-hunt-v2.15.0-linux-arm64.tar.gz"
      sha256 "3b7680ba04d19de133a013a1ab053b6711766b9f750373825ca9a72d63458060"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-hunt version")
  end
end
