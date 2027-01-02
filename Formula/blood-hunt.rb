class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and in-toto Statement v1 attestation in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.14.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.14.0/blood-hunt-v2.14.0-linux-x86_64.tar.gz"
      sha256 "23e8f052e5e625abf59fe80e8e051ab5d6242f2d5f7233928d2c4480ad37dc13"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.14.0/blood-hunt-v2.14.0-linux-arm64.tar.gz"
      sha256 "d6ba355288b956f568269ebf743a66e8456bba6fe3c53186e0ef9bfb4396d8d0"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-hunt version")
  end
end
