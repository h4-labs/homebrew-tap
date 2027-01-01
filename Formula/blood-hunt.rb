class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and matrix-diff trajectory engine in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.8.0/blood-hunt-v2.8.0-linux-x86_64.tar.gz"
      sha256 "deaf1cef6b740cdf06898b5757f40fa1a1fe9f7aa10b4fa3acfe966f286edaf9"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.8.0/blood-hunt-v2.8.0-linux-arm64.tar.gz"
      sha256 "d858caa433b612bff1be68087a8af2a6ad12cf9f5fba8dbcecb08fc17290c90d"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.8.0", shell_output("#{bin}/blood-hunt version")
  end
end
