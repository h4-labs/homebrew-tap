class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.13.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.13.0/blood-evtx-v0.13.0-linux-x86_64.tar.gz"
      sha256 "11b7e137f18a6c4fe5f5259955f4e6e3333d92018811db00b2c73b20601447d8"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.13.0/blood-evtx-v0.13.0-linux-arm64.tar.gz"
      sha256 "46835c9c0f733f43ccec26b8a0cccd68d3c66e3a74fa2a28e84405e7b7dc9ad9"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/blood-evtx version")
  end
end
