class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.4.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.4.0/blood-evtx-v0.4.0-linux-x86_64.tar.gz"
      sha256 "346095384d0654dec7079786e9635c4fe0547b7820d85e84082f22c497b66cbe"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.4.0/blood-evtx-v0.4.0-linux-arm64.tar.gz"
      sha256 "119861d6fa70b53b7307b57affc38a98fba23723afb748a9bfafc7f246f8b962"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/blood-evtx version")
  end
end
