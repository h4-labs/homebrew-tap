class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, temporal diff engine, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.15.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.15.0/blood-evtx-v0.15.0-linux-x86_64.tar.gz"
      sha256 "27c22665692257bc0eca33b20bec353c5dd058fe7d0ebfa3e1daa5e5f68a9b33"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.15.0/blood-evtx-v0.15.0-linux-arm64.tar.gz"
      sha256 "eb5ab74d05a737b7f00c6dc19f5cedda50a6b2843c00cd2c399c396c13cacb2f"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-evtx version")
  end
end
