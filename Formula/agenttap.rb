class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.2/agenttap_v0.7.2_darwin_arm64"
      sha256 "7bc225d8c78a5c18839f075c4dbb871df9b58010d13bd68f666f7db44ac9d020"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.2/agenttap_v0.7.2_darwin_amd64"
      sha256 "4d17c7730a5b5ad101d1d9158171fc1aebd8a14cc0ea6c195e802c90484131b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.2/agenttap_v0.7.2_linux_arm64"
      sha256 "145c317d049a90f6599180f5706f6151788599c09d18b133ef54b5108d5650f6"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.2/agenttap_v0.7.2_linux_amd64"
      sha256 "6a2a83f2d70e44edccd92264e133f2c840bedfd708dbc6e7f22f48c572dd2e30"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.2", shell_output("#{bin}/agenttap version")
  end
end
