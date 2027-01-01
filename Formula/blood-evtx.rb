class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.10.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.10.1/blood-evtx-v0.10.1-linux-x86_64.tar.gz"
      sha256 "929be1281a9f536487730a2cad59351dbf0e62381a90dfe5fdbc0cb2ce4daccb"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.10.1/blood-evtx-v0.10.1-linux-arm64.tar.gz"
      sha256 "aaca55b941372ce5e7c5590b4de1c47ed00953eeef81a611c4ef4ccc50592398"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/blood-evtx version")
  end
end
