class Mcpguard < Formula
  desc "Zero-dependency MCP security scanner with SARIF 2.1.0 output"
  homepage "https://github.com/h4-labs/mcpguard"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.0/mcpguard_v0.4.0_darwin_arm64"
      sha256 "bf4b6ea84e19a9ac646a236265e391dbbeb850ff6e744dde94cab9f3d34aa1b0"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.0/mcpguard_v0.4.0_darwin_amd64"
      sha256 "4162ee29dddfe5930696a30c64746a745ebf067622e462cb6db0650f66de7251"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.0/mcpguard_v0.4.0_linux_arm64"
      sha256 "0f2884674e99c012d6a46235da60ff87d4b229872dba32dcece902d4f6e34a5e"
    else
      url "https://github.com/h4-labs/mcpguard/releases/download/v0.4.0/mcpguard_v0.4.0_linux_amd64"
      sha256 "a46b1b4669751e4ef86ff56d10f79bef339fca8cdb8814ff450711f053799215"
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
