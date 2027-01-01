class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 5-domain differential proof fabric in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.6.0/blood-hunt-v2.6.0-linux-x86_64.tar.gz"
      sha256 "fa7a9f8ecc913530d7ceccd98cad91653d7b3e6e35b3771e39876238f8a51e71"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.6.0/blood-hunt-v2.6.0-linux-arm64.tar.gz"
      sha256 "0664ed95c863fd64b424643aaca1d4d4a86ef45badab714a565f189f6f31959e"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.5.0", shell_output("#{bin}/blood-hunt version")
  end
end
