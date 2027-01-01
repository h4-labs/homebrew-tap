class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.18.0/agenttap_v0.18.0_darwin_arm64"
      sha256 "b8274184e608ac5be486980c94ff4a5360edd3d84f2d10e592d420b0f6985c59"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.18.0/agenttap_v0.18.0_darwin_amd64"
      sha256 "7f294a5d838fb767b94c3ecf4cc11c8d0385f355bcbc3b1b28b6552a03558b2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.18.0/agenttap_v0.18.0_linux_arm64"
      sha256 "36dff00ecee0bace1f2d07f0e893a0bc41f4246f81bbefa33444e414095e31d1"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.18.0/agenttap_v0.18.0_linux_amd64"
      sha256 "eaa9392a6c974c962b921424430f954037a3af2ee165256211a4b0c875cfe007"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.18.0", shell_output("#{bin}/agenttap version")
  end
end
