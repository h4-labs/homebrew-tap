class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 5-domain differential proof fabric in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.4.0/blood-hunt-v2.4.0-linux-x86_64.tar.gz"
      sha256 "67e07ff57e8c4b50f5b5ef4a995dc4d1b0eaddb587a719232ff16deb779ab48c"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.4.0/blood-hunt-v2.4.0-linux-arm64.tar.gz"
      sha256 "6676b59e1f6d0ce3a95e78cfe96c54f432ac75d14b5b38f37c916f60c9c648a2"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.4.0", shell_output("#{bin}/blood-hunt version")
  end
end
