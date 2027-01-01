class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric and in-toto Statement v1 attestation in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.13.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.13.0/blood-hunt-v2.13.0-linux-x86_64.tar.gz"
      sha256 "c5087bea1a971a69625a6545efee4cf86174ea5c729332d864c16fdd57830b92"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.13.0/blood-hunt-v2.13.0-linux-arm64.tar.gz"
      sha256 "c48425c2e1c40f7428d501a14223f65ed81968133415d6c5448def74dc962104"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.13.0", shell_output("#{bin}/blood-hunt version")
  end
end
