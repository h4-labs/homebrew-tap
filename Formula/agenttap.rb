class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.3/agenttap_v0.7.3_darwin_arm64"
      sha256 "7a78964e4ec7366401529fbc1ecb2c7c0eb52750ecb24a4eed35c081b6c87d6a"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.3/agenttap_v0.7.3_darwin_amd64"
      sha256 "e537b60ad0c96ea211822bec7b19e4dd413da767c6b871d8701d1c0b7a62cfc8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.3/agenttap_v0.7.3_linux_arm64"
      sha256 "3450b74e6d3de686c62589d2b3647b422da65126530fb23feee808f3240ff689"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.3/agenttap_v0.7.3_linux_amd64"
      sha256 "a9802250387b175228fed26813cdeac954d2c43d6d10fe30a69125da3cb9d2ae"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.3", shell_output("#{bin}/agenttap version")
  end
end
