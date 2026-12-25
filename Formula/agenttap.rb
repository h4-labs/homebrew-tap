class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.8.0/agenttap_v0.8.0_darwin_arm64"
      sha256 "749834c71d864c75802df9ac1c65699ca020d473dcfbea43da6a4455bee5058d"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.8.0/agenttap_v0.8.0_darwin_amd64"
      sha256 "299ba6facb5f067b6a51a5c960fae0a39cb02026018728f9c42561d1bf82bc3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.8.0/agenttap_v0.8.0_linux_arm64"
      sha256 "a4c5d63ea10036c69d5bb2d6846b62270845fbf260f7a182e513da3629475499"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.8.0/agenttap_v0.8.0_linux_amd64"
      sha256 "82382a911c1f793e03e4ca46c8ac4f3cd9d985c9a23b1134a002eb83e2c20bd1"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/agenttap version")
  end
end
