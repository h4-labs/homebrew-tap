class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.0/agentir_v0.5.0_darwin_arm64"
      sha256 "4704ee80393421d2b3e74898029be621015ba1a9b23734fc73d1beb099822322"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.0/agentir_v0.5.0_darwin_amd64"
      sha256 "a9c58d602946b5b436ef993003861a1a050e6d9f66f0bbe4592840bce021dc9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.0/agentir_v0.5.0_linux_arm64"
      sha256 "a25fc042e98ca21514acf0be228072f71c7a32d3e4e9d85cbf2cde9be328cc07"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.5.0/agentir_v0.5.0_linux_amd64"
      sha256 "468937efe587260047cf993379f1d298b913dfe69d84001f9705230ccad9a5b7"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/agentir version")
  end
end
