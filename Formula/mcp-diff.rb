class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.2.0/mcp-diff_v0.2.0_darwin_arm64"
      sha256 "2e010fbc679de1edc37d50c8a52ddb023949af221eed2000339f5827b51e48df"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.2.0/mcp-diff_v0.2.0_darwin_amd64"
      sha256 "6063e8e1d2eda5fa4c19480d6a1900bde547ca1df51dce5b5afa5ee88dbab4e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.2.0/mcp-diff_v0.2.0_linux_arm64"
      sha256 "ec01f1191c8a4e6068ab75a479f61b5a72854003d2280ebb1ec5160f0718155e"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.2.0/mcp-diff_v0.2.0_linux_amd64"
      sha256 "6f9ae9e6b3193bf49dfdca6133b4df7839c125f81643398c96589a593102f624"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/mcp-diff version")
  end
end
