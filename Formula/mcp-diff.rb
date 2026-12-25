class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.4.0/mcp-diff_v0.4.0_darwin_arm64"
      sha256 "fb73e7436b921a56488e6d91c06090072408d2e55ea28bb8ccd939e5cd9f2207"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.4.0/mcp-diff_v0.4.0_darwin_amd64"
      sha256 "2f66b98f4829ff04406081de35fb3aae42ce9e8750f5132533c4dfe3a0a67106"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.4.0/mcp-diff_v0.4.0_linux_arm64"
      sha256 "1bb1886eacb71fa4d1148dcd6102abfe6d63ea2666bf3ef80fd54508fc2285d5"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.4.0/mcp-diff_v0.4.0_linux_amd64"
      sha256 "14445530d2b58584c09b4ee76c0386726cc99fd517934d5be7ac5a7ffe32df84"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/mcp-diff version")
  end
end
