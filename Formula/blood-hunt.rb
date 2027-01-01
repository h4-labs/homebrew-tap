class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and source-bound matrix attestation in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.12.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.12.0/blood-hunt-v2.12.0-linux-x86_64.tar.gz"
      sha256 "4b12209cb6d56f2ba0240fff6df892d79c43a9353af9b4aa29a0f32ff5aaf597"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.12.0/blood-hunt-v2.12.0-linux-arm64.tar.gz"
      sha256 "3cbf8dac0b0747869f331a6ddd55ef6008339c5ac7e23efd7d52e731018e80ce"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.12.0", shell_output("#{bin}/blood-hunt version")
  end
end
