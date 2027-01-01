class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.11.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.11.0/blood-evtx-v0.11.0-linux-x86_64.tar.gz"
      sha256 "212761a794ba04286e89f815f5b8eda42a6266f8184e7dbaacdf90e0e418f9f5"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.11.0/blood-evtx-v0.11.0-linux-arm64.tar.gz"
      sha256 "dc72144218731a72d97d508ca33dc914f38201305fbed75d83b3b13ce4b38fc4"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/blood-evtx version")
  end
end
