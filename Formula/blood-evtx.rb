class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.7.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.7.0/blood-evtx-v0.7.0-linux-x86_64.tar.gz"
      sha256 "5959870b8f16b78ed607ee0b26abeea2373a06fcf507e58f7fb20a78435495cb"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.7.0/blood-evtx-v0.7.0-linux-arm64.tar.gz"
      sha256 "20c3a2b4e06199c1e9a92d738b1e210c5aa557b30ae30fcee9e5d05c9e6f329b"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/blood-evtx version")
  end
end
