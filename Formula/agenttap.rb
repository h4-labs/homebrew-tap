class Agenttap < Formula
  desc "Offline MCP config scanner and inline runtime security proxy"
  homepage "https://github.com/h4-labs/agenttap"
  version "0.7.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.5/agenttap_v0.7.5_darwin_arm64"
      sha256 "80600be307867bc59d33fa174b8a2e1ab642162e7751387a74fbd77a5dbf531d"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.5/agenttap_v0.7.5_darwin_amd64"
      sha256 "ef18d332ad57f374505b51419d89dd025d15a3c77428ab9f93132d270d7a5fab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.5/agenttap_v0.7.5_linux_arm64"
      sha256 "dbbadf10eeaf9a3e50a5c75ff06bc777191f79d7a85ee82f233a4db07f85b7a4"
    else
      url "https://github.com/h4-labs/agenttap/releases/download/v0.7.5/agenttap_v0.7.5_linux_amd64"
      sha256 "9ef9882ac2999cc2b1ccec0afb2d46cc4638be3022b416462fb8392c83cd3100"
    end
  end

  def install
    bin_name = Dir["agenttap_*"].first
    bin.install bin_name => "agenttap"
  end

  test do
    assert_match "0.7.5", shell_output("#{bin}/agenttap version")
  end
end
