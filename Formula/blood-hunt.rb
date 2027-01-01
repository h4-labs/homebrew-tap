class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and matrix-diff trajectory engine in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.10.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.10.0/blood-hunt-v2.10.0-linux-x86_64.tar.gz"
      sha256 "7767bd0a0c2a26e2fda21c03683e97e31fb8c65edf2ce260e05e57a32d86b5da"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.10.0/blood-hunt-v2.10.0-linux-arm64.tar.gz"
      sha256 "1726ab3d85b33267db9991c1ce3b83ffa59459935103cac28986b0e49bfe9340"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.10.0", shell_output("#{bin}/blood-hunt version")
  end
end
