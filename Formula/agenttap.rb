class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.17.0/agenttap_v0.17.0_darwin_arm64"
      sha256 "3555298b05de91277c1f4f41ec1fc3febfbe2abc73d34f86260dcb9443129070"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.17.0/agenttap_v0.17.0_darwin_amd64"
      sha256 "80355bab4553f0ae7b141fe3272b3e9034eff3e36dfabb268f9accebd72c625e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.17.0/agenttap_v0.17.0_linux_arm64"
      sha256 "e40713b2875ee88a5689ebc5d9424320e2d2a45181eb09e0b47a51be02deeca8"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.17.0/agenttap_v0.17.0_linux_amd64"
      sha256 "04b8ded3e9d2a7276deef17b809750ef57e8417043068f2cd9e34a730aaa95cf"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.17.0", shell_output("#{bin}/agenttap version")
  end
end
