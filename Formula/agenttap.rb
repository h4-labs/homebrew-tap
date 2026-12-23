class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.4/agenttap_v0.7.4_darwin_arm64"
      sha256 "5a351d14a050553d980ed9edb762e4418bbc6781543f53247ec9d6054dfdd7b4"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.4/agenttap_v0.7.4_darwin_amd64"
      sha256 "27f0d930e625a038987c318be2e1f788c9426ed51e5ee8eb25398db7a43cdc00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.4/agenttap_v0.7.4_linux_arm64"
      sha256 "746566ffc3f6dccbc7562690160bb2387e8752db5a01f9b1c511b212f0ae6856"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.4/agenttap_v0.7.4_linux_amd64"
      sha256 "7f199373a30d2c29d1370b448f9282df277120812d1e6144b0f29ad6b193b12e"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.4", shell_output("#{bin}/agenttap version")
  end
end
