class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.2/agentir_v0.6.2_darwin_arm64"
      sha256 "b5545a9cb833835f7592113be36b3f3c3d32edaf7c3dbc7afef962073fbd7584"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.2/agentir_v0.6.2_darwin_amd64"
      sha256 "225177e4ffc7c20658e5459d95159abf648c193adb01e82280ff8f5eb73c5890"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.2/agentir_v0.6.2_linux_arm64"
      sha256 "a2ea0dc5267488861c106a0dcfc8e99da460cad58cd22fdb4de903d8ec903fa7"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.2/agentir_v0.6.2_linux_amd64"
      sha256 "a6eca25ab95b8a08b91cf37ff8a2e91f8af223447b44d1f5d047c52675e12754"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.6.2", shell_output("#{bin}/agentir version")
  end
end
