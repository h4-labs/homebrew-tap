class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.4.1/agentir_v0.4.1_darwin_arm64"
      sha256 "8bc6f89af79668d7301e3f0ead9d9b5ccaffe6dc947a5bf7431bd293e708c8d5"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.4.1/agentir_v0.4.1_darwin_amd64"
      sha256 "b4e90a54112b65bbad0c8ecfa7721530765487474cb99199043f94be8dbaca6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.4.1/agentir_v0.4.1_linux_arm64"
      sha256 "338e0a682a02f03acbbcd29f2c581e7d46c36a4ef1abe857491b557aed1823ea"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.4.1/agentir_v0.4.1_linux_amd64"
      sha256 "90591d007d2dc19afc2d6ce066e4ebd4dc917f5ff0bf193d8d52e9621b9bd6ab"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.4.1", shell_output("#{bin}/agentir version")
  end
end
