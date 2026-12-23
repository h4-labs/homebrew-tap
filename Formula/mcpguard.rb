class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.2/mcpguard_v0.4.2_darwin_arm64"
      sha256 "9d7ab2dea0ded1df70db19a6a6a6879c60bdf0fedb0575fb259c8021918a2ba0"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.2/mcpguard_v0.4.2_darwin_amd64"
      sha256 "15089a1c2d21e9fb020f2a2122fb8a039ea5943c47612b250d6a566644d921bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.2/mcpguard_v0.4.2_linux_arm64"
      sha256 "b5ede5de4cc819e56f2d121458488b0072490377ae7be0b9f9e7f34b8a472b5d"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.2/mcpguard_v0.4.2_linux_amd64"
      sha256 "e77b4a19151e4a15cc562625cdf0c7bcac0ca3c72d157772647bef76a6ef88e9"
    end
  end

  def install
    bin_name = Dir["mcpguard_*"].first
    bin.install bin_name => "mcpguard"
  end

  test do
    assert_match "0.4.2", shell_output("#{bin}/mcpguard version")
  end
end
