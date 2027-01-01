class BloodHunt < Formula
  desc "Zero-authority cross-domain DFIR, binary-analysis, AI-agent, and supply-chain correlation studio with 8-domain differential proof fabric in Blood"
  homepage "https://github.com/h4-labs/blood-hunt"
  version "2.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.7.0/blood-hunt-v2.7.0-linux-x86_64.tar.gz"
      sha256 "4ad0529101e8f47cbe840219d8b27a7fe46e784690148ce0c45a57130a062784"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-hunt/releases/download/v2.7.0/blood-hunt-v2.7.0-linux-arm64.tar.gz"
      sha256 "35682153cde8b872d3b5198364a8df0d1e8eb976381dc212a8e2158bccc6ccbe"
    end
  end

  def install
    bin.install "blood-hunt"
  end

  test do
    assert_match "2.7.0", shell_output("#{bin}/blood-hunt version")
  end
end
