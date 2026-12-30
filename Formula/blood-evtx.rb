class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.5.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.5.0/blood-evtx-v0.5.0-linux-x86_64.tar.gz"
      sha256 "fabf07387a9c35d6af882ab64c9a6aa1b38e9a5e6200a17095ee07c5575e4f7d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.5.0/blood-evtx-v0.5.0-linux-arm64.tar.gz"
      sha256 "e1c8a261450a10cd38b445cbe2c987eee4d2c49bff1d313203c15a7410d7b875"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/blood-evtx version")
  end
end
