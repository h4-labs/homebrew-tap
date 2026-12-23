class McpDiff < Formula
  desc "Zero-dependency pure-Go MCP registry, local config, and tools/list drift auditor"
  homepage "https://github.com/h4-labs/mcp-diff"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.1/mcp-diff_v0.3.1_darwin_arm64"
      sha256 "a88b20c1086d850f634d03339cff3d7a2faf8c9a9d913cfff659a730edfcd0c0"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.1/mcp-diff_v0.3.1_darwin_amd64"
      sha256 "52c8cf9486d9bbdafad43cfe3ce35640576c90ba19bfd16d510e6e224fb3c740"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.1/mcp-diff_v0.3.1_linux_arm64"
      sha256 "be82370d4df34a89552f6527e373fa7c791e31c0e2d372a072af94432794d772"
    else
      url "https://github.com/h4-labs/mcp-diff/releases/download/v0.3.1/mcp-diff_v0.3.1_linux_amd64"
      sha256 "e27543170882fecb95508b5fe2ad7a9980efc8dd27d12ee776280e5eb8e8e5c7"
    end
  end

  def install
    bin_name = Dir["mcp-diff_*"].first
    bin.install bin_name => "mcp-diff"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/mcp-diff version")
  end
end
