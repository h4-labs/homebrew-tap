class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.1.0/blood-evtx-v0.1.0-linux-x86_64.tar.gz"
      sha256 "d88da4b86afac679bb78ca134fd7a5b5bdc406db46947166758951877b5b70ea"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.1.0/blood-evtx-v0.1.0-linux-arm64.tar.gz"
      sha256 "9621474ffff324ab862480c238c8112e6467151604a80d06bfadb815a9255039"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/blood-evtx version")
  end
end
