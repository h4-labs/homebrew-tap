class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 5-domain differential proof fabric in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.5.0/blood-hunt-v2.5.0-linux-x86_64.tar.gz"
      sha256 "0e28b86618a90f9aac5bdcd9e7e75d70d48eb21fa1f2fe2d6a47e6ffefaded6b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.5.0/blood-hunt-v2.5.0-linux-arm64.tar.gz"
      sha256 "c9e38da33836eded6551f1cb7f31d5b82a1c529fa083ae970f74ab5b623bebb0"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.5.0", shell_output("#{bin}/blood-hunt version")
  end
end
