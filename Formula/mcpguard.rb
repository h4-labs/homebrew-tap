class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.6.0/mcpguard_v0.6.0_darwin_arm64"
      sha256 "12785aa5d89e5e4f798ded99f984680ee95e2b1a3ab6c3dfe76b7fe4e9679f9d"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.6.0/mcpguard_v0.6.0_darwin_amd64"
      sha256 "3de14e1dd599c2bd2f688059ba19fb49af1b3d223ef486808e76f28ec01bbc4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.6.0/mcpguard_v0.6.0_linux_arm64"
      sha256 "560de23590ad1affda34a3d361da13e947969ca7f6986634ce9261a453a9419f"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.6.0/mcpguard_v0.6.0_linux_amd64"
      sha256 "84f98698a323806d1c31190b6d5409eca20020e045ce259ead39ca04a2191f9e"
    end
  end

  def install
    bin_name = Dir["mcpguard_*"].first
    bin.install bin_name => "mcpguard"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/mcpguard version")
  end
end
