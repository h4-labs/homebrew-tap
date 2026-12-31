class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.6.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.6.0/blood-evtx-v0.6.0-linux-x86_64.tar.gz"
      sha256 "0b14000efa3e9891e94c0d3c8278982d8f3df6a585e3752c01103b393ba71260"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.6.0/blood-evtx-v0.6.0-linux-arm64.tar.gz"
      sha256 "71299cf66c405926ad17f5e2965aac2ac2f60021d0ac3bbfd91591851e497db8"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/blood-evtx version")
  end
end
