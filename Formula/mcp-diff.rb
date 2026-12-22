class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.1.0/mcp-diff_v0.1.0_darwin_arm64"
      sha256 "c78508e6265de506df710e21b181257202775551010b041047710acc8f39b6f7"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.1.0/mcp-diff_v0.1.0_darwin_amd64"
      sha256 "65ddefc08dcccab90d4ef1c49708c4255e33b6a1b5bad3f8076dc5f021aba3a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.1.0/mcp-diff_v0.1.0_linux_arm64"
      sha256 "7d62424e045a9ad428fcc846b9f8f9964a29ee5afa2d24d3614a0161de6ecbd9"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.1.0/mcp-diff_v0.1.0_linux_amd64"
      sha256 "898fb1772d656a546ccf3503cf1869c809ea0f233e8d1cf0ed9f2709d6769c8d"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/mcp-diff version")
  end
end
