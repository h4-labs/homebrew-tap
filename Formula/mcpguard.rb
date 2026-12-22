class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.1/mcpguard_v0.4.1_darwin_arm64"
      sha256 "1276bff98f7079e7489ad8b5f1c000937d551cba01ab575f26d05aa1cb56c248"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.1/mcpguard_v0.4.1_darwin_amd64"
      sha256 "0f3c7dfb81eb39d7bd0ef1f9a5c765082f08c42299e7fed300835f1b7489a3d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.1/mcpguard_v0.4.1_linux_arm64"
      sha256 "b1d21b2fc93880283899fb052b29463eac026baa34737af6c8ea8e87dbb8133d"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.1/mcpguard_v0.4.1_linux_amd64"
      sha256 "67d6e855a450ce0cc3e66b223fe7cd874c1ce105a98b798b36b0161878fcef71"
    end
  end

  def install
    bin_name = Dir["mcpguard_*"].first
    bin.install bin_name => "mcpguard"
  end

  test do
    assert_match "0.4.1", shell_output("#{bin}/mcpguard version")
  end
end
