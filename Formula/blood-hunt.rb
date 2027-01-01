class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio in pure Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.2.0/blood-hunt-v2.2.0-linux-x86_64.tar.gz"
      sha256 "0adca6c321c0a3410036231615d1fb2a74ab6e3c51b5b159b091b75876d3174e"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.2.0/blood-hunt-v2.2.0-linux-arm64.tar.gz"
      sha256 "09ea2e10662d1fcfcd6f034d2281421e83f67a9e8951c3c1536259ad80ae59cc"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.2.0", shell_output("#{bin}/blood-hunt version")
  end
end
