class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric, bloodtrap soundness integration, and in-toto Statement v1 attestation in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.15.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.15.1/blood-hunt-v2.15.1-linux-x86_64.tar.gz"
      sha256 "282318706e4bbf8b3a30d30ecff2c472a3309f824404e305fb82567c1dd3729e"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.15.1/blood-hunt-v2.15.1-linux-arm64.tar.gz"
      sha256 "16e60266bd6bceadc283c654f98632631a4fd51056cd5ef79bf170708eae88f0"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-hunt version")
  end
end
