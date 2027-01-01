class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and matrix-diff trajectory engine in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.9.0/blood-hunt-v2.9.0-linux-x86_64.tar.gz"
      sha256 "d3e40ed2f49651d584f80061db5da16b6ba53f56e2907a38669c21f103dd68b7"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.9.0/blood-hunt-v2.9.0-linux-arm64.tar.gz"
      sha256 "8172ec42e87e0f03e54269dbcc25d8d5483e2a4ad4f89a6ef47272be9ce6bf3c"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.8.0", shell_output("#{bin}/blood-hunt version")
  end
end
