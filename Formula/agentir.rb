class Agentir < Formula
  desc "Offline DFIR collector and SQLite/WAL carver for AI coding agents"
  homepage "https://github.com/h4-labs/agentir"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.13.0/agentir_v0.13.0_darwin_arm64"
      sha256 "40d8968fb22fd33a11c8638f543473af615ab755c9cf2710203414952578f4e4"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.13.0/agentir_v0.13.0_darwin_amd64"
      sha256 "d38d96cbbf5255a463a9e361d7e942a47e9aa04975b609d0ec1d7cd7c58e7cdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/h4-labs/agentir/releases/download/v0.13.0/agentir_v0.13.0_linux_arm64"
      sha256 "5ce9c8ddf735469f0a07a042ee17250428b823f0aa1df40245a659af32402ec0"
    else
      url "https://github.com/h4-labs/agentir/releases/download/v0.13.0/agentir_v0.13.0_linux_amd64"
      sha256 "e3a83b9ec4e77e902828d0af384858a478f6dc88c72b30bdf702c1651fc24fba"
    end
  end

  def install
    bin_name = Dir["agentir_*"].first
    bin.install bin_name => "agentir"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/agentir version")
  end
end
