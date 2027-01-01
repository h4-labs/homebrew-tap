class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and matrix-diff trajectory engine in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.11.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.11.0/blood-hunt-v2.11.0-linux-x86_64.tar.gz"
      sha256 "a7242f2ff53914bc52d20111a676492a749b655768f84359ccd05eda2de50e68"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.11.0/blood-hunt-v2.11.0-linux-arm64.tar.gz"
      sha256 "0d50dd51e1c916b231dcb944a4d9cc72e63fda6f49e3ebf0818353bd6ac6c9d5"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.11.0", shell_output("#{bin}/blood-hunt version")
  end
end
