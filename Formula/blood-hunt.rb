class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 5-domain differential proof fabric in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.3.0/blood-hunt-v2.3.0-linux-x86_64.tar.gz"
      sha256 "996d0e0cad9befd1e0cf71584230ac6086eaf868c3a56727607e48154981393d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.3.0/blood-hunt-v2.3.0-linux-arm64.tar.gz"
      sha256 "ffc3aa8dcf0aee6abd8452724a55a77a343e29f5148fb9dba1cb830766eca432"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.3.0", shell_output("#{bin}/blood-hunt version")
  end
end
