class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.1/agentir_v0.8.1_darwin_arm64"
      sha256 "b18989ae1a0d4e203004dd49744a4aed5593f2d31ff80ef123af6fe10f6e38f3"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.1/agentir_v0.8.1_darwin_amd64"
      sha256 "2c1f11995eb775355e64a2d969ad3292f19dee066f281e21245fad0b922904bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.1/agentir_v0.8.1_linux_arm64"
      sha256 "967effa91fe95f3fcd75d883d9616a5195ffd3940814ff84009b613a978f734d"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.8.1/agentir_v0.8.1_linux_amd64"
      sha256 "f2cf312114dfe3abeaa1ce7789bc990a896e5bd15d86b368fbaebcdf3e01cb63"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.8.1", shell_output("#{bin}/agentir version")
  end
end
