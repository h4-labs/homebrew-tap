class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.5.0/mcpguard_v0.5.0_darwin_arm64"
      sha256 "a983876ff0e4d96ab3587fea4b273ec920eb5f64cf606fef1bcc478629e2de5c"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.5.0/mcpguard_v0.5.0_darwin_amd64"
      sha256 "f4d9e6c020594576e99c1ba7c48224f39a1da0ff2db165468eb7b53c92405b8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.5.0/mcpguard_v0.5.0_linux_arm64"
      sha256 "68e0e812094807bb37605a1e287760ee6e248e57bd4866b16850ce323c315eb6"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.5.0/mcpguard_v0.5.0_linux_amd64"
      sha256 "0e470f8e1017633d35b42bfe37522434fbfc5bed544b18849bd32478ae0f7bbc"
    end
  end

  def install
    bin_name = Dir["mcpguard_*"].first
    bin.install bin_name => "mcpguard"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/mcpguard version")
  end
end
