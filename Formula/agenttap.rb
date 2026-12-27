class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.0/agenttap_v0.10.0_darwin_arm64"
      sha256 "6d51d792174996f2a8370b6d7ca84e0be9b617d96381cee7c363847f182dc7de"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.0/agenttap_v0.10.0_darwin_amd64"
      sha256 "5bced1d261e257773d33c3ab279133f0c09a45b5ac1698a8b47d9ce74215b9a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.0/agenttap_v0.10.0_linux_arm64"
      sha256 "945c79d090f69ab06f3fa8002c14a53a19312cc56354d61d5b3f3a17dfb20b7e"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.0/agenttap_v0.10.0_linux_amd64"
      sha256 "862465e354ae49c758d7faa280a6067daccdae0dab9bfc1fbab5353509f2f60c"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/agenttap version")
  end
end
