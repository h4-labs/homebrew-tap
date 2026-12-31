class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.9.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.9.0/blood-evtx-v0.9.0-linux-x86_64.tar.gz"
      sha256 "8bd5b8917c817f33f12b6ccc391ae944b31a4017d2158f02d3b476e3ad38db03"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.9.0/blood-evtx-v0.9.0-linux-arm64.tar.gz"
      sha256 "10b7874752fcd9cb20201c744631f196d3e75a5bac46f6390190587f43061193"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-evtx version")
  end
end
