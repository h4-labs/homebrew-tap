class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.14.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.14.0/blood-evtx-v0.14.0-linux-x86_64.tar.gz"
      sha256 "78b51b0e433d66c420a99223db93eea791880a5f12f490ef3c40f44bf6aab56c"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.14.0/blood-evtx-v0.14.0-linux-arm64.tar.gz"
      sha256 "ef39a1ad4066129458a14eed7cd1fbea2b0a1c52a7c411098487d299a5f7130e"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/blood-evtx version")
  end
end
