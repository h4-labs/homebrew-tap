class BloodEvtx < Formula
  desc "Zero-authority Windows EVTX parser, slack carver, tamper detector, process-tree reconstructor, Sigma v2 matcher, and MCP server in Blood"
  homepage "https://github.com/h4-labs/blood-evtx"
  version "0.12.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.12.0/blood-evtx-v0.12.0-linux-x86_64.tar.gz"
      sha256 "e462f5361d5fbcf9f62c2f49998df99ea4404a5187f76373a2ca4385a1bb8592"
    elsif Hardware::CPU.arm?
      url "https://github.com/h4-labs/blood-evtx/releases/download/v0.12.0/blood-evtx-v0.12.0-linux-arm64.tar.gz"
      sha256 "a614ff2370ee233fb4e8eb277428775c89e17d781805db5df7cb78ac577fd309"
    end
  end

  def install
    bin.install "blood-evtx"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/blood-evtx version")
  end
end
