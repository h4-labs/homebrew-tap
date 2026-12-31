class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.8.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.8.0/blood-evtx-v0.8.0-linux-x86_64.tar.gz"
      sha256 "b741b2dc829c9f618af12e1dbf0466fa90c7598d1ae5d16a0269a3bd8f633999"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.8.0/blood-evtx-v0.8.0-linux-arm64.tar.gz"
      sha256 "88799c4179c99adb2f40b9d19dfa180ac7e20c105f59914a69d427e3d44e87b8"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-evtx version")
  end
end
