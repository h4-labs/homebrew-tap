class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.3.0/blood-evtx-v0.3.0-linux-x86_64.tar.gz"
      sha256 "bdeb4ca49e75db492abf0a3a4c69976274b0795f3619edd66317f83f469aba4a"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.3.0/blood-evtx-v0.3.0-linux-arm64.tar.gz"
      sha256 "1f37fe0f5bbf2c7d4b3b47f0c468208d88a26272a7d0944a32983ffea898aa79"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/blood-evtx version")
  end
end
