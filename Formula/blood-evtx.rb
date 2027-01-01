class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.10.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.10.0/blood-evtx-v0.10.0-linux-x86_64.tar.gz"
      sha256 "ced29a5269a74ef93d79b2fc3651eeccda703d5e5dec627ebd3f2eda31060e4b"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.10.0/blood-evtx-v0.10.0-linux-arm64.tar.gz"
      sha256 "04424c523764714cb217d685648562f2e20cfc3c2635ff64eccf02bfad31d958"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/blood-evtx version")
  end
end
