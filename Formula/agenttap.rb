class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.19.0/agenttap_v0.19.0_darwin_arm64"
      sha256 "0c23fa3045d777a6c6cb116ed3d47bcde967c5a095300c26ce3b6d18a3042efc"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.19.0/agenttap_v0.19.0_darwin_amd64"
      sha256 "2ab6edf7f897ffab79a62e8788174ef1323c548e7d10f7afa134efaed5623685"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.19.0/agenttap_v0.19.0_linux_arm64"
      sha256 "5bf5d1b6d38d9d923ebeb8c9027cec7028afe38ae697d72d452fdcdc8b4db7be"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.19.0/agenttap_v0.19.0_linux_amd64"
      sha256 "45f19ed012e2528a9f88856b0b3007ae5cdec0b9e3f5031186e3cbae376d9bcd"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agenttap version")
  end
end
