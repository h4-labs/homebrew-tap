class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.1/agentir_v0.6.1_darwin_arm64"
      sha256 "9319323a4adc530ca9b28d5050b67f0ad01c80573e4ff33e147f9d47aba03982"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.1/agentir_v0.6.1_darwin_amd64"
      sha256 "99cc5f146d8b21c5a31653225d6013873b35ac862e5aac1998340654bdb77b95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.1/agentir_v0.6.1_linux_arm64"
      sha256 "cd0edab17274cee5fd58b83ba5ce20f9f80caa15d108917ba8ea8b316b99874d"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.6.1/agentir_v0.6.1_linux_amd64"
      sha256 "66304007952cbf34b4383a370c82fc2c36100e108608ca0c95e05306d867c8d6"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/agentir version")
  end
end
