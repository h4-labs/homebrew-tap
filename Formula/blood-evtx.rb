class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.2.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.2.0/blood-evtx-v0.2.0-linux-x86_64.tar.gz"
      sha256 "609797dc35e396fd1ab792c10663985d3b8e982998981e3429e653ac1dba023d"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.2.0/blood-evtx-v0.2.0-linux-arm64.tar.gz"
      sha256 "192ff536fa2bea885c585db90302af0a1f26f50bcebfe7e761b28f312be7734d"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/blood-evtx version")
  end
end
