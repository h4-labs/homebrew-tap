class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.10.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.1/agenttap_v0.10.1_darwin_arm64"
      sha256 "7335a8f01790f812250fcdb4de145cecbc6af9af128e87f302c440a35c37c00c"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.1/agenttap_v0.10.1_darwin_amd64"
      sha256 "b2cf2d86f93990a603d1c35e6fa57743b5f751e83449d712724715ad17ea20e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.1/agenttap_v0.10.1_linux_arm64"
      sha256 "0a74d5294f84f95ceab54b22f6dea30514b68abea4491c670bb53f36940cf443"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.10.1/agenttap_v0.10.1_linux_amd64"
      sha256 "6a56342ded18e3814a6f86c288b85e0c66fb938befdf9de6aec52546e73e3e20"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.10.1", shell_output("#{bin}/agenttap version")
  end
end
