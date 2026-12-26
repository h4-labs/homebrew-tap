class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.5.0/mcp-diff_v0.5.0_darwin_arm64"
      sha256 "89fb3e336a65fdf390f83e3b0527032173e56c53e6934754e75024d8b46bde24"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.5.0/mcp-diff_v0.5.0_darwin_amd64"
      sha256 "09b340f51df84e97808ba8d02bedf7bd4dd463f23b926043932999e793a842ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.5.0/mcp-diff_v0.5.0_linux_arm64"
      sha256 "30678ebb6ac7b82137a7e850fec216079fe73a3d702047d15081c8ba28ad78eb"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.5.0/mcp-diff_v0.5.0_linux_amd64"
      sha256 "a6b3859ee2004be3659358c71b3935e31720ab2fabf0638f65d79a9a5b972ba0"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/mcp-diff version")
  end
end
