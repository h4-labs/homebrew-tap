class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.11.0/agentir_v0.11.0_darwin_arm64"
      sha256 "57502cb25d8dd17600218213aee5d26a5b26f56098392d03187521397c42cf86"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.11.0/agentir_v0.11.0_darwin_amd64"
      sha256 "c73826e1a3a9c835a5c853a024af830cd0db9f86fb287c86f17ca9d16a24eabc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.11.0/agentir_v0.11.0_linux_arm64"
      sha256 "84ece72c3de9e8d49bdf75f6d81ff7a87202405b9dbbe4ce6f3db9204c8a8a00"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.11.0/agentir_v0.11.0_linux_amd64"
      sha256 "30059cf2d034aed28f8cb666d759d435466d8881547219438d0d3638e6d8ffbf"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/agentir version")
  end
end
