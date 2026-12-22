class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.0/mcp-diff_v0.3.0_darwin_arm64"
      sha256 "752b27f72f242e650e4b068e743a61fe6613607bb6b76e90562564ef01b9c429"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.0/mcp-diff_v0.3.0_darwin_amd64"
      sha256 "b0fb4298859531edf058e8e7d92aa87ff2c0da92ef7e11f733e4b1917c43d4b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.0/mcp-diff_v0.3.0_linux_arm64"
      sha256 "fd5ec9ab61b003226836b0c02383a278237099fee14bfed57d040e4659c41369"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.0/mcp-diff_v0.3.0_linux_amd64"
      sha256 "0e0bb4fba4e540d3d19c3ab39a3f730b4ef23708acf439e09ec9092fb94bf444"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/mcp-diff version")
  end
end
