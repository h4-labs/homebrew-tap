class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.1/agenttap_v0.7.1_darwin_arm64"
      sha256 "c89768708b5819fa04fbca38e11dfbf14679959ee67ab69f7e0a502b5ac44f9b"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.1/agenttap_v0.7.1_darwin_amd64"
      sha256 "48698d3d96cd598da85ecb1fad98ee9f53ecfeffdaae5340e40205b5061d267a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.1/agenttap_v0.7.1_linux_arm64"
      sha256 "fc4478d533ed28cb86df815ea43c1df6525bf5236cc1a585a690f50ba3b44900"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.1/agenttap_v0.7.1_linux_amd64"
      sha256 "e3a7ec539f493cfa94e494ff51da110dab2dbae82f3b3f05a1126948594cb718"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/agenttap version")
  end
end
