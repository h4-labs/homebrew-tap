class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.16.0/agenttap_v0.16.0_darwin_arm64"
      sha256 "717af798258f71a4b6380845c35d577f97206bdc5bbf265fa70bfccd43d2ed88"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.16.0/agenttap_v0.16.0_darwin_amd64"
      sha256 "7c700ffd6079ab787fd8f68741ce26488d626320167943bb6e650a0f570edeff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.16.0/agenttap_v0.16.0_linux_arm64"
      sha256 "49a7290e71b3c5feb5797615e96226e5e5de9a3be7849a228a2434ff44ca3d70"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.16.0/agenttap_v0.16.0_linux_amd64"
      sha256 "8f94ac3e8818d4dc9126be3c776c70d53dd03e81ce228eb8404cebb5378e75fa"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.16.0", shell_output("#{bin}/agenttap version")
  end
end
