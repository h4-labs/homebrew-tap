class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.3.1/mcpguard_v0.3.1_darwin_arm64"
      sha256 "aa476f823915c6733c3d2d91c0dc12a8fff619a4578d8f83dfe075e6bdae7380"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.3.1/mcpguard_v0.3.1_darwin_amd64"
      sha256 "b00085bbecdcce537a37835b6715f5193ab2bf4b88e05a1297e7fe5d1ee328ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.3.1/mcpguard_v0.3.1_linux_arm64"
      sha256 "fa74ec5508a8f72ac584bbd93466f903661cd7b0dc4585c3e9984a9c0a79f18e"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.3.1/mcpguard_v0.3.1_linux_amd64"
      sha256 "3d0b17231b0f8ce322b9557c4564a0ef8fccd0cf722b01f15f1d01c9969d3662"
    end
  end

  def install
    bin_name = Dir["mcpguard_*"].first
    bin.install bin_name => "mcpguard"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/mcpguard version")
  end
end
