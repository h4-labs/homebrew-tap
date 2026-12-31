class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.9.1"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.9.1/blood-evtx-v0.9.1-linux-x86_64.tar.gz"
      sha256 "45b977b2152e8c6f2494435d399202630fac7b6d80af53afc963b6a9b4236cde"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.9.1/blood-evtx-v0.9.1-linux-arm64.tar.gz"
      sha256 "6c5f56cb69d5c050e1fa2a039fa32472e463d57ee0549615fb159da8832784cf"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/blood-evtx version")
  end
end
